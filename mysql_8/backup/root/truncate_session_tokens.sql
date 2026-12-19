-- =============================================================================
-- truncate_session_tokens.sql
-- Reset ALL login sessions in the login_ schema (session/token tables only).
--
-- Scope (approved option: "Reset login sessions only"):
--   CLEARED   login_.Tokens          per-device token1/token2 (session tokens)
--             login_.Last_seen       session-created timestamps (INSERT trigger
--                                    `tokens` creates the matching Tokens row)
--             login_.device_states   login state + servlet SessionID per device
--             login_.devices         parent of the three tables above; login
--                                    (insert_device_) reuses existing rows
--   PRESERVED login_.logins, login_.vouchers, login_.voucher_states (incl.
--             activation_token values), login_.forgotPsw, and EVERYTHING in the
--             `book` schema (purchases, payment refs, tickets, seats, cinema
--             data). No `book` table references these session tables.
--
-- !! WARNINGS — READ BEFORE RUNNING !!
--   * IRREVERSIBLE. Take a backup first, e.g.:
--       mysqldump --single-transaction login_ devices device_states Last_seen Tokens > sessions_backup.sql
--   * TRUNCATE and ALTER TABLE are DDL and cause IMPLICIT COMMITS; this script
--     cannot be rolled back as a whole. Only the DELETE step is transactional.
--   * Run ONLY in a maintenance window with every writer to login_ stopped
--     (dalogin-quarkus login gateway and anything calling insert_device*,
--     insert_sessionCreated, logout_device). A concurrent login between steps
--     would break the ID alignment described below.
--   * After running, RESTART the login gateway so in-memory / servlet sessions
--     are discarded; every user/device must log in again.
--   * Run with the mysql CLI WITHOUT --force so the confirmation guard aborts
--     the script on error. Never run against a shared database without explicit
--     authorization.
--
-- Why DELETE + TRUNCATE + ALTER instead of TRUNCATE on all four tables:
--   * MySQL refuses TRUNCATE on a table referenced by a foreign key (ER 1701),
--     even when the child tables are empty. devices is referenced by
--     device_states.fk_devices, Last_seen.fk_devices2 and Tokens.fk_devices3.
--     We do NOT disable FOREIGN_KEY_CHECKS to work around this.
--   * So: one transactional DELETE on devices removes all session data
--     atomically (children go via ON DELETE CASCADE); the children are then
--     TRUNCATEd (already empty, FK-safe because they are not referenced) purely
--     to reset their AUTO_INCREMENT; finally devices' AUTO_INCREMENT is reset
--     with ALTER TABLE.
--   * AUTO_INCREMENT counters MUST all restart together. Canonical triggers and
--     procedures (mysql_8/login.sql) rely on generated IDs staying aligned:
--       - deviceId_uuid trigger: device_states.devices_id = devices.id
--       - insert_sessionCreated: Last_seen.devices_id     = device_states.id
--       - tokens trigger:        Tokens.devices_id        = Last_seen.id
--     and each devices_id has an FK to devices.id. Misaligned counters would
--     make subsequent logins fail FK checks or attach to the wrong device.
--
-- Usage:
--   mysql -u <admin> -p --database=login_ \
--     -e "SET @confirm_session_reset='RESET login_ SESSIONS'; SOURCE mysql_8/truncate_session_tokens.sql;"
-- =============================================================================

SET SESSION FOREIGN_KEY_CHECKS = 1;          -- keep FK enforcement ON (required)
SET SESSION information_schema_stats_expiry = 0;  -- fresh AUTO_INCREMENT readings

-- -----------------------------------------------------------------------------
-- 0. Confirmation guard: aborts (ER 1242) unless the operator set the variable.
-- -----------------------------------------------------------------------------
--    The subquery yields 2 rows (error) when unconfirmed and 0 rows when
--    confirmed, so it does not depend on IF()/branch evaluation order.
SET @session_reset_guard = (
  SELECT g.n FROM (SELECT 1 AS n UNION ALL SELECT 2) AS g
  WHERE NOT (@confirm_session_reset <=> 'RESET login_ SESSIONS'));
SELECT 'confirmed: resetting login_ sessions' AS session_reset_guard;

-- -----------------------------------------------------------------------------
-- 1. Preflight: record counts (session scope + preserved tables).
-- -----------------------------------------------------------------------------
SELECT COUNT(*) INTO @pre_devices        FROM login_.devices;
SELECT COUNT(*) INTO @pre_device_states  FROM login_.device_states;
SELECT COUNT(*) INTO @pre_last_seen      FROM login_.Last_seen;
SELECT COUNT(*) INTO @pre_tokens         FROM login_.Tokens;
SELECT COUNT(*) INTO @pre_logins         FROM login_.logins;
SELECT COUNT(*) INTO @pre_vouchers       FROM login_.vouchers;
SELECT COUNT(*) INTO @pre_voucher_states FROM login_.voucher_states;
SELECT COUNT(*) INTO @pre_activation     FROM login_.voucher_states WHERE activation_token IS NOT NULL;
SELECT COUNT(*) INTO @pre_forgotpsw      FROM login_.forgotPsw;

SELECT @pre_devices AS devices, @pre_device_states AS device_states,
       @pre_last_seen AS Last_seen, @pre_tokens AS Tokens,
       @pre_logins AS logins, @pre_vouchers AS vouchers,
       @pre_voucher_states AS voucher_states,
       @pre_activation AS activation_tokens, @pre_forgotpsw AS forgotPsw;

-- Informational: child rows not linked to an existing device (would survive the
-- cascade; the TRUNCATEs in step 3 remove them anyway).
SELECT
  (SELECT COUNT(*) FROM login_.device_states c LEFT JOIN login_.devices d ON d.id = c.devices_id WHERE d.id IS NULL) AS orphan_device_states,
  (SELECT COUNT(*) FROM login_.Last_seen     c LEFT JOIN login_.devices d ON d.id = c.devices_id WHERE d.id IS NULL) AS orphan_last_seen,
  (SELECT COUNT(*) FROM login_.Tokens        c LEFT JOIN login_.devices d ON d.id = c.devices_id WHERE d.id IS NULL) AS orphan_tokens;

-- -----------------------------------------------------------------------------
-- 2. Atomic removal of all session data (transactional; cascades to children).
--    No DELETE triggers exist on these tables; cascades do not fire triggers.
-- -----------------------------------------------------------------------------
START TRANSACTION;
DELETE FROM login_.devices;
COMMIT;

-- -----------------------------------------------------------------------------
-- 3. Reset child AUTO_INCREMENT counters (DDL, implicit commit each).
--    FK-safe: these tables are referencing children, not referenced parents.
-- -----------------------------------------------------------------------------
TRUNCATE TABLE login_.Tokens;
TRUNCATE TABLE login_.Last_seen;
TRUNCATE TABLE login_.device_states;

-- -----------------------------------------------------------------------------
-- 4. Reset parent AUTO_INCREMENT (DDL, implicit commit). Table is empty, so
--    InnoDB sets the next value to 1, matching the truncated children.
-- -----------------------------------------------------------------------------
ALTER TABLE login_.devices AUTO_INCREMENT = 1;

-- -----------------------------------------------------------------------------
-- 5. Post-checks: session tables empty, counters aligned at 1, preserved
--    tables unchanged. Every *_ok column must be 1.
-- -----------------------------------------------------------------------------
SELECT
  (SELECT COUNT(*) FROM login_.devices)       = 0 AS devices_empty_ok,
  (SELECT COUNT(*) FROM login_.device_states) = 0 AS device_states_empty_ok,
  (SELECT COUNT(*) FROM login_.Last_seen)     = 0 AS last_seen_empty_ok,
  (SELECT COUNT(*) FROM login_.Tokens)        = 0 AS tokens_empty_ok;

SELECT TABLE_NAME, AUTO_INCREMENT, (AUTO_INCREMENT = 1) AS auto_increment_ok
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'login_'
  AND TABLE_NAME IN ('devices', 'device_states', 'Last_seen', 'Tokens')
ORDER BY TABLE_NAME;

SELECT
  (SELECT COUNT(*) FROM login_.logins)         = @pre_logins         AS logins_preserved_ok,
  (SELECT COUNT(*) FROM login_.vouchers)       = @pre_vouchers       AS vouchers_preserved_ok,
  (SELECT COUNT(*) FROM login_.voucher_states) = @pre_voucher_states AS voucher_states_preserved_ok,
  (SELECT COUNT(*) FROM login_.voucher_states WHERE activation_token IS NOT NULL) = @pre_activation
                                                                     AS activation_tokens_preserved_ok,
  (SELECT COUNT(*) FROM login_.forgotPsw)      = @pre_forgotpsw      AS forgotpsw_preserved_ok;

SET @confirm_session_reset = NULL;

-- NEXT STEP: restart the login gateway (dalogin-quarkus) to drop in-memory
-- sessions, then re-enable writers.

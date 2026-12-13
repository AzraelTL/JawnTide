/* JawnTide /weapontest: every high end weapon run against a Target Drudge by the server's own hit calculation.
   One weapon_test_run row per use of the command, one weapon_test_result row per weapon (and per accuracy for launchers).
   Read by the Weapon tests page of the LAN admin site. Applied automatically at server start (AutoApplyDatabaseUpdates);
   the server also creates the tables itself if they are missing. */

CREATE TABLE IF NOT EXISTS `weapon_test_run` (
    `run_Key` BIGINT NOT NULL PRIMARY KEY,
    `started_At` DATETIME NOT NULL,
    `seconds` DOUBLE NOT NULL DEFAULT 0,
    `character_Name` VARCHAR(64) NOT NULL DEFAULT '',
    `attacks_Per_Weapon` INT NOT NULL DEFAULT 0,
    `attack_Height` VARCHAR(16) NOT NULL DEFAULT '',
    `target_Position` VARCHAR(32) NOT NULL DEFAULT '',
    `target_Setup` TEXT NULL,
    `attacker` MEDIUMTEXT NULL,
    `settings` MEDIUMTEXT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `weapon_test_result` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `run_Key` BIGINT NOT NULL,
    `category` VARCHAR(16) NOT NULL DEFAULT '',
    `kind` VARCHAR(64) NOT NULL DEFAULT '',
    `variant` VARCHAR(16) NOT NULL DEFAULT '',
    `weapon_Name` VARCHAR(128) NOT NULL DEFAULT '',
    `wield` INT NOT NULL DEFAULT 0,
    `bar` DOUBLE NOT NULL DEFAULT 0,
    `attacks` INT NOT NULL DEFAULT 0,
    `strikes` INT NOT NULL DEFAULT 0,
    `hits` INT NOT NULL DEFAULT 0,
    `evaded` INT NOT NULL DEFAULT 0,
    `crits` INT NOT NULL DEFAULT 0,
    `damage` BIGINT NOT NULL DEFAULT 0,
    `crit_Damage` BIGINT NOT NULL DEFAULT 0,
    `min_Hit` INT NOT NULL DEFAULT 0,
    `max_Hit` INT NOT NULL DEFAULT 0,
    `seconds` DOUBLE NOT NULL DEFAULT 0,
    `evade_Chance` DOUBLE NOT NULL DEFAULT 0,
    `crit_Chance` DOUBLE NOT NULL DEFAULT 0,
    `attack_Skill` INT NOT NULL DEFAULT 0,
    `defense_Skill` INT NOT NULL DEFAULT 0,
    `info` MEDIUMTEXT NULL,
    KEY `run` (`run_Key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

/* JawnTide Target Drudge: damage and critical damage ratings beside the resist ratings, and which defenses the copied
   character has specialized (1 melee, 2 missile, 4 magic). The five rating columns are the drudge's totals: copying an
   online character fills them with that character's own totals, and the worn kit and buffs add nothing on top.
   Applied automatically at server start (AutoApplyDatabaseUpdates); the server also adds the columns itself if missing. */

ALTER TABLE `training_dummy` ADD COLUMN IF NOT EXISTS `damage_Rating` INT NOT NULL DEFAULT 0;
ALTER TABLE `training_dummy` ADD COLUMN IF NOT EXISTS `crit_Damage_Rating` INT NOT NULL DEFAULT 0;
ALTER TABLE `training_dummy` ADD COLUMN IF NOT EXISTS `spec_Defenses` INT NOT NULL DEFAULT 0;

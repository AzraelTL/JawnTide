/* JawnTide Target Drudge: when a character is copied, the worn items are saved with the drudge setup as they were at
   that moment (every property and spell of each piece, as JSON). The drudges wear that saved copy from then on, until
   another character is copied: changing, trading or destroying the original items no longer changes the drudges.
   Applied automatically at server start (AutoApplyDatabaseUpdates); the server also adds the column itself if missing. */

ALTER TABLE `training_dummy` ADD COLUMN IF NOT EXISTS `worn_Snapshot` MEDIUMTEXT NULL;

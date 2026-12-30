-- JawnTide: Town Control version of 0x4EF1 (variation 2). Spawns only inside a running event's private copy.
-- The Castle Top portal at the foot of Dardante's Keep (the Holtburg conflict area, 4FF1): whoever falls or is knocked
-- off the keep takes it back up. It stands in the landblock next to the keep, so the copy of the conflict area did not
-- have it. The guid is the normal world guid + 0x800.
DELETE FROM `landblock_instance` WHERE `landblock` = 0x4EF1 AND `variation_id` = 2;

INSERT INTO `landblock_instance` (`guid`, `weenie_Class_Id`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`, `is_Link_Child`, `last_Modified`, `variation_id`)
VALUES (0x74EF1800, 4200013, 0x4EF10039, 185.164, 18.3481, -0.163, -0.866633, 0, 0, 0.498946, False, '2026-12-29 00:00:00', 2); /* Castle Top */
/* @teleloc 0x4EF10039 [185.164001 18.348101 -0.163000] -0.866633 0.000000 0.000000 0.498946 */

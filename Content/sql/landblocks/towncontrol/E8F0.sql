-- JawnTide: Town Control version of 0xE8F0 (variation 2). Spawns only inside a running event's private copy.
-- The gate and the two trees that close the corner of the Shoushi conflict area (next to E9F0 / E8F1). Guids are the normal world guids + 0x800.
-- The gate is the wall itself: it runs across the corner from the E8F1 wall to the E9F0 wall. Without it the trees leave a way out.
DELETE FROM `landblock_instance` WHERE `landblock` = 0xE8F0 AND `variation_id` = 2;

INSERT INTO `landblock_instance` (`guid`, `weenie_Class_Id`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`, `is_Link_Child`, `last_Modified`, `variation_id`)
VALUES (0x7E8F0800, 5000216, 0xE8F00040, 188.854, 190.187, 0.055, -0.301812, 0, 0, -0.953368, False, '2023-01-08 18:02:22', 2); /* Gate */
/* @teleloc 0xE8F00040 [188.854000 190.187000 0.055000] -0.301812 0.000000 0.000000 -0.953368 */

INSERT INTO `landblock_instance` (`guid`, `weenie_Class_Id`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`, `is_Link_Child`, `last_Modified`, `variation_id`)
VALUES (0x7E8F0801, 1910466, 0xE8F00040, 186.743, 181.053, 0.055, -0.899459, 0, 0, -0.437006, False, '2023-02-11 20:26:49', 2); /* VRtree1 */
/* @teleloc 0xE8F00040 [186.743000 181.053000 0.055000] -0.899459 0.000000 0.000000 -0.437006 */

INSERT INTO `landblock_instance` (`guid`, `weenie_Class_Id`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`, `is_Link_Child`, `last_Modified`, `variation_id`)
VALUES (0x7E8F0802, 1910466, 0xE8F00040, 179.4228, 187.8533, 0.055, -0.256233, 0, 0, 0.966615, False, '2023-02-11 20:26:56', 2); /* VRtree1 */
/* @teleloc 0xE8F00040 [179.422800 187.853300 0.055000] -0.256233 0.000000 0.000000 0.966615 */

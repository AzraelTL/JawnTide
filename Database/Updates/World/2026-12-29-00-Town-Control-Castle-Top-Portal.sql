/* JawnTide: the Castle Top portal in the Holtburg Town Control copy.
   The portal at the foot of Dardante's Keep (landblock 4EF1, next to the conflict area 4FF1) takes whoever fell off the
   keep back to the top. Since the conflict areas run in a private copy per event (2026-11-08), the copy had no such
   portal: it stands outside the conflict landblock, so it was not copied with it. This adds the copy's own
   (variation 2, guid + 0x800), and the gate that closes the corner of the Shoushi conflict area in E8F0 when the
   copy lacks it (Content/sql/landblocks/towncontrol/E8F0.sql has it). The normal world is not touched.
   Safe to run more than once. In game afterwards: /clearcache landblock (no restart needed). */

INSERT INTO `landblock_instance` (`guid`, `weenie_Class_Id`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`, `is_Link_Child`, `last_Modified`, `variation_id`)
SELECT 0x74EF1800, 4200013, 0x4EF10039, 185.164, 18.3481, -0.163, -0.866633, 0, 0, 0.498946, False, NOW(), 2
  FROM DUAL
 WHERE EXISTS (SELECT 1 FROM `weenie` w WHERE w.`class_Id` = 4200013)
   AND NOT EXISTS (SELECT 1 FROM `landblock_instance` i WHERE i.`guid` = 0x74EF1800);

INSERT INTO `landblock_instance` (`guid`, `weenie_Class_Id`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`, `is_Link_Child`, `last_Modified`, `variation_id`)
SELECT 0x7E8F0800, 5000216, 0xE8F00040, 188.854, 190.187, 0.055, -0.301812, 0, 0, -0.953368, False, NOW(), 2
  FROM DUAL
 WHERE EXISTS (SELECT 1 FROM `weenie` w WHERE w.`class_Id` = 5000216)
   AND NOT EXISTS (SELECT 1 FROM `landblock_instance` i WHERE i.`guid` = 0x7E8F0800);

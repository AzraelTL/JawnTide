/* JawnTide: Darkbeat (480480) sells these three again. They were taken off his shop for Stage 1.
   Sharpening Stone (490512), Boxed Imbue Swap Coin (490496), Empyrean Forging Hammer (1548802).
   The Empyrean Tuning Fork (1548803) stays off: it only works on Legendary cantrips.
   Safe to run more than once: an item he already sells is left alone. */

DELETE FROM weenie_properties_create_list
 WHERE object_Id = 480480 AND destination_Type = 4 AND weenie_Class_Id = 1548803;

INSERT INTO weenie_properties_create_list (object_Id, destination_Type, weenie_Class_Id, stack_Size, palette, shade, try_To_Bond)
SELECT 480480, 4, n.wcid, 0, 0, 0, 0
  FROM (SELECT 490512 wcid UNION ALL SELECT 490496 UNION ALL SELECT 1548802) n
 WHERE EXISTS (SELECT 1 FROM weenie w WHERE w.class_Id = 480480)
   AND EXISTS (SELECT 1 FROM weenie w WHERE w.class_Id = n.wcid)
   AND NOT EXISTS (SELECT 1 FROM weenie_properties_create_list c
                    WHERE c.object_Id = 480480 AND c.destination_Type = 4 AND c.weenie_Class_Id = n.wcid);

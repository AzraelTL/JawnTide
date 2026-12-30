/* JawnTide: Darkbeat (480480) sells the Rare Exchange Tokens again. They were taken off his shop for Stage 1.
   Tier IV (600013), Tier V (600009), Tier VI (600011). The three Rare Exchangers that take them stand in the Marketplace.
   Safe to run more than once: a token he already sells is left alone.
   On a running server afterwards: @clearcache weenie, then @reload-landblock next to him. */

INSERT INTO weenie_properties_create_list (object_Id, destination_Type, weenie_Class_Id, stack_Size, palette, shade, try_To_Bond)
SELECT 480480, 4, n.wcid, 0, 0, 0, 0
  FROM (SELECT 600013 wcid UNION ALL SELECT 600009 UNION ALL SELECT 600011) n
 WHERE EXISTS (SELECT 1 FROM weenie w WHERE w.class_Id = 480480)
   AND EXISTS (SELECT 1 FROM weenie w WHERE w.class_Id = n.wcid)
   AND NOT EXISTS (SELECT 1 FROM weenie_properties_create_list c
                    WHERE c.object_Id = 480480 AND c.destination_Type = 4 AND c.weenie_Class_Id = n.wcid);

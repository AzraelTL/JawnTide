/* JawnTide: the town criers' free lines (what they say when clicked) get a hint that the balloon at Peddler's Outpost
   flies to the island again. About 1 click in 8; the other lines shrink evenly to make room.
   Safe to run more than once: a crier that already has the line is left alone, and a run that fails changes nothing. */

DROP TEMPORARY TABLE IF EXISTS jt_crier;
DROP TEMPORARY TABLE IF EXISTS jt_crier_new;

CREATE TEMPORARY TABLE jt_crier AS
SELECT e.object_Id, MAX(e.probability) hi
  FROM weenie_properties_emote e
 WHERE e.category = 7 /* Use */
   AND e.object_Id IN (5772, 5773, 5774, 5775, 5776, 5777, 11938, 11939, 11940, 22643, 30063, 30064, 49605, 49642, 73186)
   AND NOT EXISTS (SELECT 1 FROM weenie_properties_emote e2
                     JOIN weenie_properties_emote_action a2 ON a2.emote_Id = e2.id
                    WHERE e2.object_Id = e.object_Id AND a2.message LIKE '%balloon pilot has patched his canvas%')
 GROUP BY e.object_Id;

START TRANSACTION;

UPDATE weenie_properties_emote e
  JOIN jt_crier c ON c.object_Id = e.object_Id
   SET e.probability = ROUND(e.probability * 0.875, 5)
 WHERE e.category = 7;

INSERT INTO weenie_properties_emote (object_Id, category, probability)
SELECT object_Id, 7, ROUND(hi * 0.875 + 0.125, 5) FROM jt_crier;

CREATE TEMPORARY TABLE jt_crier_new AS
SELECT e.object_Id, MAX(e.id) id
  FROM weenie_properties_emote e
  JOIN jt_crier c ON c.object_Id = e.object_Id
 WHERE e.category = 7
 GROUP BY e.object_Id;

INSERT INTO weenie_properties_emote_action (emote_Id, `order`, type, delay, extent)
SELECT id, 0, 12 /* TurnToTarget */, 0, 1 FROM jt_crier_new;

INSERT INTO weenie_properties_emote_action (emote_Id, `order`, type, delay, extent, message)
SELECT id, 1, 10 /* Tell */, 1, 1, 'Word from Peddler''s Outpost is that the balloon pilot has patched his canvas and is taking passengers out to sea again. They say there''s an island out there, and that not everyone who flies out comes back.'
  FROM jt_crier_new;

COMMIT;

DROP TEMPORARY TABLE jt_crier;
DROP TEMPORARY TABLE jt_crier_new;

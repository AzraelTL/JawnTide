/* JawnTide: Hivemind, Swarm Sovereign, a mid-level town world boss tuned for level 250. Look: the stock Killer Phyntos Queen (41799) in white at 4 times size, escorted by Hiveborn Phyntos Swarms.
   (It first used the Aggressive Swarm's look, which has no body: only a small cloud of particles that clients stop drawing at any distance.) */

DELETE FROM `weenie` WHERE `class_Id` = 520330;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (520330, 'worldbosshivemind', 10, '2026-12-11 00:00:00') /* Creature */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (520330, 1, 16)
     , (520330, 2, 64) /* CreatureType - Wall (JawnTide: a type no slayer weapon targets) */
     , (520330, 3, 61) /* PaletteTemplate - White */
     , (520330, 6, -1)
     , (520330, 7, -1)
     , (520330, 16, 1)
     , (520330, 25, 250) /* Level */
     , (520330, 40, 1)
     , (520330, 68, 13)
     , (520330, 81, 13) /* MaxGeneratedObjects */
     , (520330, 82, 13) /* InitGeneratedObjects */
     , (520330, 93, 1032)
     , (520330, 101, 1)
     , (520330, 103, 3)
     , (520330, 133, 4) /* ShowableOnRadar - ShowAlways */
     , (520330, 146, 400000000) /* XpOverride */
     , (520330, 386, 10) /* Overpower */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (520330, 1, 1)
     , (520330, 6, 0)
     , (520330, 11, 0)
     , (520330, 12, 1)
     , (520330, 13, 0)
     , (520330, 29, 1)
     , (520330, 52, 0)
     , (520330, 65, 1)
     , (520330, 66, 1);

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (520330, 1, 5)
     , (520330, 2, 0)
     , (520330, 3, 50)
     , (520330, 4, 100)
     , (520330, 5, 2)
     , (520330, 12, 0.5) /* Shade */
     , (520330, 13, 0.85)
     , (520330, 14, 1.2)
     , (520330, 15, 1.05)
     , (520330, 16, 1)
     , (520330, 17, 0.95)
     , (520330, 18, 1)
     , (520330, 19, 0.95)
     , (520330, 31, 35)
     , (520330, 34, 1)
     , (520330, 36, 1)
     , (520330, 39, 4) /* DefaultScale */
     , (520330, 41, 600)
     , (520330, 43, 20)
     , (520330, 55, 110)
     , (520330, 64, 0.85)
     , (520330, 65, 0.3)
     , (520330, 66, 0.6)
     , (520330, 67, 0.5)
     , (520330, 68, 0.5)
     , (520330, 69, 0.55)
     , (520330, 70, 0.55)
     , (520330, 77, 1)
     , (520330, 80, 3)
     , (520330, 104, 35)
     , (520330, 125, 1)
     , (520330, 151, 0.5)
     , (520330, 166, 1);

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (520330, 1, 'Hivemind')
     , (520330, 5, 'Swarm Sovereign') /* Template - shown under the name when assessed */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (520330, 1, 0x02001121) /* Setup - Phyntos wasp */
     , (520330, 2, 0x09000167) /* MotionTable */
     , (520330, 3, 0x2000000E) /* SoundTable */
     , (520330, 4, 0x30000011) /* CombatTable */
     , (520330, 6, 0x040018FE) /* PaletteBase */
     , (520330, 7, 0x10000564) /* ClothingBase */
     , (520330, 8, 0x0600103A) /* Icon */
     , (520330, 22, 0x34000022) /* PhysicsEffectTable */;

INSERT INTO `weenie_properties_attribute` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`)
VALUES (520330, 1, 520, 0, 0) /* Strength */
     , (520330, 2, 520, 0, 0) /* Endurance */
     , (520330, 3, 440, 0, 0) /* Quickness */
     , (520330, 4, 500, 0, 0) /* Coordination */
     , (520330, 5, 460, 0, 0) /* Focus */
     , (520330, 6, 460, 0, 0) /* Self */;

INSERT INTO `weenie_properties_attribute_2nd` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`, `current_Level`)
VALUES (520330, 1, 349740, 0, 0, 350000) /* MaxHealth */
     , (520330, 3, 59480, 0, 0, 60000) /* MaxStamina */
     , (520330, 5, 59540, 0, 0, 60000) /* MaxMana */;

INSERT INTO `weenie_properties_skill` (`object_Id`, `type`, `level_From_P_P`, `s_a_c`, `p_p`, `init_Level`, `resistance_At_Last_Check`, `last_Used_Time`)
VALUES (520330, 6, 0, 2, 0, 220, 0, 0) /* MeleeDefense */
     , (520330, 7, 0, 2, 0, 260, 0, 0) /* MissileDefense */
     , (520330, 15, 0, 2, 0, 300, 0, 0) /* MagicDefense */
     , (520330, 16, 0, 2, 0, 200, 0, 0) /* ManaConversion */
     , (520330, 31, 0, 2, 0, 420, 0, 0) /* CreatureEnchantment */
     , (520330, 33, 0, 2, 0, 420, 0, 0) /* LifeMagic */
     , (520330, 34, 0, 2, 0, 440, 0, 0) /* WarMagic */
     , (520330, 44, 0, 2, 0, 480, 0, 0) /* HeavyWeapons */
     , (520330, 45, 0, 2, 0, 480, 0, 0) /* LightWeapons */
     , (520330, 46, 0, 2, 0, 480, 0, 0) /* FinesseWeapons */;

INSERT INTO `weenie_properties_body_part` (`object_Id`, `key`, `d_Type`, `d_Val`, `d_Var`, `base_Armor`, `armor_Vs_Slash`, `armor_Vs_Pierce`, `armor_Vs_Bludgeon`, `armor_Vs_Cold`, `armor_Vs_Fire`, `armor_Vs_Acid`, `armor_Vs_Electric`, `armor_Vs_Nether`, `b_h`, `h_l_f`, `m_l_f`, `l_l_f`, `h_r_f`, `m_r_f`, `l_r_f`, `h_l_b`, `m_l_b`, `l_l_b`, `h_r_b`, `m_r_b`, `l_r_b`)
VALUES (520330, 0, 2, 110, 0.5, 550, 468, 660, 578, 550, 522, 550, 522, 0, 1, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Head */
     , (520330, 16, 2, 0, 0, 550, 468, 660, 578, 550, 522, 550, 522, 0, 2, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4) /* Torso */
     , (520330, 17, 2, 95, 0.5, 550, 468, 660, 578, 550, 522, 550, 522, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Tail */
     , (520330, 21, 2, 0, 0, 550, 468, 660, 578, 550, 522, 550, 522, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Wings */;

INSERT INTO `weenie_properties_spell_book` (`object_Id`, `spell`, `probability`)
VALUES (520330, 4443, 2.05) /* Incantation of Force Bolt */
     , (520330, 4424, 2.1) /* Incantation of Force Arc */
     , (520330, 4444, 2.1) /* Incantation of Force Streak */
     , (520330, 4485, 2.2) /* Incantation of Piercing Vulnerability Other */
     , (520330, 4306, 2.2) /* Incantation of Frailty Other */;

INSERT INTO `weenie_properties_event_filter` (`object_Id`, `event`)
VALUES (520330, 414);

INSERT INTO `weenie_properties_create_list` (`object_Id`, `destination_Type`, `weenie_Class_Id`, `stack_Size`, `palette`, `shade`, `try_To_Bond`)
VALUES (520330, 9, 520332, 0, 0, 1, False);

INSERT INTO `weenie_properties_generator` (`object_Id`, `probability`, `weenie_Class_Id`, `delay`, `init_Create`, `max_Create`, `when_Create`, `where_Create`, `stack_Size`, `palette_Id`, `shade`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`)
VALUES (520330, -1, 520333, 1, 2, 2, 1, 2, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0)
     , (520330, -1, 520334, 1, 2, 2, 1, 2, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0)
     , (520330, -1, 520335, 1, 2, 2, 1, 2, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0)
     , (520330, -1, 520336, 1, 2, 2, 1, 2, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0)
     , (520330, -1, 520337, 1, 1, 1, 1, 2, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0)
     , (520330, -1, 520338, 1, 4, 4, 1, 2, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0) /* Hiveborn Phyntos Swarm x4: the escort */;

INSERT INTO `weenie_properties_emote` (`object_Id`, `category`, `probability`, `weenie_Class_Id`, `style`, `substyle`, `quest`, `vendor_Type`, `min_Health`, `max_Health`)
VALUES (520330, 3 /* Death */, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

SET @parent_id = LAST_INSERT_ID();

INSERT INTO `weenie_properties_emote_action` (`emote_Id`, `order`, `type`, `delay`, `extent`, `motion`, `message`, `test_String`, `min`, `max`, `min_64`, `max_64`, `min_Dbl`, `max_Dbl`, `stat`, `display`, `amount`, `amount_64`, `hero_X_P_64`, `percent`, `spell_Id`, `wealth_Rating`, `treasure_Class`, `treasure_Type`, `p_Script`, `sound`, `destination_Type`, `weenie_Class_Id`, `stack_Size`, `palette`, `shade`, `try_To_Bond`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`)
VALUES (@parent_id, 0, 16 /* WorldBroadcast */, 0, 1, NULL, '%s has slain Hivemind! The droning stops all at once, and the great swarm scatters on the wind.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

/* Specials: Taunt emotes run after each of the boss's attacks. Probabilities are cumulative thresholds (ACE picks the lowest one above a random roll), so each special's own chance per attack is in its comment. */
/* Call the Hive (4%) */
INSERT INTO `weenie_properties_emote` (`object_Id`, `category`, `probability`, `weenie_Class_Id`, `style`, `substyle`, `quest`, `vendor_Type`, `min_Health`, `max_Health`)
VALUES (520330, 14 /* Taunt */, 0.04, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

SET @parent_id = LAST_INSERT_ID();

INSERT INTO `weenie_properties_emote_action` (`emote_Id`, `order`, `type`, `delay`, `extent`, `motion`, `message`, `test_String`, `min`, `max`, `min_64`, `max_64`, `min_Dbl`, `max_Dbl`, `stat`, `display`, `amount`, `amount_64`, `hero_X_P_64`, `percent`, `spell_Id`, `wealth_Rating`, `treasure_Class`, `treasure_Type`, `p_Script`, `sound`, `destination_Type`, `weenie_Class_Id`, `stack_Size`, `palette`, `shade`, `try_To_Bond`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`)
VALUES (@parent_id, 0, 17 /* LocalBroadcast */, 0, 1, NULL, 'Hivemind''s drone rises to a roar and the wasps of the hive pour in to its side!', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
     , (@parent_id, 1, 72 /* Generate */, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

/* Rain of Stingers (3%) */
INSERT INTO `weenie_properties_emote` (`object_Id`, `category`, `probability`, `weenie_Class_Id`, `style`, `substyle`, `quest`, `vendor_Type`, `min_Health`, `max_Health`)
VALUES (520330, 14 /* Taunt */, 0.07, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

SET @parent_id = LAST_INSERT_ID();

INSERT INTO `weenie_properties_emote_action` (`emote_Id`, `order`, `type`, `delay`, `extent`, `motion`, `message`, `test_String`, `min`, `max`, `min_64`, `max_64`, `min_Dbl`, `max_Dbl`, `stat`, `display`, `amount`, `amount_64`, `hero_X_P_64`, `percent`, `spell_Id`, `wealth_Rating`, `treasure_Class`, `treasure_Type`, `p_Script`, `sound`, `destination_Type`, `weenie_Class_Id`, `stack_Size`, `palette`, `shade`, `try_To_Bond`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`)
VALUES (@parent_id, 0, 17 /* LocalBroadcast */, 0, 1, NULL, 'Hivemind boils upward and blots out the sky! Stingers rain down! TAKE COVER!', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
     , (@parent_id, 1, 19 /* CastSpellInstant */, 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1835 /* Force Strike */, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

/* Stinger Ring (5%) */
INSERT INTO `weenie_properties_emote` (`object_Id`, `category`, `probability`, `weenie_Class_Id`, `style`, `substyle`, `quest`, `vendor_Type`, `min_Health`, `max_Health`)
VALUES (520330, 14 /* Taunt */, 0.12, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

SET @parent_id = LAST_INSERT_ID();

INSERT INTO `weenie_properties_emote_action` (`emote_Id`, `order`, `type`, `delay`, `extent`, `motion`, `message`, `test_String`, `min`, `max`, `min_64`, `max_64`, `min_Dbl`, `max_Dbl`, `stat`, `display`, `amount`, `amount_64`, `hero_X_P_64`, `percent`, `spell_Id`, `wealth_Rating`, `treasure_Class`, `treasure_Type`, `p_Script`, `sound`, `destination_Type`, `weenie_Class_Id`, `stack_Size`, `palette`, `shade`, `try_To_Bond`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`)
VALUES (@parent_id, 0, 17 /* LocalBroadcast */, 0, 1, NULL, 'Hivemind pulls tight into a seething ball, about to burst outward! GET BACK!', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
     , (@parent_id, 1, 19 /* CastSpellInstant */, 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1786 /* Force Ring */, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

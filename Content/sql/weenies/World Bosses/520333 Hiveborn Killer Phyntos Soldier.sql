/* JawnTide: mid-level world boss underling (Hivemind), the stock Killer Phyntos Soldier (41800) at level 250 strength (was 215) */

DELETE FROM `weenie` WHERE `class_Id` = 520333;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (520333, 'midbosshivebornkillerphyntossoldier', 10, '2026-12-11 00:00:00') /* Creature */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (520333, 1, 16)
     , (520333, 2, 9)
     , (520333, 3, 21)
     , (520333, 6, -1)
     , (520333, 7, -1)
     , (520333, 16, 1)
     , (520333, 25, 250)
     , (520333, 27, 0)
     , (520333, 68, 13)
     , (520333, 93, 1032)
     , (520333, 133, 4)
     , (520333, 146, 2000000);

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (520333, 1, True)
     , (520333, 12, True)
     , (520333, 13, False)
     , (520333, 14, True)
     , (520333, 19, True);

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (520333, 1, 5)
     , (520333, 2, 0)
     , (520333, 3, 4)
     , (520333, 4, 10)
     , (520333, 5, 3)
     , (520333, 13, 0.4)
     , (520333, 14, 1)
     , (520333, 15, 0.35)
     , (520333, 16, 1)
     , (520333, 17, 0.8)
     , (520333, 18, 1)
     , (520333, 19, 0.8)
     , (520333, 31, 16)
     , (520333, 39, 1.1)
     , (520333, 64, 0.8)
     , (520333, 65, 0.67)
     , (520333, 66, 0.85)
     , (520333, 67, 0.37)
     , (520333, 68, 0.67)
     , (520333, 69, 0.37)
     , (520333, 70, 0.37)
     , (520333, 71, 1)
     , (520333, 72, 1)
     , (520333, 74, 1)
     , (520333, 75, 1)
     , (520333, 104, 10)
     , (520333, 117, 0.5)
     , (520333, 125, 1);

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (520333, 1, 'Hiveborn Killer Phyntos Soldier');

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (520333, 1, 0x02001121)
     , (520333, 2, 0x09000167)
     , (520333, 3, 0x2000000E)
     , (520333, 4, 0x30000011)
     , (520333, 6, 0x040018FE)
     , (520333, 7, 0x10000564)
     , (520333, 8, 0x0600103A)
     , (520333, 22, 0x34000022)
     , (520333, 35, 0x0000083F);

INSERT INTO `weenie_properties_attribute` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`)
VALUES (520333, 1, 380, 0, 0) /* Strength */
     , (520333, 2, 380, 0, 0) /* Endurance */
     , (520333, 3, 360, 0, 0) /* Quickness */
     , (520333, 4, 380, 0, 0) /* Coordination */
     , (520333, 5, 360, 0, 0) /* Focus */
     , (520333, 6, 360, 0, 0) /* Self */;

INSERT INTO `weenie_properties_attribute_2nd` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`, `current_Level`)
VALUES (520333, 1, 9810, 0, 0, 10000) /* MaxHealth */
     , (520333, 3, 4620, 0, 0, 5000) /* MaxStamina */
     , (520333, 5, 4640, 0, 0, 5000) /* MaxMana */;

INSERT INTO `weenie_properties_skill` (`object_Id`, `type`, `level_From_P_P`, `s_a_c`, `p_p`, `init_Level`, `resistance_At_Last_Check`, `last_Used_Time`)
VALUES (520333, 6, 0, 2, 0, 380, 0, 0) /* MeleeDefense */
     , (520333, 7, 0, 2, 0, 360, 0, 0) /* MissileDefense */
     , (520333, 15, 0, 2, 0, 360, 0, 0) /* MagicDefense */
     , (520333, 24, 0, 2, 0, 300, 0, 0) /* Run */
     , (520333, 33, 0, 2, 0, 380, 0, 0) /* LifeMagic */
     , (520333, 34, 0, 2, 0, 400, 0, 0) /* WarMagic */
     , (520333, 45, 0, 3, 0, 450, 0, 0) /* LightWeapons */
     , (520333, 46, 0, 3, 0, 450, 0, 0) /* FinesseWeapons */;

INSERT INTO `weenie_properties_body_part` (`object_Id`, `key`, `d_Type`, `d_Val`, `d_Var`, `base_Armor`, `armor_Vs_Slash`, `armor_Vs_Pierce`, `armor_Vs_Bludgeon`, `armor_Vs_Cold`, `armor_Vs_Fire`, `armor_Vs_Acid`, `armor_Vs_Electric`, `armor_Vs_Nether`, `b_h`, `h_l_f`, `m_l_f`, `l_l_f`, `h_r_f`, `m_r_f`, `l_r_f`, `h_l_b`, `m_l_b`, `l_l_b`, `h_r_b`, `m_r_b`, `l_r_b`)
VALUES (520333, 0, 2, 110, 0.5, 500, 200, 500, 176, 500, 400, 500, 400, 0, 1, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Head */
     , (520333, 16, 4, 0, 0, 500, 200, 500, 176, 500, 400, 500, 400, 0, 2, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4) /* Torso */
     , (520333, 17, 1, 98, 0.75, 500, 200, 500, 176, 500, 400, 500, 400, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Tail */
     , (520333, 21, 4, 0, 0, 500, 200, 500, 176, 500, 400, 500, 400, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Wings */;

INSERT INTO `weenie_properties_spell_book` (`object_Id`, `spell`, `probability`)
VALUES (520333, 4421, 2.02) /* Incantation of Acid Arc */
     , (520333, 4432, 2.02) /* Incantation of Acid Streak */
     , (520333, 4433, 2.02) /* Incantation of Acid Stream */;

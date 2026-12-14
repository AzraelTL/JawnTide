/* JawnTide: mid-level world boss underling (Hivemind), the stock Killer Phyntos Swarm (41801: a cluster of wasps flying together) in black, built like the Hiveborn Killer Phyntos Soldier (520333). Hivemind's escort */

DELETE FROM `weenie` WHERE `class_Id` = 520338;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (520338, 'midbosshivebornphyntosswarm', 10, '2026-12-11 00:00:00') /* Creature */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (520338, 1, 16)
     , (520338, 2, 9)
     , (520338, 3, 39) /* PaletteTemplate - Black */
     , (520338, 6, -1)
     , (520338, 7, -1)
     , (520338, 16, 1)
     , (520338, 25, 250)
     , (520338, 27, 0)
     , (520338, 68, 13)
     , (520338, 93, 1032)
     , (520338, 133, 4)
     , (520338, 146, 2000000);

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (520338, 1, True)
     , (520338, 12, True)
     , (520338, 13, False)
     , (520338, 14, True)
     , (520338, 19, True);

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (520338, 1, 5)
     , (520338, 2, 0)
     , (520338, 3, 4)
     , (520338, 4, 10)
     , (520338, 5, 3)
     , (520338, 12, 0.5) /* Shade */
     , (520338, 13, 0.4)
     , (520338, 14, 1)
     , (520338, 15, 0.35)
     , (520338, 16, 1)
     , (520338, 17, 0.8)
     , (520338, 18, 1)
     , (520338, 19, 0.8)
     , (520338, 31, 16)
     , (520338, 39, 1.3) /* DefaultScale (the stock swarm is 0.8) */
     , (520338, 64, 0.8)
     , (520338, 65, 0.67)
     , (520338, 66, 0.85)
     , (520338, 67, 0.37)
     , (520338, 68, 0.67)
     , (520338, 69, 0.37)
     , (520338, 70, 0.37)
     , (520338, 71, 1)
     , (520338, 72, 1)
     , (520338, 74, 1)
     , (520338, 75, 1)
     , (520338, 104, 10)
     , (520338, 117, 0.5)
     , (520338, 125, 1);

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (520338, 1, 'Hiveborn Phyntos Swarm');

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (520338, 1, 0x02001122) /* Setup - Phyntos swarm */
     , (520338, 2, 0x09000168) /* MotionTable - swarm */
     , (520338, 3, 0x2000000E)
     , (520338, 4, 0x30000011)
     , (520338, 6, 0x040018FE)
     , (520338, 7, 0x10000564)
     , (520338, 8, 0x0600103A)
     , (520338, 22, 0x34000022)
     , (520338, 35, 0x0000083F);

INSERT INTO `weenie_properties_attribute` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`)
VALUES (520338, 1, 380, 0, 0) /* Strength */
     , (520338, 2, 380, 0, 0) /* Endurance */
     , (520338, 3, 360, 0, 0) /* Quickness */
     , (520338, 4, 380, 0, 0) /* Coordination */
     , (520338, 5, 360, 0, 0) /* Focus */
     , (520338, 6, 360, 0, 0) /* Self */;

INSERT INTO `weenie_properties_attribute_2nd` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`, `current_Level`)
VALUES (520338, 1, 9810, 0, 0, 10000) /* MaxHealth */
     , (520338, 3, 4620, 0, 0, 5000) /* MaxStamina */
     , (520338, 5, 4640, 0, 0, 5000) /* MaxMana */;

INSERT INTO `weenie_properties_skill` (`object_Id`, `type`, `level_From_P_P`, `s_a_c`, `p_p`, `init_Level`, `resistance_At_Last_Check`, `last_Used_Time`)
VALUES (520338, 6, 0, 2, 0, 380, 0, 0) /* MeleeDefense */
     , (520338, 7, 0, 2, 0, 360, 0, 0) /* MissileDefense */
     , (520338, 15, 0, 2, 0, 360, 0, 0) /* MagicDefense */
     , (520338, 24, 0, 2, 0, 300, 0, 0) /* Run */
     , (520338, 33, 0, 2, 0, 380, 0, 0) /* LifeMagic */
     , (520338, 34, 0, 2, 0, 400, 0, 0) /* WarMagic */
     , (520338, 45, 0, 3, 0, 450, 0, 0) /* LightWeapons */
     , (520338, 46, 0, 3, 0, 450, 0, 0) /* FinesseWeapons */;

INSERT INTO `weenie_properties_body_part` (`object_Id`, `key`, `d_Type`, `d_Val`, `d_Var`, `base_Armor`, `armor_Vs_Slash`, `armor_Vs_Pierce`, `armor_Vs_Bludgeon`, `armor_Vs_Cold`, `armor_Vs_Fire`, `armor_Vs_Acid`, `armor_Vs_Electric`, `armor_Vs_Nether`, `b_h`, `h_l_f`, `m_l_f`, `l_l_f`, `h_r_f`, `m_r_f`, `l_r_f`, `h_l_b`, `m_l_b`, `l_l_b`, `h_r_b`, `m_r_b`, `l_r_b`)
VALUES (520338, 0, 2, 110, 0.5, 500, 200, 500, 176, 500, 400, 500, 400, 0, 1, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Head */
     , (520338, 16, 4, 0, 0, 500, 200, 500, 176, 500, 400, 500, 400, 0, 2, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4) /* Torso */
     , (520338, 17, 1, 98, 0.75, 500, 200, 500, 176, 500, 400, 500, 400, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Tail */
     , (520338, 21, 4, 0, 0, 500, 200, 500, 176, 500, 400, 500, 400, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Wings */;

INSERT INTO `weenie_properties_spell_book` (`object_Id`, `spell`, `probability`)
VALUES (520338, 4421, 2.02) /* Incantation of Acid Arc */
     , (520338, 4432, 2.02) /* Incantation of Acid Streak */
     , (520338, 4433, 2.02) /* Incantation of Acid Stream */;

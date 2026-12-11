/* JawnTide: mid-level world boss underling (Hivemind), the stock Giant Phyntos Wasp (28253) at level 250 strength (was 100) */

DELETE FROM `weenie` WHERE `class_Id` = 520334;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (520334, 'midbosshiveborngiantphyntoswasp', 10, '2026-12-11 00:00:00') /* Creature */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (520334, 1, 16)
     , (520334, 2, 9)
     , (520334, 3, 11)
     , (520334, 6, -1)
     , (520334, 7, -1)
     , (520334, 16, 1)
     , (520334, 25, 250)
     , (520334, 40, 2)
     , (520334, 68, 13)
     , (520334, 93, 1032)
     , (520334, 133, 4)
     , (520334, 146, 2000000);

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (520334, 1, True)
     , (520334, 6, True)
     , (520334, 11, False)
     , (520334, 12, True)
     , (520334, 13, False)
     , (520334, 14, True)
     , (520334, 19, True)
     , (520334, 50, True);

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (520334, 1, 5)
     , (520334, 2, 0)
     , (520334, 3, 0.6)
     , (520334, 4, 0.5)
     , (520334, 5, 2)
     , (520334, 12, 0.5)
     , (520334, 13, 1.2)
     , (520334, 14, 1)
     , (520334, 15, 1.2)
     , (520334, 16, 1.2)
     , (520334, 17, 1.2)
     , (520334, 18, 1.2)
     , (520334, 19, 0.9)
     , (520334, 31, 30)
     , (520334, 34, 1.9)
     , (520334, 36, 1)
     , (520334, 39, 1.4)
     , (520334, 64, 0.8)
     , (520334, 65, 1)
     , (520334, 66, 0.8)
     , (520334, 67, 0.5)
     , (520334, 68, 0.5)
     , (520334, 69, 0.7)
     , (520334, 70, 1)
     , (520334, 71, 1)
     , (520334, 72, 1)
     , (520334, 73, 1)
     , (520334, 74, 1)
     , (520334, 75, 1)
     , (520334, 80, 3)
     , (520334, 104, 10)
     , (520334, 125, 1);

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (520334, 1, 'Hiveborn Giant Phyntos Wasp');

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (520334, 1, 0x02001121)
     , (520334, 2, 0x09000167)
     , (520334, 3, 0x2000000E)
     , (520334, 4, 0x30000011)
     , (520334, 6, 0x040018FE)
     , (520334, 7, 0x10000564)
     , (520334, 8, 0x0600103A)
     , (520334, 22, 0x34000022)
     , (520334, 35, 0x0000083F);

INSERT INTO `weenie_properties_attribute` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`)
VALUES (520334, 1, 380, 0, 0) /* Strength */
     , (520334, 2, 380, 0, 0) /* Endurance */
     , (520334, 3, 360, 0, 0) /* Quickness */
     , (520334, 4, 380, 0, 0) /* Coordination */
     , (520334, 5, 360, 0, 0) /* Focus */
     , (520334, 6, 360, 0, 0) /* Self */;

INSERT INTO `weenie_properties_attribute_2nd` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`, `current_Level`)
VALUES (520334, 1, 9810, 0, 0, 10000) /* MaxHealth */
     , (520334, 3, 4620, 0, 0, 5000) /* MaxStamina */
     , (520334, 5, 4640, 0, 0, 5000) /* MaxMana */;

INSERT INTO `weenie_properties_skill` (`object_Id`, `type`, `level_From_P_P`, `s_a_c`, `p_p`, `init_Level`, `resistance_At_Last_Check`, `last_Used_Time`)
VALUES (520334, 6, 0, 3, 0, 380, 0, 0) /* MeleeDefense */
     , (520334, 7, 0, 3, 0, 360, 0, 0) /* MissileDefense */
     , (520334, 14, 0, 3, 0, 285, 0, 0) /* ArcaneLore */
     , (520334, 15, 0, 3, 0, 360, 0, 0) /* MagicDefense */
     , (520334, 20, 0, 3, 0, 5, 0, 0) /* Deception */
     , (520334, 22, 0, 3, 0, 800, 0, 0) /* Jump */
     , (520334, 24, 0, 3, 0, 70, 0, 0) /* Run */
     , (520334, 33, 0, 2, 0, 380, 0, 0) /* LifeMagic */
     , (520334, 34, 0, 3, 0, 400, 0, 0) /* WarMagic */
     , (520334, 45, 0, 3, 0, 450, 0, 0) /* LightWeapons */;

INSERT INTO `weenie_properties_body_part` (`object_Id`, `key`, `d_Type`, `d_Val`, `d_Var`, `base_Armor`, `armor_Vs_Slash`, `armor_Vs_Pierce`, `armor_Vs_Bludgeon`, `armor_Vs_Cold`, `armor_Vs_Fire`, `armor_Vs_Acid`, `armor_Vs_Electric`, `armor_Vs_Nether`, `b_h`, `h_l_f`, `m_l_f`, `l_l_f`, `h_r_f`, `m_r_f`, `l_r_f`, `h_l_b`, `m_l_b`, `l_l_b`, `h_r_b`, `m_r_b`, `l_r_b`)
VALUES (520334, 0, 2, 110, 0.5, 500, 600, 500, 600, 600, 600, 600, 450, 0, 1, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Head */
     , (520334, 16, 4, 0, 0, 500, 600, 500, 600, 600, 600, 600, 450, 0, 2, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4) /* Torso */
     , (520334, 17, 1, 110, 0.75, 500, 600, 500, 600, 600, 600, 600, 450, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Tail */
     , (520334, 21, 4, 0, 0, 500, 600, 500, 600, 600, 600, 600, 450, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Wings */;

INSERT INTO `weenie_properties_spell_book` (`object_Id`, `spell`, `probability`)
VALUES (520334, 4433, 2.2) /* Incantation of Acid Stream */
     , (520334, 4432, 2.1) /* Incantation of Acid Streak */
     , (520334, 4421, 2.1) /* Incantation of Acid Arc */;

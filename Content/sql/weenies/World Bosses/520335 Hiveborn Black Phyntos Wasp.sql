/* JawnTide: mid-level world boss underling (Hivemind), the stock Black Phyntos Wasp (28248) at level 250 strength (was 80) */

DELETE FROM `weenie` WHERE `class_Id` = 520335;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (520335, 'midbosshivebornblackphyntoswasp', 10, '2026-12-11 00:00:00') /* Creature */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (520335, 1, 16)
     , (520335, 2, 9)
     , (520335, 3, 39)
     , (520335, 6, -1)
     , (520335, 7, -1)
     , (520335, 16, 1)
     , (520335, 25, 250)
     , (520335, 40, 2)
     , (520335, 68, 13)
     , (520335, 93, 1032)
     , (520335, 133, 4)
     , (520335, 146, 2000000);

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (520335, 1, True)
     , (520335, 6, True)
     , (520335, 11, False)
     , (520335, 12, True)
     , (520335, 13, False)
     , (520335, 14, True)
     , (520335, 19, True)
     , (520335, 50, True);

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (520335, 1, 5)
     , (520335, 2, 0)
     , (520335, 3, 0.6)
     , (520335, 4, 0.5)
     , (520335, 5, 2)
     , (520335, 12, 0.5)
     , (520335, 13, 1.2)
     , (520335, 14, 1.2)
     , (520335, 15, 0.9)
     , (520335, 16, 1.1)
     , (520335, 17, 1.1)
     , (520335, 18, 1.1)
     , (520335, 19, 1.7)
     , (520335, 31, 30)
     , (520335, 34, 1.9)
     , (520335, 36, 1)
     , (520335, 39, 1.2)
     , (520335, 64, 0.8)
     , (520335, 65, 0.8)
     , (520335, 66, 1)
     , (520335, 67, 0.5)
     , (520335, 68, 0.5)
     , (520335, 69, 0.7)
     , (520335, 70, 0.2)
     , (520335, 71, 1)
     , (520335, 72, 1)
     , (520335, 73, 1)
     , (520335, 74, 1)
     , (520335, 75, 1)
     , (520335, 80, 3)
     , (520335, 104, 10)
     , (520335, 125, 1);

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (520335, 1, 'Hiveborn Black Phyntos Wasp');

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (520335, 1, 0x02001121)
     , (520335, 2, 0x09000167)
     , (520335, 3, 0x2000000E)
     , (520335, 4, 0x30000011)
     , (520335, 6, 0x040018FE)
     , (520335, 7, 0x10000564)
     , (520335, 8, 0x0600103A)
     , (520335, 22, 0x34000022)
     , (520335, 35, 0x0000083F);

INSERT INTO `weenie_properties_attribute` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`)
VALUES (520335, 1, 380, 0, 0) /* Strength */
     , (520335, 2, 380, 0, 0) /* Endurance */
     , (520335, 3, 360, 0, 0) /* Quickness */
     , (520335, 4, 380, 0, 0) /* Coordination */
     , (520335, 5, 360, 0, 0) /* Focus */
     , (520335, 6, 360, 0, 0) /* Self */;

INSERT INTO `weenie_properties_attribute_2nd` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`, `current_Level`)
VALUES (520335, 1, 9810, 0, 0, 10000) /* MaxHealth */
     , (520335, 3, 4620, 0, 0, 5000) /* MaxStamina */
     , (520335, 5, 4640, 0, 0, 5000) /* MaxMana */;

INSERT INTO `weenie_properties_skill` (`object_Id`, `type`, `level_From_P_P`, `s_a_c`, `p_p`, `init_Level`, `resistance_At_Last_Check`, `last_Used_Time`)
VALUES (520335, 6, 0, 3, 0, 380, 0, 0) /* MeleeDefense */
     , (520335, 7, 0, 3, 0, 360, 0, 0) /* MissileDefense */
     , (520335, 14, 0, 3, 0, 285, 0, 0) /* ArcaneLore */
     , (520335, 15, 0, 3, 0, 360, 0, 0) /* MagicDefense */
     , (520335, 20, 0, 3, 0, 5, 0, 0) /* Deception */
     , (520335, 22, 0, 3, 0, 800, 0, 0) /* Jump */
     , (520335, 24, 0, 3, 0, 70, 0, 0) /* Run */
     , (520335, 33, 0, 2, 0, 380, 0, 0) /* LifeMagic */
     , (520335, 34, 0, 3, 0, 400, 0, 0) /* WarMagic */
     , (520335, 45, 0, 3, 0, 450, 0, 0) /* LightWeapons */;

INSERT INTO `weenie_properties_body_part` (`object_Id`, `key`, `d_Type`, `d_Val`, `d_Var`, `base_Armor`, `armor_Vs_Slash`, `armor_Vs_Pierce`, `armor_Vs_Bludgeon`, `armor_Vs_Cold`, `armor_Vs_Fire`, `armor_Vs_Acid`, `armor_Vs_Electric`, `armor_Vs_Nether`, `b_h`, `h_l_f`, `m_l_f`, `l_l_f`, `h_r_f`, `m_r_f`, `l_r_f`, `h_l_b`, `m_l_b`, `l_l_b`, `h_r_b`, `m_r_b`, `l_r_b`)
VALUES (520335, 0, 2, 110, 0.5, 500, 600, 600, 450, 550, 550, 550, 850, 0, 1, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Head */
     , (520335, 16, 4, 0, 0, 500, 600, 600, 450, 550, 550, 550, 850, 0, 2, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4) /* Torso */
     , (520335, 17, 1, 110, 0.5, 500, 600, 600, 450, 550, 550, 550, 850, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Tail */
     , (520335, 21, 4, 0, 0, 500, 600, 600, 450, 550, 550, 550, 850, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Wings */;

INSERT INTO `weenie_properties_spell_book` (`object_Id`, `spell`, `probability`)
VALUES (520335, 4451, 2.15) /* Incantation of Lightning Bolt */
     , (520335, 4452, 2.1) /* Incantation of Lightning Streak */
     , (520335, 4426, 2.1) /* Incantation of Lightning Arc */;

/* JawnTide: mid-level world boss underling (Hivemind), the stock Poisonous Brier Wasp (52620) at level 250 strength (was 265) */

DELETE FROM `weenie` WHERE `class_Id` = 520337;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (520337, 'midbosshivebornpoisonousbrierwasp', 10, '2026-12-11 00:00:00') /* Creature */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (520337, 1, 16)
     , (520337, 2, 9)
     , (520337, 3, 27)
     , (520337, 6, -1)
     , (520337, 7, -1)
     , (520337, 16, 1)
     , (520337, 25, 250)
     , (520337, 81, 1)
     , (520337, 82, 0)
     , (520337, 93, 4195336)
     , (520337, 133, 4)
     , (520337, 146, 2000000)
     , (520337, 332, 164)
     , (520337, 386, 10);

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (520337, 1, True)
     , (520337, 12, True)
     , (520337, 14, True)
     , (520337, 19, True)
     , (520337, 42, True);

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (520337, 1, 5)
     , (520337, 2, 0)
     , (520337, 3, 0.6)
     , (520337, 4, 0.5)
     , (520337, 5, 2)
     , (520337, 12, 0)
     , (520337, 13, 0.8)
     , (520337, 14, 0.8)
     , (520337, 15, 0.8)
     , (520337, 16, 0.8)
     , (520337, 17, 1)
     , (520337, 18, 0.8)
     , (520337, 19, 1)
     , (520337, 31, 30)
     , (520337, 34, 1.9)
     , (520337, 36, 1)
     , (520337, 39, 1.6)
     , (520337, 64, 0.6)
     , (520337, 65, 0.6)
     , (520337, 66, 0.6)
     , (520337, 67, 0.4)
     , (520337, 68, 0.7)
     , (520337, 69, 0.7)
     , (520337, 70, 0.4)
     , (520337, 80, 3)
     , (520337, 104, 10)
     , (520337, 125, 1)
     , (520337, 166, 1);

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (520337, 1, 'Hiveborn Poisonous Brier Wasp');

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (520337, 1, 0x02001121)
     , (520337, 2, 0x09000167)
     , (520337, 3, 0x2000000E)
     , (520337, 4, 0x30000011)
     , (520337, 6, 0x040018FE)
     , (520337, 7, 0x10000564)
     , (520337, 8, 0x0600103A)
     , (520337, 22, 0x34000022)
     , (520337, 35, 0x0000083F);

INSERT INTO `weenie_properties_attribute` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`)
VALUES (520337, 1, 380, 0, 0) /* Strength */
     , (520337, 2, 380, 0, 0) /* Endurance */
     , (520337, 3, 360, 0, 0) /* Quickness */
     , (520337, 4, 380, 0, 0) /* Coordination */
     , (520337, 5, 360, 0, 0) /* Focus */
     , (520337, 6, 360, 0, 0) /* Self */;

INSERT INTO `weenie_properties_attribute_2nd` (`object_Id`, `type`, `init_Level`, `level_From_C_P`, `c_P_Spent`, `current_Level`)
VALUES (520337, 1, 9810, 0, 0, 10000) /* MaxHealth */
     , (520337, 3, 4620, 0, 0, 5000) /* MaxStamina */
     , (520337, 5, 4640, 0, 0, 5000) /* MaxMana */;

INSERT INTO `weenie_properties_skill` (`object_Id`, `type`, `level_From_P_P`, `s_a_c`, `p_p`, `init_Level`, `resistance_At_Last_Check`, `last_Used_Time`)
VALUES (520337, 6, 0, 2, 0, 380, 0, 0) /* MeleeDefense */
     , (520337, 7, 0, 2, 0, 360, 0, 0) /* MissileDefense */
     , (520337, 15, 0, 2, 0, 360, 0, 0) /* MagicDefense */
     , (520337, 16, 0, 2, 0, 250, 0, 0) /* ManaConversion */
     , (520337, 31, 0, 2, 0, 380, 0, 0) /* CreatureEnchantment */
     , (520337, 33, 0, 2, 0, 380, 0, 0) /* LifeMagic */
     , (520337, 34, 0, 2, 0, 400, 0, 0) /* WarMagic */
     , (520337, 41, 0, 2, 0, 450, 0, 0) /* TwoHandedCombat */
     , (520337, 43, 0, 2, 0, 400, 0, 0) /* VoidMagic */
     , (520337, 44, 0, 2, 0, 450, 0, 0) /* HeavyWeapons */
     , (520337, 45, 0, 2, 0, 450, 0, 0) /* LightWeapons */
     , (520337, 46, 0, 2, 0, 450, 0, 0) /* FinesseWeapons */
     , (520337, 47, 0, 2, 0, 450, 0, 0) /* MissileWeapons */;

INSERT INTO `weenie_properties_body_part` (`object_Id`, `key`, `d_Type`, `d_Val`, `d_Var`, `base_Armor`, `armor_Vs_Slash`, `armor_Vs_Pierce`, `armor_Vs_Bludgeon`, `armor_Vs_Cold`, `armor_Vs_Fire`, `armor_Vs_Acid`, `armor_Vs_Electric`, `armor_Vs_Nether`, `b_h`, `h_l_f`, `m_l_f`, `l_l_f`, `h_r_f`, `m_r_f`, `l_r_f`, `h_l_b`, `m_l_b`, `l_l_b`, `h_r_b`, `m_r_b`, `l_r_b`)
VALUES (520337, 0, 2, 88, 0.5, 500, 400, 400, 400, 400, 500, 400, 500, 0, 1, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Head */
     , (520337, 16, 4, 0, 0, 500, 400, 400, 400, 400, 500, 400, 500, 0, 2, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4, 0.4) /* Torso */
     , (520337, 17, 1, 110, 0.75, 500, 400, 400, 400, 400, 500, 400, 500, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Tail */
     , (520337, 21, 4, 0, 0, 500, 400, 400, 400, 400, 500, 400, 500, 0, 2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2, 0.2) /* Wings */;

INSERT INTO `weenie_properties_spell_book` (`object_Id`, `spell`, `probability`)
VALUES (520337, 4312, 2.1) /* Incantation of Imperil Other */;

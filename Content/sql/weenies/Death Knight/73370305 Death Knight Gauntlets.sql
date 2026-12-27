DELETE FROM `weenie` WHERE `class_Id` = 73370305;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370305, 'ace73370305-deathknightgauntlets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370305,   1,          2) /* ItemType - Armor */
     , (73370305,   3,         39) /* PaletteTemplate - Black */
     , (73370305,   4,      32768) /* ClothingPriority - Hands */
     , (73370305,   5,        919) /* EncumbranceVal */
     , (73370305,   8,        460) /* Mass */
     , (73370305,   9,         32) /* ValidLocations - HandWear */
     , (73370305,  16,          1) /* ItemUseable - No */
     , (73370305,  19,       1600) /* Value */
     , (73370305,  27,         32) /* ArmorType - Metal */
     , (73370305,  28,        150) /* ArmorLevel */
     , (73370305,  44,          3) /* Damage */
     , (73370305,  45,          4) /* DamageType - Bludgeon */
     , (73370305,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370305, 124,          3) /* Version */
     , (73370305, 169,  151651588) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370305,  22, True ) /* Inscribable */
     , (73370305, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370305,  12,       0) /* Shade */
     , (73370305,  13,     1.3) /* ArmorModVsSlash */
     , (73370305,  14,       1) /* ArmorModVsPierce */
     , (73370305,  15,       1) /* ArmorModVsBludgeon */
     , (73370305,  16,     0.4) /* ArmorModVsCold */
     , (73370305,  17,     0.4) /* ArmorModVsFire */
     , (73370305,  18,     0.6) /* ArmorModVsAcid */
     , (73370305,  19,     0.4) /* ArmorModVsElectric */
     , (73370305,  22,    0.75) /* DamageVariance */
     , (73370305, 110,       1) /* BulkMod */
     , (73370305, 111,       1) /* SizeMod */
     , (73370305, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370305,   1, 'Death Knight Gauntlets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370305,   1, 0x020000D8) /* Setup */
     , (73370305,   3, 0x20000014) /* SoundTable */
     , (73370305,   6, 0x0400007E) /* PaletteBase */
     , (73370305,   7, 0x10000A55) /* ClothingBase */
     , (73370305,   8, 0x06000FCD) /* Icon */
     , (73370305,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370305,  36, 0x0E000012) /* MutateFilter */
     , (73370305,  46, 0x38000032) /* TsysMutationFilter */
     , (73370305,  50, 0x06006412) /* IconOverlay */;

DELETE FROM `weenie` WHERE `class_Id` = 73370365;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370365, 'ace73370365-reddeathknightgauntlets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370365,   1,          2) /* ItemType - Armor */
     , (73370365,   3,         14) /* PaletteTemplate - Red */
     , (73370365,   4,      32768) /* ClothingPriority - Hands */
     , (73370365,   5,        919) /* EncumbranceVal */
     , (73370365,   8,        460) /* Mass */
     , (73370365,   9,         32) /* ValidLocations - HandWear */
     , (73370365,  16,          1) /* ItemUseable - No */
     , (73370365,  19,       1600) /* Value */
     , (73370365,  27,         32) /* ArmorType - Metal */
     , (73370365,  28,        150) /* ArmorLevel */
     , (73370365,  44,          3) /* Damage */
     , (73370365,  45,          4) /* DamageType - Bludgeon */
     , (73370365,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370365, 124,          3) /* Version */
     , (73370365, 169,  151651588) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370365,  22, True ) /* Inscribable */
     , (73370365, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370365,  12,       0) /* Shade */
     , (73370365,  13,     1.3) /* ArmorModVsSlash */
     , (73370365,  14,       1) /* ArmorModVsPierce */
     , (73370365,  15,       1) /* ArmorModVsBludgeon */
     , (73370365,  16,     0.4) /* ArmorModVsCold */
     , (73370365,  17,     0.4) /* ArmorModVsFire */
     , (73370365,  18,     0.6) /* ArmorModVsAcid */
     , (73370365,  19,     0.4) /* ArmorModVsElectric */
     , (73370365,  22,    0.75) /* DamageVariance */
     , (73370365, 110,       1) /* BulkMod */
     , (73370365, 111,       1) /* SizeMod */
     , (73370365, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370365,   1, 'Death Knight Gauntlets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370365,   1, 0x020000D8) /* Setup */
     , (73370365,   3, 0x20000014) /* SoundTable */
     , (73370365,   6, 0x0400007E) /* PaletteBase */
     , (73370365,   7, 0x10000A55) /* ClothingBase */
     , (73370365,   8, 0x06000FCD) /* Icon */
     , (73370365,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370365,  36, 0x0E000012) /* MutateFilter */
     , (73370365,  46, 0x38000032) /* TsysMutationFilter */
     , (73370365,  50, 0x06006413) /* IconOverlay */;

DELETE FROM `weenie` WHERE `class_Id` = 73370325;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370325, 'ace73370325-greendeathknightgauntlets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370325,   1,          2) /* ItemType - Armor */
     , (73370325,   3,          8) /* PaletteTemplate - Green */
     , (73370325,   4,      32768) /* ClothingPriority - Hands */
     , (73370325,   5,        919) /* EncumbranceVal */
     , (73370325,   8,        460) /* Mass */
     , (73370325,   9,         32) /* ValidLocations - HandWear */
     , (73370325,  16,          1) /* ItemUseable - No */
     , (73370325,  19,       1600) /* Value */
     , (73370325,  27,         32) /* ArmorType - Metal */
     , (73370325,  28,        150) /* ArmorLevel */
     , (73370325,  44,          3) /* Damage */
     , (73370325,  45,          4) /* DamageType - Bludgeon */
     , (73370325,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370325, 124,          3) /* Version */
     , (73370325, 169,  151651588) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370325,  22, True ) /* Inscribable */
     , (73370325, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370325,  12,       0) /* Shade */
     , (73370325,  13,     1.3) /* ArmorModVsSlash */
     , (73370325,  14,       1) /* ArmorModVsPierce */
     , (73370325,  15,       1) /* ArmorModVsBludgeon */
     , (73370325,  16,     0.4) /* ArmorModVsCold */
     , (73370325,  17,     0.4) /* ArmorModVsFire */
     , (73370325,  18,     0.6) /* ArmorModVsAcid */
     , (73370325,  19,     0.4) /* ArmorModVsElectric */
     , (73370325,  22,    0.75) /* DamageVariance */
     , (73370325, 110,       1) /* BulkMod */
     , (73370325, 111,       1) /* SizeMod */
     , (73370325, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370325,   1, 'Death Knight Gauntlets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370325,   1, 0x020000D8) /* Setup */
     , (73370325,   3, 0x20000014) /* SoundTable */
     , (73370325,   6, 0x0400007E) /* PaletteBase */
     , (73370325,   7, 0x10000A55) /* ClothingBase */
     , (73370325,   8, 0x06000FCD) /* Icon */
     , (73370325,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370325,  36, 0x0E000012) /* MutateFilter */
     , (73370325,  46, 0x38000032) /* TsysMutationFilter */
     , (73370325,  50, 0x06006413) /* IconOverlay */;

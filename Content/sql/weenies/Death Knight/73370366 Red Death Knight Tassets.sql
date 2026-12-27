DELETE FROM `weenie` WHERE `class_Id` = 73370366;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370366, 'ace73370366-reddeathknighttassets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370366,   1,          2) /* ItemType - Armor */
     , (73370366,   3,         14) /* PaletteTemplate - Red */
     , (73370366,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370366,   5,        919) /* EncumbranceVal */
     , (73370366,   8,        460) /* Mass */
     , (73370366,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370366,  16,          1) /* ItemUseable - No */
     , (73370366,  19,        653) /* Value */
     , (73370366,  27,         32) /* ArmorType - Metal */
     , (73370366,  28,        110) /* ArmorLevel */
     , (73370366,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370366, 124,          3) /* Version */
     , (73370366, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370366,  22, True ) /* Inscribable */
     , (73370366, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370366,  12,       0) /* Shade */
     , (73370366,  13,     1.3) /* ArmorModVsSlash */
     , (73370366,  14,       1) /* ArmorModVsPierce */
     , (73370366,  15,       1) /* ArmorModVsBludgeon */
     , (73370366,  16,     0.4) /* ArmorModVsCold */
     , (73370366,  17,     0.4) /* ArmorModVsFire */
     , (73370366,  18,     0.6) /* ArmorModVsAcid */
     , (73370366,  19,     0.4) /* ArmorModVsElectric */
     , (73370366,  39,    1.33) /* DefaultScale */
     , (73370366, 110,       1) /* BulkMod */
     , (73370366, 111,       1) /* SizeMod */
     , (73370366, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370366,   1, 'Death Knight Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370366,   1, 0x020000E0) /* Setup */
     , (73370366,   3, 0x20000014) /* SoundTable */
     , (73370366,   6, 0x0400007E) /* PaletteBase */
     , (73370366,   7, 0x10000A56) /* ClothingBase */
     , (73370366,   8, 0x0600275B) /* Icon */
     , (73370366,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370366,  36, 0x0E000012) /* MutateFilter */
     , (73370366,  46, 0x38000032) /* TsysMutationFilter */
     , (73370366,  50, 0x06006413) /* IconOverlay */;

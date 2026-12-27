DELETE FROM `weenie` WHERE `class_Id` = 73370406;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370406, 'ace73370406-copperdeathknighttassets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370406,   1,          2) /* ItemType - Armor */
     , (73370406,   3,         25) /* PaletteTemplate - DarkCopperMetal */
     , (73370406,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370406,   5,        919) /* EncumbranceVal */
     , (73370406,   8,        460) /* Mass */
     , (73370406,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370406,  16,          1) /* ItemUseable - No */
     , (73370406,  19,        653) /* Value */
     , (73370406,  27,         32) /* ArmorType - Metal */
     , (73370406,  28,        110) /* ArmorLevel */
     , (73370406,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370406, 124,          3) /* Version */
     , (73370406, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370406,  22, True ) /* Inscribable */
     , (73370406, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370406,  12,       0) /* Shade */
     , (73370406,  13,     1.3) /* ArmorModVsSlash */
     , (73370406,  14,       1) /* ArmorModVsPierce */
     , (73370406,  15,       1) /* ArmorModVsBludgeon */
     , (73370406,  16,     0.4) /* ArmorModVsCold */
     , (73370406,  17,     0.4) /* ArmorModVsFire */
     , (73370406,  18,     0.6) /* ArmorModVsAcid */
     , (73370406,  19,     0.4) /* ArmorModVsElectric */
     , (73370406,  39,    1.33) /* DefaultScale */
     , (73370406, 110,       1) /* BulkMod */
     , (73370406, 111,       1) /* SizeMod */
     , (73370406, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370406,   1, 'Death Knight Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370406,   1, 0x020000E0) /* Setup */
     , (73370406,   3, 0x20000014) /* SoundTable */
     , (73370406,   6, 0x0400007E) /* PaletteBase */
     , (73370406,   7, 0x10000A56) /* ClothingBase */
     , (73370406,   8, 0x0600275B) /* Icon */
     , (73370406,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370406,  36, 0x0E000012) /* MutateFilter */
     , (73370406,  46, 0x38000032) /* TsysMutationFilter */
     , (73370406,  50, 0x06006413) /* IconOverlay */;

DELETE FROM `weenie` WHERE `class_Id` = 73370346;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370346, 'ace73370346-whitedeathknighttassets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370346,   1,          2) /* ItemType - Armor */
     , (73370346,   3,          9) /* PaletteTemplate - Grey */
     , (73370346,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370346,   5,        919) /* EncumbranceVal */
     , (73370346,   8,        460) /* Mass */
     , (73370346,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370346,  16,          1) /* ItemUseable - No */
     , (73370346,  19,        653) /* Value */
     , (73370346,  27,         32) /* ArmorType - Metal */
     , (73370346,  28,        110) /* ArmorLevel */
     , (73370346,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370346, 124,          3) /* Version */
     , (73370346, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370346,  22, True ) /* Inscribable */
     , (73370346, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370346,  12,       0) /* Shade */
     , (73370346,  13,     1.3) /* ArmorModVsSlash */
     , (73370346,  14,       1) /* ArmorModVsPierce */
     , (73370346,  15,       1) /* ArmorModVsBludgeon */
     , (73370346,  16,     0.4) /* ArmorModVsCold */
     , (73370346,  17,     0.4) /* ArmorModVsFire */
     , (73370346,  18,     0.6) /* ArmorModVsAcid */
     , (73370346,  19,     0.4) /* ArmorModVsElectric */
     , (73370346,  39,    1.33) /* DefaultScale */
     , (73370346, 110,       1) /* BulkMod */
     , (73370346, 111,       1) /* SizeMod */
     , (73370346, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370346,   1, 'Death Knight Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370346,   1, 0x020000E0) /* Setup */
     , (73370346,   3, 0x20000014) /* SoundTable */
     , (73370346,   6, 0x0400007E) /* PaletteBase */
     , (73370346,   7, 0x10000A56) /* ClothingBase */
     , (73370346,   8, 0x0600275B) /* Icon */
     , (73370346,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370346,  36, 0x0E000012) /* MutateFilter */
     , (73370346,  46, 0x38000032) /* TsysMutationFilter */
     , (73370346,  50, 0x06006413) /* IconOverlay */;

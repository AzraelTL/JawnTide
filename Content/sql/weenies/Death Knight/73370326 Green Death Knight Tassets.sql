DELETE FROM `weenie` WHERE `class_Id` = 73370326;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370326, 'ace73370326-greendeathknighttassets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370326,   1,          2) /* ItemType - Armor */
     , (73370326,   3,          8) /* PaletteTemplate - Green */
     , (73370326,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370326,   5,        919) /* EncumbranceVal */
     , (73370326,   8,        460) /* Mass */
     , (73370326,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370326,  16,          1) /* ItemUseable - No */
     , (73370326,  19,        653) /* Value */
     , (73370326,  27,         32) /* ArmorType - Metal */
     , (73370326,  28,        110) /* ArmorLevel */
     , (73370326,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370326, 124,          3) /* Version */
     , (73370326, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370326,  22, True ) /* Inscribable */
     , (73370326, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370326,  12,       0) /* Shade */
     , (73370326,  13,     1.3) /* ArmorModVsSlash */
     , (73370326,  14,       1) /* ArmorModVsPierce */
     , (73370326,  15,       1) /* ArmorModVsBludgeon */
     , (73370326,  16,     0.4) /* ArmorModVsCold */
     , (73370326,  17,     0.4) /* ArmorModVsFire */
     , (73370326,  18,     0.6) /* ArmorModVsAcid */
     , (73370326,  19,     0.4) /* ArmorModVsElectric */
     , (73370326,  39,    1.33) /* DefaultScale */
     , (73370326, 110,       1) /* BulkMod */
     , (73370326, 111,       1) /* SizeMod */
     , (73370326, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370326,   1, 'Death Knight Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370326,   1, 0x020000E0) /* Setup */
     , (73370326,   3, 0x20000014) /* SoundTable */
     , (73370326,   6, 0x0400007E) /* PaletteBase */
     , (73370326,   7, 0x10000A56) /* ClothingBase */
     , (73370326,   8, 0x0600275B) /* Icon */
     , (73370326,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370326,  36, 0x0E000012) /* MutateFilter */
     , (73370326,  46, 0x38000032) /* TsysMutationFilter */
     , (73370326,  50, 0x06006413) /* IconOverlay */;

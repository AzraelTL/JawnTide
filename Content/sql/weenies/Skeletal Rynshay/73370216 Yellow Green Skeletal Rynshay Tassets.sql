DELETE FROM `weenie` WHERE `class_Id` = 73370216;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370216, 'ace73370216-yellowgreenskeletalrynshaytassets', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370216,   1,          2) /* ItemType - Armor */
     , (73370216,   3,          4) /* PaletteTemplate - Brown */
     , (73370216,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370216,   5,        919) /* EncumbranceVal */
     , (73370216,   8,        460) /* Mass */
     , (73370216,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370216,  16,          1) /* ItemUseable - No */
     , (73370216,  19,        653) /* Value */
     , (73370216,  27,         32) /* ArmorType - Metal */
     , (73370216,  28,        110) /* ArmorLevel */
     , (73370216,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370216, 124,          3) /* Version */
     , (73370216, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370216,  22, True ) /* Inscribable */
     , (73370216, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370216,  12,    0.66) /* Shade */
     , (73370216,  13,     1.3) /* ArmorModVsSlash */
     , (73370216,  14,       1) /* ArmorModVsPierce */
     , (73370216,  15,       1) /* ArmorModVsBludgeon */
     , (73370216,  16,     0.4) /* ArmorModVsCold */
     , (73370216,  17,     0.4) /* ArmorModVsFire */
     , (73370216,  18,     0.6) /* ArmorModVsAcid */
     , (73370216,  19,     0.4) /* ArmorModVsElectric */
     , (73370216,  39,    1.33) /* DefaultScale */
     , (73370216, 110,       1) /* BulkMod */
     , (73370216, 111,       1) /* SizeMod */
     , (73370216, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370216,   1, 'Skeletal Rynshay Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370216,   1, 0x020000E0) /* Setup */
     , (73370216,   3, 0x20000014) /* SoundTable */
     , (73370216,   6, 0x0400007E) /* PaletteBase */
     , (73370216,   7, 0x10000A16) /* ClothingBase */
     , (73370216,   8, 0x0600275B) /* Icon */
     , (73370216,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370216,  36, 0x0E000012) /* MutateFilter */
     , (73370216,  46, 0x38000032) /* TsysMutationFilter */
     , (73370216,  50, 0x06006412) /* IconOverlay */;

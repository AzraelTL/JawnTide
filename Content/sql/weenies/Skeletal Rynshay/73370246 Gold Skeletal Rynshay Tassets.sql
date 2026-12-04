DELETE FROM `weenie` WHERE `class_Id` = 73370246;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370246, 'ace73370246-goldskeletalrynshaytassets', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370246,   1,          2) /* ItemType - Armor */
     , (73370246,   3,          4) /* PaletteTemplate - Brown */
     , (73370246,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370246,   5,        919) /* EncumbranceVal */
     , (73370246,   8,        460) /* Mass */
     , (73370246,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370246,  16,          1) /* ItemUseable - No */
     , (73370246,  19,        653) /* Value */
     , (73370246,  27,         32) /* ArmorType - Metal */
     , (73370246,  28,        110) /* ArmorLevel */
     , (73370246,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370246, 124,          3) /* Version */
     , (73370246, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370246,  22, True ) /* Inscribable */
     , (73370246, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370246,  12,    0.66) /* Shade */
     , (73370246,  13,     1.3) /* ArmorModVsSlash */
     , (73370246,  14,       1) /* ArmorModVsPierce */
     , (73370246,  15,       1) /* ArmorModVsBludgeon */
     , (73370246,  16,     0.4) /* ArmorModVsCold */
     , (73370246,  17,     0.4) /* ArmorModVsFire */
     , (73370246,  18,     0.6) /* ArmorModVsAcid */
     , (73370246,  19,     0.4) /* ArmorModVsElectric */
     , (73370246,  39,    1.33) /* DefaultScale */
     , (73370246, 110,       1) /* BulkMod */
     , (73370246, 111,       1) /* SizeMod */
     , (73370246, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370246,   1, 'Skeletal Rynshay Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370246,   1, 0x020000E0) /* Setup */
     , (73370246,   3, 0x20000014) /* SoundTable */
     , (73370246,   6, 0x0400007E) /* PaletteBase */
     , (73370246,   7, 0x10000A46) /* ClothingBase */
     , (73370246,   8, 0x0600275B) /* Icon */
     , (73370246,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370246,  36, 0x0E000012) /* MutateFilter */
     , (73370246,  46, 0x38000032) /* TsysMutationFilter */
     , (73370246,  50, 0x06006412) /* IconOverlay */;

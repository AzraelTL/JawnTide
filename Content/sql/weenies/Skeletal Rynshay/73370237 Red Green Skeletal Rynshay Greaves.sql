DELETE FROM `weenie` WHERE `class_Id` = 73370237;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370237, 'ace73370237-redgreenskeletalrynshaygreaves', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370237,   1,          2) /* ItemType - Armor */
     , (73370237,   3,          4) /* PaletteTemplate - Brown */
     , (73370237,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370237,   5,        919) /* EncumbranceVal */
     , (73370237,   8,        460) /* Mass */
     , (73370237,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370237,  16,          1) /* ItemUseable - No */
     , (73370237,  19,       1600) /* Value */
     , (73370237,  27,         32) /* ArmorType - Metal */
     , (73370237,  28,        110) /* ArmorLevel */
     , (73370237,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370237, 124,          3) /* Version */
     , (73370237, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370237,  22, True ) /* Inscribable */
     , (73370237, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370237,  12,    0.66) /* Shade */
     , (73370237,  13,     1.3) /* ArmorModVsSlash */
     , (73370237,  14,       1) /* ArmorModVsPierce */
     , (73370237,  15,       1) /* ArmorModVsBludgeon */
     , (73370237,  16,     0.4) /* ArmorModVsCold */
     , (73370237,  17,     0.4) /* ArmorModVsFire */
     , (73370237,  18,     0.6) /* ArmorModVsAcid */
     , (73370237,  19,     0.4) /* ArmorModVsElectric */
     , (73370237,  39,    1.33) /* DefaultScale */
     , (73370237, 110,       1) /* BulkMod */
     , (73370237, 111,       1) /* SizeMod */
     , (73370237, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370237,   1, 'Skeletal Rynshay Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370237,   1, 0x020000D1) /* Setup */
     , (73370237,   3, 0x20000014) /* SoundTable */
     , (73370237,   6, 0x0400007E) /* PaletteBase */
     , (73370237,   7, 0x10000A37) /* ClothingBase */
     , (73370237,   8, 0x06001307) /* Icon */
     , (73370237,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370237,  36, 0x0E000012) /* MutateFilter */
     , (73370237,  46, 0x38000032) /* TsysMutationFilter */
     , (73370237,  50, 0x06006412) /* IconOverlay */;

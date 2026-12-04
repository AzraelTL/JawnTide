DELETE FROM `weenie` WHERE `class_Id` = 73370217;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370217, 'ace73370217-yellowgreenskeletalrynshaygreaves', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370217,   1,          2) /* ItemType - Armor */
     , (73370217,   3,          4) /* PaletteTemplate - Brown */
     , (73370217,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370217,   5,        919) /* EncumbranceVal */
     , (73370217,   8,        460) /* Mass */
     , (73370217,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370217,  16,          1) /* ItemUseable - No */
     , (73370217,  19,       1600) /* Value */
     , (73370217,  27,         32) /* ArmorType - Metal */
     , (73370217,  28,        110) /* ArmorLevel */
     , (73370217,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370217, 124,          3) /* Version */
     , (73370217, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370217,  22, True ) /* Inscribable */
     , (73370217, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370217,  12,    0.66) /* Shade */
     , (73370217,  13,     1.3) /* ArmorModVsSlash */
     , (73370217,  14,       1) /* ArmorModVsPierce */
     , (73370217,  15,       1) /* ArmorModVsBludgeon */
     , (73370217,  16,     0.4) /* ArmorModVsCold */
     , (73370217,  17,     0.4) /* ArmorModVsFire */
     , (73370217,  18,     0.6) /* ArmorModVsAcid */
     , (73370217,  19,     0.4) /* ArmorModVsElectric */
     , (73370217,  39,    1.33) /* DefaultScale */
     , (73370217, 110,       1) /* BulkMod */
     , (73370217, 111,       1) /* SizeMod */
     , (73370217, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370217,   1, 'Skeletal Rynshay Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370217,   1, 0x020000D1) /* Setup */
     , (73370217,   3, 0x20000014) /* SoundTable */
     , (73370217,   6, 0x0400007E) /* PaletteBase */
     , (73370217,   7, 0x10000A17) /* ClothingBase */
     , (73370217,   8, 0x06001307) /* Icon */
     , (73370217,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370217,  36, 0x0E000012) /* MutateFilter */
     , (73370217,  46, 0x38000032) /* TsysMutationFilter */
     , (73370217,  50, 0x06006412) /* IconOverlay */;

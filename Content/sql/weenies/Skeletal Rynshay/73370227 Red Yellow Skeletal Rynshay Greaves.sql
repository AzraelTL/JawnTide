DELETE FROM `weenie` WHERE `class_Id` = 73370227;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370227, 'ace73370227-redyellowskeletalrynshaygreaves', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370227,   1,          2) /* ItemType - Armor */
     , (73370227,   3,          4) /* PaletteTemplate - Brown */
     , (73370227,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370227,   5,        919) /* EncumbranceVal */
     , (73370227,   8,        460) /* Mass */
     , (73370227,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370227,  16,          1) /* ItemUseable - No */
     , (73370227,  19,       1600) /* Value */
     , (73370227,  27,         32) /* ArmorType - Metal */
     , (73370227,  28,        110) /* ArmorLevel */
     , (73370227,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370227, 124,          3) /* Version */
     , (73370227, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370227,  22, True ) /* Inscribable */
     , (73370227, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370227,  12,    0.66) /* Shade */
     , (73370227,  13,     1.3) /* ArmorModVsSlash */
     , (73370227,  14,       1) /* ArmorModVsPierce */
     , (73370227,  15,       1) /* ArmorModVsBludgeon */
     , (73370227,  16,     0.4) /* ArmorModVsCold */
     , (73370227,  17,     0.4) /* ArmorModVsFire */
     , (73370227,  18,     0.6) /* ArmorModVsAcid */
     , (73370227,  19,     0.4) /* ArmorModVsElectric */
     , (73370227,  39,    1.33) /* DefaultScale */
     , (73370227, 110,       1) /* BulkMod */
     , (73370227, 111,       1) /* SizeMod */
     , (73370227, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370227,   1, 'Skeletal Rynshay Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370227,   1, 0x020000D1) /* Setup */
     , (73370227,   3, 0x20000014) /* SoundTable */
     , (73370227,   6, 0x0400007E) /* PaletteBase */
     , (73370227,   7, 0x10000A27) /* ClothingBase */
     , (73370227,   8, 0x06001307) /* Icon */
     , (73370227,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370227,  36, 0x0E000012) /* MutateFilter */
     , (73370227,  46, 0x38000032) /* TsysMutationFilter */
     , (73370227,  50, 0x06006412) /* IconOverlay */;

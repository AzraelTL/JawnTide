DELETE FROM `weenie` WHERE `class_Id` = 73370247;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370247, 'ace73370247-goldskeletalrynshaygreaves', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370247,   1,          2) /* ItemType - Armor */
     , (73370247,   3,          4) /* PaletteTemplate - Brown */
     , (73370247,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370247,   5,        919) /* EncumbranceVal */
     , (73370247,   8,        460) /* Mass */
     , (73370247,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370247,  16,          1) /* ItemUseable - No */
     , (73370247,  19,       1600) /* Value */
     , (73370247,  27,         32) /* ArmorType - Metal */
     , (73370247,  28,        110) /* ArmorLevel */
     , (73370247,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370247, 124,          3) /* Version */
     , (73370247, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370247,  22, True ) /* Inscribable */
     , (73370247, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370247,  12,    0.66) /* Shade */
     , (73370247,  13,     1.3) /* ArmorModVsSlash */
     , (73370247,  14,       1) /* ArmorModVsPierce */
     , (73370247,  15,       1) /* ArmorModVsBludgeon */
     , (73370247,  16,     0.4) /* ArmorModVsCold */
     , (73370247,  17,     0.4) /* ArmorModVsFire */
     , (73370247,  18,     0.6) /* ArmorModVsAcid */
     , (73370247,  19,     0.4) /* ArmorModVsElectric */
     , (73370247,  39,    1.33) /* DefaultScale */
     , (73370247, 110,       1) /* BulkMod */
     , (73370247, 111,       1) /* SizeMod */
     , (73370247, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370247,   1, 'Skeletal Rynshay Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370247,   1, 0x020000D1) /* Setup */
     , (73370247,   3, 0x20000014) /* SoundTable */
     , (73370247,   6, 0x0400007E) /* PaletteBase */
     , (73370247,   7, 0x10000A47) /* ClothingBase */
     , (73370247,   8, 0x06001307) /* Icon */
     , (73370247,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370247,  36, 0x0E000012) /* MutateFilter */
     , (73370247,  46, 0x38000032) /* TsysMutationFilter */
     , (73370247,  50, 0x06006412) /* IconOverlay */;

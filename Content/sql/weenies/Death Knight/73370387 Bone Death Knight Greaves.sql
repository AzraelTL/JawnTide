DELETE FROM `weenie` WHERE `class_Id` = 73370387;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370387, 'ace73370387-bonedeathknightgreaves', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370387,   1,          2) /* ItemType - Armor */
     , (73370387,   3,         17) /* PaletteTemplate - Yellow */
     , (73370387,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370387,   5,        919) /* EncumbranceVal */
     , (73370387,   8,        460) /* Mass */
     , (73370387,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370387,  16,          1) /* ItemUseable - No */
     , (73370387,  19,       1600) /* Value */
     , (73370387,  27,         32) /* ArmorType - Metal */
     , (73370387,  28,        110) /* ArmorLevel */
     , (73370387,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370387, 124,          3) /* Version */
     , (73370387, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370387,  22, True ) /* Inscribable */
     , (73370387, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370387,  12,       0) /* Shade */
     , (73370387,  13,     1.3) /* ArmorModVsSlash */
     , (73370387,  14,       1) /* ArmorModVsPierce */
     , (73370387,  15,       1) /* ArmorModVsBludgeon */
     , (73370387,  16,     0.4) /* ArmorModVsCold */
     , (73370387,  17,     0.4) /* ArmorModVsFire */
     , (73370387,  18,     0.6) /* ArmorModVsAcid */
     , (73370387,  19,     0.4) /* ArmorModVsElectric */
     , (73370387,  39,    1.33) /* DefaultScale */
     , (73370387, 110,       1) /* BulkMod */
     , (73370387, 111,       1) /* SizeMod */
     , (73370387, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370387,   1, 'Death Knight Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370387,   1, 0x020000D1) /* Setup */
     , (73370387,   3, 0x20000014) /* SoundTable */
     , (73370387,   6, 0x0400007E) /* PaletteBase */
     , (73370387,   7, 0x10000A57) /* ClothingBase */
     , (73370387,   8, 0x06001307) /* Icon */
     , (73370387,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370387,  36, 0x0E000012) /* MutateFilter */
     , (73370387,  46, 0x38000032) /* TsysMutationFilter */
     , (73370387,  50, 0x06006413) /* IconOverlay */;

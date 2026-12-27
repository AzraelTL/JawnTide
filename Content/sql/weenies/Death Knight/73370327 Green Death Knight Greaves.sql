DELETE FROM `weenie` WHERE `class_Id` = 73370327;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370327, 'ace73370327-greendeathknightgreaves', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370327,   1,          2) /* ItemType - Armor */
     , (73370327,   3,          8) /* PaletteTemplate - Green */
     , (73370327,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370327,   5,        919) /* EncumbranceVal */
     , (73370327,   8,        460) /* Mass */
     , (73370327,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370327,  16,          1) /* ItemUseable - No */
     , (73370327,  19,       1600) /* Value */
     , (73370327,  27,         32) /* ArmorType - Metal */
     , (73370327,  28,        110) /* ArmorLevel */
     , (73370327,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370327, 124,          3) /* Version */
     , (73370327, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370327,  22, True ) /* Inscribable */
     , (73370327, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370327,  12,       0) /* Shade */
     , (73370327,  13,     1.3) /* ArmorModVsSlash */
     , (73370327,  14,       1) /* ArmorModVsPierce */
     , (73370327,  15,       1) /* ArmorModVsBludgeon */
     , (73370327,  16,     0.4) /* ArmorModVsCold */
     , (73370327,  17,     0.4) /* ArmorModVsFire */
     , (73370327,  18,     0.6) /* ArmorModVsAcid */
     , (73370327,  19,     0.4) /* ArmorModVsElectric */
     , (73370327,  39,    1.33) /* DefaultScale */
     , (73370327, 110,       1) /* BulkMod */
     , (73370327, 111,       1) /* SizeMod */
     , (73370327, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370327,   1, 'Death Knight Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370327,   1, 0x020000D1) /* Setup */
     , (73370327,   3, 0x20000014) /* SoundTable */
     , (73370327,   6, 0x0400007E) /* PaletteBase */
     , (73370327,   7, 0x10000A57) /* ClothingBase */
     , (73370327,   8, 0x06001307) /* Icon */
     , (73370327,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370327,  36, 0x0E000012) /* MutateFilter */
     , (73370327,  46, 0x38000032) /* TsysMutationFilter */
     , (73370327,  50, 0x06006413) /* IconOverlay */;

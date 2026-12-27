DELETE FROM `weenie` WHERE `class_Id` = 73370307;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370307, 'ace73370307-deathknightgreaves', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370307,   1,          2) /* ItemType - Armor */
     , (73370307,   3,         39) /* PaletteTemplate - Black */
     , (73370307,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370307,   5,        919) /* EncumbranceVal */
     , (73370307,   8,        460) /* Mass */
     , (73370307,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370307,  16,          1) /* ItemUseable - No */
     , (73370307,  19,       1600) /* Value */
     , (73370307,  27,         32) /* ArmorType - Metal */
     , (73370307,  28,        110) /* ArmorLevel */
     , (73370307,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370307, 124,          3) /* Version */
     , (73370307, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370307,  22, True ) /* Inscribable */
     , (73370307, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370307,  12,       0) /* Shade */
     , (73370307,  13,     1.3) /* ArmorModVsSlash */
     , (73370307,  14,       1) /* ArmorModVsPierce */
     , (73370307,  15,       1) /* ArmorModVsBludgeon */
     , (73370307,  16,     0.4) /* ArmorModVsCold */
     , (73370307,  17,     0.4) /* ArmorModVsFire */
     , (73370307,  18,     0.6) /* ArmorModVsAcid */
     , (73370307,  19,     0.4) /* ArmorModVsElectric */
     , (73370307,  39,    1.33) /* DefaultScale */
     , (73370307, 110,       1) /* BulkMod */
     , (73370307, 111,       1) /* SizeMod */
     , (73370307, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370307,   1, 'Death Knight Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370307,   1, 0x020000D1) /* Setup */
     , (73370307,   3, 0x20000014) /* SoundTable */
     , (73370307,   6, 0x0400007E) /* PaletteBase */
     , (73370307,   7, 0x10000A57) /* ClothingBase */
     , (73370307,   8, 0x06001307) /* Icon */
     , (73370307,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370307,  36, 0x0E000012) /* MutateFilter */
     , (73370307,  46, 0x38000032) /* TsysMutationFilter */
     , (73370307,  50, 0x06006413) /* IconOverlay */;

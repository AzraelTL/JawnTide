DELETE FROM `weenie` WHERE `class_Id` = 73370306;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370306, 'ace73370306-deathknighttassets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370306,   1,          2) /* ItemType - Armor */
     , (73370306,   3,         39) /* PaletteTemplate - Black */
     , (73370306,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370306,   5,        919) /* EncumbranceVal */
     , (73370306,   8,        460) /* Mass */
     , (73370306,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370306,  16,          1) /* ItemUseable - No */
     , (73370306,  19,        653) /* Value */
     , (73370306,  27,         32) /* ArmorType - Metal */
     , (73370306,  28,        110) /* ArmorLevel */
     , (73370306,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370306, 124,          3) /* Version */
     , (73370306, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370306,  22, True ) /* Inscribable */
     , (73370306, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370306,  12,       0) /* Shade */
     , (73370306,  13,     1.3) /* ArmorModVsSlash */
     , (73370306,  14,       1) /* ArmorModVsPierce */
     , (73370306,  15,       1) /* ArmorModVsBludgeon */
     , (73370306,  16,     0.4) /* ArmorModVsCold */
     , (73370306,  17,     0.4) /* ArmorModVsFire */
     , (73370306,  18,     0.6) /* ArmorModVsAcid */
     , (73370306,  19,     0.4) /* ArmorModVsElectric */
     , (73370306,  39,    1.33) /* DefaultScale */
     , (73370306, 110,       1) /* BulkMod */
     , (73370306, 111,       1) /* SizeMod */
     , (73370306, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370306,   1, 'Death Knight Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370306,   1, 0x020000E0) /* Setup */
     , (73370306,   3, 0x20000014) /* SoundTable */
     , (73370306,   6, 0x0400007E) /* PaletteBase */
     , (73370306,   7, 0x10000A56) /* ClothingBase */
     , (73370306,   8, 0x0600275B) /* Icon */
     , (73370306,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370306,  36, 0x0E000012) /* MutateFilter */
     , (73370306,  46, 0x38000032) /* TsysMutationFilter */
     , (73370306,  50, 0x06006412) /* IconOverlay */;

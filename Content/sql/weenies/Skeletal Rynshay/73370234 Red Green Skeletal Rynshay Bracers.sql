DELETE FROM `weenie` WHERE `class_Id` = 73370234;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370234, 'ace73370234-redgreenskeletalrynshaybracers', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370234,   1,          2) /* ItemType - Armor */
     , (73370234,   3,          4) /* PaletteTemplate - Brown */
     , (73370234,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370234,   5,        540) /* EncumbranceVal */
     , (73370234,   8,        270) /* Mass */
     , (73370234,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370234,  16,          1) /* ItemUseable - No */
     , (73370234,  19,        653) /* Value */
     , (73370234,  27,         32) /* ArmorType - Metal */
     , (73370234,  28,        110) /* ArmorLevel */
     , (73370234,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370234, 124,          3) /* Version */
     , (73370234, 169,  118097156) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370234,  22, True ) /* Inscribable */
     , (73370234, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370234,  12,    0.66) /* Shade */
     , (73370234,  13,     1.3) /* ArmorModVsSlash */
     , (73370234,  14,       1) /* ArmorModVsPierce */
     , (73370234,  15,       1) /* ArmorModVsBludgeon */
     , (73370234,  16,     0.4) /* ArmorModVsCold */
     , (73370234,  17,     0.4) /* ArmorModVsFire */
     , (73370234,  18,     0.6) /* ArmorModVsAcid */
     , (73370234,  19,     0.4) /* ArmorModVsElectric */
     , (73370234, 110,       1) /* BulkMod */
     , (73370234, 111,       1) /* SizeMod */
     , (73370234, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370234,   1, 'Skeletal Rynshay Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370234,   1, 0x020000D1) /* Setup */
     , (73370234,   3, 0x20000014) /* SoundTable */
     , (73370234,   6, 0x0400007E) /* PaletteBase */
     , (73370234,   7, 0x10000A34) /* ClothingBase */
     , (73370234,   8, 0x06000FC3) /* Icon */
     , (73370234,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370234,  36, 0x0E000012) /* MutateFilter */
     , (73370234,  46, 0x38000032) /* TsysMutationFilter */
     , (73370234,  50, 0x06006412) /* IconOverlay */;

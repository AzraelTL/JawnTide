DELETE FROM `weenie` WHERE `class_Id` = 73370214;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370214, 'ace73370214-yellowgreenskeletalrynshaybracers', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370214,   1,          2) /* ItemType - Armor */
     , (73370214,   3,          4) /* PaletteTemplate - Brown */
     , (73370214,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370214,   5,        540) /* EncumbranceVal */
     , (73370214,   8,        270) /* Mass */
     , (73370214,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370214,  16,          1) /* ItemUseable - No */
     , (73370214,  19,        653) /* Value */
     , (73370214,  27,         32) /* ArmorType - Metal */
     , (73370214,  28,        110) /* ArmorLevel */
     , (73370214,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370214, 124,          3) /* Version */
     , (73370214, 169,  118097156) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370214,  22, True ) /* Inscribable */
     , (73370214, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370214,  12,    0.66) /* Shade */
     , (73370214,  13,     1.3) /* ArmorModVsSlash */
     , (73370214,  14,       1) /* ArmorModVsPierce */
     , (73370214,  15,       1) /* ArmorModVsBludgeon */
     , (73370214,  16,     0.4) /* ArmorModVsCold */
     , (73370214,  17,     0.4) /* ArmorModVsFire */
     , (73370214,  18,     0.6) /* ArmorModVsAcid */
     , (73370214,  19,     0.4) /* ArmorModVsElectric */
     , (73370214, 110,       1) /* BulkMod */
     , (73370214, 111,       1) /* SizeMod */
     , (73370214, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370214,   1, 'Skeletal Rynshay Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370214,   1, 0x020000D1) /* Setup */
     , (73370214,   3, 0x20000014) /* SoundTable */
     , (73370214,   6, 0x0400007E) /* PaletteBase */
     , (73370214,   7, 0x10000A14) /* ClothingBase */
     , (73370214,   8, 0x06000FC3) /* Icon */
     , (73370214,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370214,  36, 0x0E000012) /* MutateFilter */
     , (73370214,  46, 0x38000032) /* TsysMutationFilter */
     , (73370214,  50, 0x06006412) /* IconOverlay */;

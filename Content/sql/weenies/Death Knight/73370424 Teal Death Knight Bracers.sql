DELETE FROM `weenie` WHERE `class_Id` = 73370424;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370424, 'ace73370424-tealdeathknightbracers', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370424,   1,          2) /* ItemType - Armor */
     , (73370424,   3,         27) /* PaletteTemplate - DarkGreenMetal */
     , (73370424,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370424,   5,        540) /* EncumbranceVal */
     , (73370424,   8,        270) /* Mass */
     , (73370424,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370424,  16,          1) /* ItemUseable - No */
     , (73370424,  19,        653) /* Value */
     , (73370424,  27,         32) /* ArmorType - Metal */
     , (73370424,  28,        110) /* ArmorLevel */
     , (73370424,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370424, 124,          3) /* Version */
     , (73370424, 169,  118097156) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370424,  22, True ) /* Inscribable */
     , (73370424, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370424,  12,       0) /* Shade */
     , (73370424,  13,     1.3) /* ArmorModVsSlash */
     , (73370424,  14,       1) /* ArmorModVsPierce */
     , (73370424,  15,       1) /* ArmorModVsBludgeon */
     , (73370424,  16,     0.4) /* ArmorModVsCold */
     , (73370424,  17,     0.4) /* ArmorModVsFire */
     , (73370424,  18,     0.6) /* ArmorModVsAcid */
     , (73370424,  19,     0.4) /* ArmorModVsElectric */
     , (73370424, 110,       1) /* BulkMod */
     , (73370424, 111,       1) /* SizeMod */
     , (73370424, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370424,   1, 'Death Knight Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370424,   1, 0x020000D1) /* Setup */
     , (73370424,   3, 0x20000014) /* SoundTable */
     , (73370424,   6, 0x0400007E) /* PaletteBase */
     , (73370424,   7, 0x10000A54) /* ClothingBase */
     , (73370424,   8, 0x06000FC3) /* Icon */
     , (73370424,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370424,  36, 0x0E000012) /* MutateFilter */
     , (73370424,  46, 0x38000032) /* TsysMutationFilter */
     , (73370424,  50, 0x06006413) /* IconOverlay */;

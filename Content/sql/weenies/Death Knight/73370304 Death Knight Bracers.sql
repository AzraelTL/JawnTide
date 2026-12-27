DELETE FROM `weenie` WHERE `class_Id` = 73370304;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370304, 'ace73370304-deathknightbracers', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370304,   1,          2) /* ItemType - Armor */
     , (73370304,   3,         39) /* PaletteTemplate - Black */
     , (73370304,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370304,   5,        540) /* EncumbranceVal */
     , (73370304,   8,        270) /* Mass */
     , (73370304,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370304,  16,          1) /* ItemUseable - No */
     , (73370304,  19,        653) /* Value */
     , (73370304,  27,         32) /* ArmorType - Metal */
     , (73370304,  28,        110) /* ArmorLevel */
     , (73370304,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370304, 124,          3) /* Version */
     , (73370304, 169,  118097156) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370304,  22, True ) /* Inscribable */
     , (73370304, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370304,  12,       0) /* Shade */
     , (73370304,  13,     1.3) /* ArmorModVsSlash */
     , (73370304,  14,       1) /* ArmorModVsPierce */
     , (73370304,  15,       1) /* ArmorModVsBludgeon */
     , (73370304,  16,     0.4) /* ArmorModVsCold */
     , (73370304,  17,     0.4) /* ArmorModVsFire */
     , (73370304,  18,     0.6) /* ArmorModVsAcid */
     , (73370304,  19,     0.4) /* ArmorModVsElectric */
     , (73370304, 110,       1) /* BulkMod */
     , (73370304, 111,       1) /* SizeMod */
     , (73370304, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370304,   1, 'Death Knight Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370304,   1, 0x020000D1) /* Setup */
     , (73370304,   3, 0x20000014) /* SoundTable */
     , (73370304,   6, 0x0400007E) /* PaletteBase */
     , (73370304,   7, 0x10000A54) /* ClothingBase */
     , (73370304,   8, 0x06000FC3) /* Icon */
     , (73370304,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370304,  36, 0x0E000012) /* MutateFilter */
     , (73370304,  46, 0x38000032) /* TsysMutationFilter */
     , (73370304,  50, 0x06006412) /* IconOverlay */;

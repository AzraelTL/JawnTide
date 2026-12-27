DELETE FROM `weenie` WHERE `class_Id` = 73370324;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370324, 'ace73370324-greendeathknightbracers', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370324,   1,          2) /* ItemType - Armor */
     , (73370324,   3,          8) /* PaletteTemplate - Green */
     , (73370324,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370324,   5,        540) /* EncumbranceVal */
     , (73370324,   8,        270) /* Mass */
     , (73370324,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370324,  16,          1) /* ItemUseable - No */
     , (73370324,  19,        653) /* Value */
     , (73370324,  27,         32) /* ArmorType - Metal */
     , (73370324,  28,        110) /* ArmorLevel */
     , (73370324,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370324, 124,          3) /* Version */
     , (73370324, 169,  118097156) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370324,  22, True ) /* Inscribable */
     , (73370324, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370324,  12,       0) /* Shade */
     , (73370324,  13,     1.3) /* ArmorModVsSlash */
     , (73370324,  14,       1) /* ArmorModVsPierce */
     , (73370324,  15,       1) /* ArmorModVsBludgeon */
     , (73370324,  16,     0.4) /* ArmorModVsCold */
     , (73370324,  17,     0.4) /* ArmorModVsFire */
     , (73370324,  18,     0.6) /* ArmorModVsAcid */
     , (73370324,  19,     0.4) /* ArmorModVsElectric */
     , (73370324, 110,       1) /* BulkMod */
     , (73370324, 111,       1) /* SizeMod */
     , (73370324, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370324,   1, 'Death Knight Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370324,   1, 0x020000D1) /* Setup */
     , (73370324,   3, 0x20000014) /* SoundTable */
     , (73370324,   6, 0x0400007E) /* PaletteBase */
     , (73370324,   7, 0x10000A54) /* ClothingBase */
     , (73370324,   8, 0x06000FC3) /* Icon */
     , (73370324,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370324,  36, 0x0E000012) /* MutateFilter */
     , (73370324,  46, 0x38000032) /* TsysMutationFilter */
     , (73370324,  50, 0x06006413) /* IconOverlay */;

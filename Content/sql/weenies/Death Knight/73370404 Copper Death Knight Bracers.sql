DELETE FROM `weenie` WHERE `class_Id` = 73370404;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370404, 'ace73370404-copperdeathknightbracers', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370404,   1,          2) /* ItemType - Armor */
     , (73370404,   3,         25) /* PaletteTemplate - DarkCopperMetal */
     , (73370404,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370404,   5,        540) /* EncumbranceVal */
     , (73370404,   8,        270) /* Mass */
     , (73370404,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370404,  16,          1) /* ItemUseable - No */
     , (73370404,  19,        653) /* Value */
     , (73370404,  27,         32) /* ArmorType - Metal */
     , (73370404,  28,        110) /* ArmorLevel */
     , (73370404,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370404, 124,          3) /* Version */
     , (73370404, 169,  118097156) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370404,  22, True ) /* Inscribable */
     , (73370404, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370404,  12,       0) /* Shade */
     , (73370404,  13,     1.3) /* ArmorModVsSlash */
     , (73370404,  14,       1) /* ArmorModVsPierce */
     , (73370404,  15,       1) /* ArmorModVsBludgeon */
     , (73370404,  16,     0.4) /* ArmorModVsCold */
     , (73370404,  17,     0.4) /* ArmorModVsFire */
     , (73370404,  18,     0.6) /* ArmorModVsAcid */
     , (73370404,  19,     0.4) /* ArmorModVsElectric */
     , (73370404, 110,       1) /* BulkMod */
     , (73370404, 111,       1) /* SizeMod */
     , (73370404, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370404,   1, 'Death Knight Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370404,   1, 0x020000D1) /* Setup */
     , (73370404,   3, 0x20000014) /* SoundTable */
     , (73370404,   6, 0x0400007E) /* PaletteBase */
     , (73370404,   7, 0x10000A54) /* ClothingBase */
     , (73370404,   8, 0x06000FC3) /* Icon */
     , (73370404,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370404,  36, 0x0E000012) /* MutateFilter */
     , (73370404,  46, 0x38000032) /* TsysMutationFilter */
     , (73370404,  50, 0x06006413) /* IconOverlay */;

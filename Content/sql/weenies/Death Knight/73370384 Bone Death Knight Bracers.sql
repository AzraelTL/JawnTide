DELETE FROM `weenie` WHERE `class_Id` = 73370384;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370384, 'ace73370384-bonedeathknightbracers', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370384,   1,          2) /* ItemType - Armor */
     , (73370384,   3,         17) /* PaletteTemplate - Yellow */
     , (73370384,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370384,   5,        540) /* EncumbranceVal */
     , (73370384,   8,        270) /* Mass */
     , (73370384,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370384,  16,          1) /* ItemUseable - No */
     , (73370384,  19,        653) /* Value */
     , (73370384,  27,         32) /* ArmorType - Metal */
     , (73370384,  28,        110) /* ArmorLevel */
     , (73370384,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370384, 124,          3) /* Version */
     , (73370384, 169,  118097156) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370384,  22, True ) /* Inscribable */
     , (73370384, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370384,  12,       0) /* Shade */
     , (73370384,  13,     1.3) /* ArmorModVsSlash */
     , (73370384,  14,       1) /* ArmorModVsPierce */
     , (73370384,  15,       1) /* ArmorModVsBludgeon */
     , (73370384,  16,     0.4) /* ArmorModVsCold */
     , (73370384,  17,     0.4) /* ArmorModVsFire */
     , (73370384,  18,     0.6) /* ArmorModVsAcid */
     , (73370384,  19,     0.4) /* ArmorModVsElectric */
     , (73370384, 110,       1) /* BulkMod */
     , (73370384, 111,       1) /* SizeMod */
     , (73370384, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370384,   1, 'Death Knight Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370384,   1, 0x020000D1) /* Setup */
     , (73370384,   3, 0x20000014) /* SoundTable */
     , (73370384,   6, 0x0400007E) /* PaletteBase */
     , (73370384,   7, 0x10000A54) /* ClothingBase */
     , (73370384,   8, 0x06000FC3) /* Icon */
     , (73370384,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370384,  36, 0x0E000012) /* MutateFilter */
     , (73370384,  46, 0x38000032) /* TsysMutationFilter */
     , (73370384,  50, 0x06006413) /* IconOverlay */;

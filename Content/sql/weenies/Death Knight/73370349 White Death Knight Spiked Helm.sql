DELETE FROM `weenie` WHERE `class_Id` = 73370349;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370349, 'ace73370349-whitedeathknightspikedhelm', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370349,   1,          2) /* ItemType - Armor */
     , (73370349,   3,          9) /* PaletteTemplate - Grey */
     , (73370349,   4,      16384) /* ClothingPriority - Head */
     , (73370349,   5,        533) /* EncumbranceVal */
     , (73370349,   8,        200) /* Mass */
     , (73370349,   9,          1) /* ValidLocations - HeadWear */
     , (73370349,  16,          1) /* ItemUseable - No */
     , (73370349,  19,       1700) /* Value */
     , (73370349,  27,         32) /* ArmorType - Metal */
     , (73370349,  28,        150) /* ArmorLevel */
     , (73370349,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370349, 124,          3) /* Version */
     , (73370349, 150,        103) /* HookPlacement - Hook */
     , (73370349, 151,          2) /* HookType - Wall */
     , (73370349, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370349,  22, True ) /* Inscribable */
     , (73370349, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370349,  12,       0) /* Shade */
     , (73370349,  13,     1.3) /* ArmorModVsSlash */
     , (73370349,  14,       1) /* ArmorModVsPierce */
     , (73370349,  15,       1) /* ArmorModVsBludgeon */
     , (73370349,  16,     0.4) /* ArmorModVsCold */
     , (73370349,  17,     0.4) /* ArmorModVsFire */
     , (73370349,  18,     0.6) /* ArmorModVsAcid */
     , (73370349,  19,     0.4) /* ArmorModVsElectric */
     , (73370349, 110,       1) /* BulkMod */
     , (73370349, 111,       1) /* SizeMod */
     , (73370349, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370349,   1, 'Death Knight Spiked Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370349,   1, 0x020000DA) /* Setup */
     , (73370349,   3, 0x20000014) /* SoundTable */
     , (73370349,   6, 0x0400007E) /* PaletteBase */
     , (73370349,   7, 0x10000A59) /* ClothingBase */
     , (73370349,   8, 0x06000FCF) /* Icon */
     , (73370349,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370349,  36, 0x0E000012) /* MutateFilter */
     , (73370349,  46, 0x38000032) /* TsysMutationFilter */
     , (73370349,  50, 0x06006413) /* IconOverlay */;

DELETE FROM `weenie` WHERE `class_Id` = 73370430;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370430, 'ace73370430-tealdeathknighthornedhelm', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370430,   1,          2) /* ItemType - Armor */
     , (73370430,   3,         27) /* PaletteTemplate - DarkGreenMetal */
     , (73370430,   4,      16384) /* ClothingPriority - Head */
     , (73370430,   5,        533) /* EncumbranceVal */
     , (73370430,   8,        200) /* Mass */
     , (73370430,   9,          1) /* ValidLocations - HeadWear */
     , (73370430,  16,          1) /* ItemUseable - No */
     , (73370430,  19,       1700) /* Value */
     , (73370430,  27,         32) /* ArmorType - Metal */
     , (73370430,  28,        150) /* ArmorLevel */
     , (73370430,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370430, 124,          3) /* Version */
     , (73370430, 150,        103) /* HookPlacement - Hook */
     , (73370430, 151,          2) /* HookType - Wall */
     , (73370430, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370430,  22, True ) /* Inscribable */
     , (73370430, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370430,  12,       0) /* Shade */
     , (73370430,  13,     1.3) /* ArmorModVsSlash */
     , (73370430,  14,       1) /* ArmorModVsPierce */
     , (73370430,  15,       1) /* ArmorModVsBludgeon */
     , (73370430,  16,     0.4) /* ArmorModVsCold */
     , (73370430,  17,     0.4) /* ArmorModVsFire */
     , (73370430,  18,     0.6) /* ArmorModVsAcid */
     , (73370430,  19,     0.4) /* ArmorModVsElectric */
     , (73370430, 110,       1) /* BulkMod */
     , (73370430, 111,       1) /* SizeMod */
     , (73370430, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370430,   1, 'Death Knight Horned Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370430,   1, 0x020000DA) /* Setup */
     , (73370430,   3, 0x20000014) /* SoundTable */
     , (73370430,   6, 0x0400007E) /* PaletteBase */
     , (73370430,   7, 0x10000A5A) /* ClothingBase */
     , (73370430,   8, 0x06000FCF) /* Icon */
     , (73370430,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370430,  36, 0x0E000012) /* MutateFilter */
     , (73370430,  46, 0x38000032) /* TsysMutationFilter */
     , (73370430,  50, 0x06006413) /* IconOverlay */;

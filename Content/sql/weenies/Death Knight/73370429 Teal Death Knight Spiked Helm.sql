DELETE FROM `weenie` WHERE `class_Id` = 73370429;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370429, 'ace73370429-tealdeathknightspikedhelm', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370429,   1,          2) /* ItemType - Armor */
     , (73370429,   3,         27) /* PaletteTemplate - DarkGreenMetal */
     , (73370429,   4,      16384) /* ClothingPriority - Head */
     , (73370429,   5,        533) /* EncumbranceVal */
     , (73370429,   8,        200) /* Mass */
     , (73370429,   9,          1) /* ValidLocations - HeadWear */
     , (73370429,  16,          1) /* ItemUseable - No */
     , (73370429,  19,       1700) /* Value */
     , (73370429,  27,         32) /* ArmorType - Metal */
     , (73370429,  28,        150) /* ArmorLevel */
     , (73370429,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370429, 124,          3) /* Version */
     , (73370429, 150,        103) /* HookPlacement - Hook */
     , (73370429, 151,          2) /* HookType - Wall */
     , (73370429, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370429,  22, True ) /* Inscribable */
     , (73370429, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370429,  12,       0) /* Shade */
     , (73370429,  13,     1.3) /* ArmorModVsSlash */
     , (73370429,  14,       1) /* ArmorModVsPierce */
     , (73370429,  15,       1) /* ArmorModVsBludgeon */
     , (73370429,  16,     0.4) /* ArmorModVsCold */
     , (73370429,  17,     0.4) /* ArmorModVsFire */
     , (73370429,  18,     0.6) /* ArmorModVsAcid */
     , (73370429,  19,     0.4) /* ArmorModVsElectric */
     , (73370429, 110,       1) /* BulkMod */
     , (73370429, 111,       1) /* SizeMod */
     , (73370429, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370429,   1, 'Death Knight Spiked Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370429,   1, 0x020000DA) /* Setup */
     , (73370429,   3, 0x20000014) /* SoundTable */
     , (73370429,   6, 0x0400007E) /* PaletteBase */
     , (73370429,   7, 0x10000A59) /* ClothingBase */
     , (73370429,   8, 0x06000FCF) /* Icon */
     , (73370429,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370429,  36, 0x0E000012) /* MutateFilter */
     , (73370429,  46, 0x38000032) /* TsysMutationFilter */
     , (73370429,  50, 0x06006413) /* IconOverlay */;

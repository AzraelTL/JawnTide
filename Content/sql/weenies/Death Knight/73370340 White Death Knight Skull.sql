DELETE FROM `weenie` WHERE `class_Id` = 73370340;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370340, 'ace73370340-whitedeathknightskull', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370340,   1,          2) /* ItemType - Armor */
     , (73370340,   3,          9) /* PaletteTemplate - Grey */
     , (73370340,   4,      16384) /* ClothingPriority - Head */
     , (73370340,   5,        533) /* EncumbranceVal */
     , (73370340,   8,        200) /* Mass */
     , (73370340,   9,          1) /* ValidLocations - HeadWear */
     , (73370340,  16,          1) /* ItemUseable - No */
     , (73370340,  19,       1700) /* Value */
     , (73370340,  27,         32) /* ArmorType - Metal */
     , (73370340,  28,        150) /* ArmorLevel */
     , (73370340,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370340, 124,          3) /* Version */
     , (73370340, 150,        103) /* HookPlacement - Hook */
     , (73370340, 151,          2) /* HookType - Wall */
     , (73370340, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370340,  22, True ) /* Inscribable */
     , (73370340, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370340,  12,       0) /* Shade */
     , (73370340,  13,     1.3) /* ArmorModVsSlash */
     , (73370340,  14,       1) /* ArmorModVsPierce */
     , (73370340,  15,       1) /* ArmorModVsBludgeon */
     , (73370340,  16,     0.4) /* ArmorModVsCold */
     , (73370340,  17,     0.4) /* ArmorModVsFire */
     , (73370340,  18,     0.6) /* ArmorModVsAcid */
     , (73370340,  19,     0.4) /* ArmorModVsElectric */
     , (73370340, 110,       1) /* BulkMod */
     , (73370340, 111,       1) /* SizeMod */
     , (73370340, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370340,   1, 'Death Knight Skull') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370340,   1, 0x020000DA) /* Setup */
     , (73370340,   3, 0x20000014) /* SoundTable */
     , (73370340,   6, 0x0400007E) /* PaletteBase */
     , (73370340,   7, 0x10000A50) /* ClothingBase */
     , (73370340,   8, 0x06000FCF) /* Icon */
     , (73370340,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370340,  36, 0x0E000012) /* MutateFilter */
     , (73370340,  46, 0x38000032) /* TsysMutationFilter */
     , (73370340,  50, 0x06006413) /* IconOverlay */;

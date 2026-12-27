DELETE FROM `weenie` WHERE `class_Id` = 73370380;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370380, 'ace73370380-bonedeathknightskull', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370380,   1,          2) /* ItemType - Armor */
     , (73370380,   3,         17) /* PaletteTemplate - Yellow */
     , (73370380,   4,      16384) /* ClothingPriority - Head */
     , (73370380,   5,        533) /* EncumbranceVal */
     , (73370380,   8,        200) /* Mass */
     , (73370380,   9,          1) /* ValidLocations - HeadWear */
     , (73370380,  16,          1) /* ItemUseable - No */
     , (73370380,  19,       1700) /* Value */
     , (73370380,  27,         32) /* ArmorType - Metal */
     , (73370380,  28,        150) /* ArmorLevel */
     , (73370380,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370380, 124,          3) /* Version */
     , (73370380, 150,        103) /* HookPlacement - Hook */
     , (73370380, 151,          2) /* HookType - Wall */
     , (73370380, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370380,  22, True ) /* Inscribable */
     , (73370380, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370380,  12,       0) /* Shade */
     , (73370380,  13,     1.3) /* ArmorModVsSlash */
     , (73370380,  14,       1) /* ArmorModVsPierce */
     , (73370380,  15,       1) /* ArmorModVsBludgeon */
     , (73370380,  16,     0.4) /* ArmorModVsCold */
     , (73370380,  17,     0.4) /* ArmorModVsFire */
     , (73370380,  18,     0.6) /* ArmorModVsAcid */
     , (73370380,  19,     0.4) /* ArmorModVsElectric */
     , (73370380, 110,       1) /* BulkMod */
     , (73370380, 111,       1) /* SizeMod */
     , (73370380, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370380,   1, 'Death Knight Skull') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370380,   1, 0x020000DA) /* Setup */
     , (73370380,   3, 0x20000014) /* SoundTable */
     , (73370380,   6, 0x0400007E) /* PaletteBase */
     , (73370380,   7, 0x10000A50) /* ClothingBase */
     , (73370380,   8, 0x06000FCF) /* Icon */
     , (73370380,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370380,  36, 0x0E000012) /* MutateFilter */
     , (73370380,  46, 0x38000032) /* TsysMutationFilter */
     , (73370380,  50, 0x06006413) /* IconOverlay */;

DELETE FROM `weenie` WHERE `class_Id` = 73370390;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370390, 'ace73370390-bonedeathknighthornedhelm', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370390,   1,          2) /* ItemType - Armor */
     , (73370390,   3,         17) /* PaletteTemplate - Yellow */
     , (73370390,   4,      16384) /* ClothingPriority - Head */
     , (73370390,   5,        533) /* EncumbranceVal */
     , (73370390,   8,        200) /* Mass */
     , (73370390,   9,          1) /* ValidLocations - HeadWear */
     , (73370390,  16,          1) /* ItemUseable - No */
     , (73370390,  19,       1700) /* Value */
     , (73370390,  27,         32) /* ArmorType - Metal */
     , (73370390,  28,        150) /* ArmorLevel */
     , (73370390,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370390, 124,          3) /* Version */
     , (73370390, 150,        103) /* HookPlacement - Hook */
     , (73370390, 151,          2) /* HookType - Wall */
     , (73370390, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370390,  22, True ) /* Inscribable */
     , (73370390, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370390,  12,       0) /* Shade */
     , (73370390,  13,     1.3) /* ArmorModVsSlash */
     , (73370390,  14,       1) /* ArmorModVsPierce */
     , (73370390,  15,       1) /* ArmorModVsBludgeon */
     , (73370390,  16,     0.4) /* ArmorModVsCold */
     , (73370390,  17,     0.4) /* ArmorModVsFire */
     , (73370390,  18,     0.6) /* ArmorModVsAcid */
     , (73370390,  19,     0.4) /* ArmorModVsElectric */
     , (73370390, 110,       1) /* BulkMod */
     , (73370390, 111,       1) /* SizeMod */
     , (73370390, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370390,   1, 'Death Knight Horned Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370390,   1, 0x020000DA) /* Setup */
     , (73370390,   3, 0x20000014) /* SoundTable */
     , (73370390,   6, 0x0400007E) /* PaletteBase */
     , (73370390,   7, 0x10000A5A) /* ClothingBase */
     , (73370390,   8, 0x06000FCF) /* Icon */
     , (73370390,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370390,  36, 0x0E000012) /* MutateFilter */
     , (73370390,  46, 0x38000032) /* TsysMutationFilter */
     , (73370390,  50, 0x06006413) /* IconOverlay */;

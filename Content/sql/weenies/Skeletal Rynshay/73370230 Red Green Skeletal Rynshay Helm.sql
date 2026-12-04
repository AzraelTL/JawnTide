DELETE FROM `weenie` WHERE `class_Id` = 73370230;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370230, 'ace73370230-redgreenskeletalrynshayhelm', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370230,   1,          2) /* ItemType - Armor */
     , (73370230,   3,          4) /* PaletteTemplate - Brown */
     , (73370230,   4,      16384) /* ClothingPriority - Head */
     , (73370230,   5,        533) /* EncumbranceVal */
     , (73370230,   8,        200) /* Mass */
     , (73370230,   9,          1) /* ValidLocations - HeadWear */
     , (73370230,  16,          1) /* ItemUseable - No */
     , (73370230,  19,       1700) /* Value */
     , (73370230,  27,         32) /* ArmorType - Metal */
     , (73370230,  28,        150) /* ArmorLevel */
     , (73370230,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370230, 124,          3) /* Version */
     , (73370230, 150,        103) /* HookPlacement - Hook */
     , (73370230, 151,          2) /* HookType - Wall */
     , (73370230, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370230,  22, True ) /* Inscribable */
     , (73370230, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370230,  12,    0.66) /* Shade */
     , (73370230,  13,     1.3) /* ArmorModVsSlash */
     , (73370230,  14,       1) /* ArmorModVsPierce */
     , (73370230,  15,       1) /* ArmorModVsBludgeon */
     , (73370230,  16,     0.4) /* ArmorModVsCold */
     , (73370230,  17,     0.4) /* ArmorModVsFire */
     , (73370230,  18,     0.6) /* ArmorModVsAcid */
     , (73370230,  19,     0.4) /* ArmorModVsElectric */
     , (73370230, 110,       1) /* BulkMod */
     , (73370230, 111,       1) /* SizeMod */
     , (73370230, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370230,   1, 'Skeletal Rynshay Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370230,   1, 0x020000DA) /* Setup */
     , (73370230,   3, 0x20000014) /* SoundTable */
     , (73370230,   6, 0x0400007E) /* PaletteBase */
     , (73370230,   7, 0x10000A30) /* ClothingBase */
     , (73370230,   8, 0x06000FCF) /* Icon */
     , (73370230,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370230,  36, 0x0E000012) /* MutateFilter */
     , (73370230,  46, 0x38000032) /* TsysMutationFilter */
     , (73370230,  50, 0x06006412) /* IconOverlay */;

DELETE FROM `weenie` WHERE `class_Id` = 73370329;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370329, 'ace73370329-greendeathknightspikedhelm', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370329,   1,          2) /* ItemType - Armor */
     , (73370329,   3,          8) /* PaletteTemplate - Green */
     , (73370329,   4,      16384) /* ClothingPriority - Head */
     , (73370329,   5,        533) /* EncumbranceVal */
     , (73370329,   8,        200) /* Mass */
     , (73370329,   9,          1) /* ValidLocations - HeadWear */
     , (73370329,  16,          1) /* ItemUseable - No */
     , (73370329,  19,       1700) /* Value */
     , (73370329,  27,         32) /* ArmorType - Metal */
     , (73370329,  28,        150) /* ArmorLevel */
     , (73370329,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370329, 124,          3) /* Version */
     , (73370329, 150,        103) /* HookPlacement - Hook */
     , (73370329, 151,          2) /* HookType - Wall */
     , (73370329, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370329,  22, True ) /* Inscribable */
     , (73370329, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370329,  12,       0) /* Shade */
     , (73370329,  13,     1.3) /* ArmorModVsSlash */
     , (73370329,  14,       1) /* ArmorModVsPierce */
     , (73370329,  15,       1) /* ArmorModVsBludgeon */
     , (73370329,  16,     0.4) /* ArmorModVsCold */
     , (73370329,  17,     0.4) /* ArmorModVsFire */
     , (73370329,  18,     0.6) /* ArmorModVsAcid */
     , (73370329,  19,     0.4) /* ArmorModVsElectric */
     , (73370329, 110,       1) /* BulkMod */
     , (73370329, 111,       1) /* SizeMod */
     , (73370329, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370329,   1, 'Death Knight Spiked Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370329,   1, 0x020000DA) /* Setup */
     , (73370329,   3, 0x20000014) /* SoundTable */
     , (73370329,   6, 0x0400007E) /* PaletteBase */
     , (73370329,   7, 0x10000A59) /* ClothingBase */
     , (73370329,   8, 0x06000FCF) /* Icon */
     , (73370329,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370329,  36, 0x0E000012) /* MutateFilter */
     , (73370329,  46, 0x38000032) /* TsysMutationFilter */
     , (73370329,  50, 0x06006413) /* IconOverlay */;

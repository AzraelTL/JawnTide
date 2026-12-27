DELETE FROM `weenie` WHERE `class_Id` = 73370389;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370389, 'ace73370389-bonedeathknightspikedhelm', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370389,   1,          2) /* ItemType - Armor */
     , (73370389,   3,         17) /* PaletteTemplate - Yellow */
     , (73370389,   4,      16384) /* ClothingPriority - Head */
     , (73370389,   5,        533) /* EncumbranceVal */
     , (73370389,   8,        200) /* Mass */
     , (73370389,   9,          1) /* ValidLocations - HeadWear */
     , (73370389,  16,          1) /* ItemUseable - No */
     , (73370389,  19,       1700) /* Value */
     , (73370389,  27,         32) /* ArmorType - Metal */
     , (73370389,  28,        150) /* ArmorLevel */
     , (73370389,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370389, 124,          3) /* Version */
     , (73370389, 150,        103) /* HookPlacement - Hook */
     , (73370389, 151,          2) /* HookType - Wall */
     , (73370389, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370389,  22, True ) /* Inscribable */
     , (73370389, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370389,  12,       0) /* Shade */
     , (73370389,  13,     1.3) /* ArmorModVsSlash */
     , (73370389,  14,       1) /* ArmorModVsPierce */
     , (73370389,  15,       1) /* ArmorModVsBludgeon */
     , (73370389,  16,     0.4) /* ArmorModVsCold */
     , (73370389,  17,     0.4) /* ArmorModVsFire */
     , (73370389,  18,     0.6) /* ArmorModVsAcid */
     , (73370389,  19,     0.4) /* ArmorModVsElectric */
     , (73370389, 110,       1) /* BulkMod */
     , (73370389, 111,       1) /* SizeMod */
     , (73370389, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370389,   1, 'Death Knight Spiked Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370389,   1, 0x020000DA) /* Setup */
     , (73370389,   3, 0x20000014) /* SoundTable */
     , (73370389,   6, 0x0400007E) /* PaletteBase */
     , (73370389,   7, 0x10000A59) /* ClothingBase */
     , (73370389,   8, 0x06000FCF) /* Icon */
     , (73370389,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370389,  36, 0x0E000012) /* MutateFilter */
     , (73370389,  46, 0x38000032) /* TsysMutationFilter */
     , (73370389,  50, 0x06006413) /* IconOverlay */;

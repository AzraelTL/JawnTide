DELETE FROM `weenie` WHERE `class_Id` = 73370223;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370223, 'ace73370223-redyellowskeletalrynshaypauldrons', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370223,   1,          2) /* ItemType - Armor */
     , (73370223,   3,          4) /* PaletteTemplate - Brown */
     , (73370223,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370223,   5,        720) /* EncumbranceVal */
     , (73370223,   8,        360) /* Mass */
     , (73370223,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370223,  16,          1) /* ItemUseable - No */
     , (73370223,  19,        653) /* Value */
     , (73370223,  27,         32) /* ArmorType - Metal */
     , (73370223,  28,        110) /* ArmorLevel */
     , (73370223,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370223, 124,          3) /* Version */
     , (73370223, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370223,  22, True ) /* Inscribable */
     , (73370223, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370223,  12,    0.66) /* Shade */
     , (73370223,  13,     1.3) /* ArmorModVsSlash */
     , (73370223,  14,       1) /* ArmorModVsPierce */
     , (73370223,  15,       1) /* ArmorModVsBludgeon */
     , (73370223,  16,     0.4) /* ArmorModVsCold */
     , (73370223,  17,     0.4) /* ArmorModVsFire */
     , (73370223,  18,     0.6) /* ArmorModVsAcid */
     , (73370223,  19,     0.4) /* ArmorModVsElectric */
     , (73370223,  39,     1.1) /* DefaultScale */
     , (73370223, 110,       1) /* BulkMod */
     , (73370223, 111,       1) /* SizeMod */
     , (73370223, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370223,   1, 'Skeletal Rynshay Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370223,   1, 0x020000D1) /* Setup */
     , (73370223,   3, 0x20000014) /* SoundTable */
     , (73370223,   6, 0x0400007E) /* PaletteBase */
     , (73370223,   7, 0x10000A23) /* ClothingBase */
     , (73370223,   8, 0x0600130C) /* Icon */
     , (73370223,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370223,  36, 0x0E000012) /* MutateFilter */
     , (73370223,  46, 0x38000032) /* TsysMutationFilter */
     , (73370223,  50, 0x06006412) /* IconOverlay */;

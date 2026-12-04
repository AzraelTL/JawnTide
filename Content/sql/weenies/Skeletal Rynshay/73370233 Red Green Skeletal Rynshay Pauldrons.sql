DELETE FROM `weenie` WHERE `class_Id` = 73370233;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370233, 'ace73370233-redgreenskeletalrynshaypauldrons', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370233,   1,          2) /* ItemType - Armor */
     , (73370233,   3,          4) /* PaletteTemplate - Brown */
     , (73370233,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370233,   5,        720) /* EncumbranceVal */
     , (73370233,   8,        360) /* Mass */
     , (73370233,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370233,  16,          1) /* ItemUseable - No */
     , (73370233,  19,        653) /* Value */
     , (73370233,  27,         32) /* ArmorType - Metal */
     , (73370233,  28,        110) /* ArmorLevel */
     , (73370233,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370233, 124,          3) /* Version */
     , (73370233, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370233,  22, True ) /* Inscribable */
     , (73370233, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370233,  12,    0.66) /* Shade */
     , (73370233,  13,     1.3) /* ArmorModVsSlash */
     , (73370233,  14,       1) /* ArmorModVsPierce */
     , (73370233,  15,       1) /* ArmorModVsBludgeon */
     , (73370233,  16,     0.4) /* ArmorModVsCold */
     , (73370233,  17,     0.4) /* ArmorModVsFire */
     , (73370233,  18,     0.6) /* ArmorModVsAcid */
     , (73370233,  19,     0.4) /* ArmorModVsElectric */
     , (73370233,  39,     1.1) /* DefaultScale */
     , (73370233, 110,       1) /* BulkMod */
     , (73370233, 111,       1) /* SizeMod */
     , (73370233, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370233,   1, 'Skeletal Rynshay Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370233,   1, 0x020000D1) /* Setup */
     , (73370233,   3, 0x20000014) /* SoundTable */
     , (73370233,   6, 0x0400007E) /* PaletteBase */
     , (73370233,   7, 0x10000A33) /* ClothingBase */
     , (73370233,   8, 0x0600130C) /* Icon */
     , (73370233,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370233,  36, 0x0E000012) /* MutateFilter */
     , (73370233,  46, 0x38000032) /* TsysMutationFilter */
     , (73370233,  50, 0x06006412) /* IconOverlay */;

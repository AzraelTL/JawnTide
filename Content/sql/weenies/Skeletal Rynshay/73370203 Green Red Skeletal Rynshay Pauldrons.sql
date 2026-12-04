DELETE FROM `weenie` WHERE `class_Id` = 73370203;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370203, 'ace73370203-greenredskeletalrynshaypauldrons', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370203,   1,          2) /* ItemType - Armor */
     , (73370203,   3,          4) /* PaletteTemplate - Brown */
     , (73370203,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370203,   5,        720) /* EncumbranceVal */
     , (73370203,   8,        360) /* Mass */
     , (73370203,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370203,  16,          1) /* ItemUseable - No */
     , (73370203,  19,        653) /* Value */
     , (73370203,  27,         32) /* ArmorType - Metal */
     , (73370203,  28,        110) /* ArmorLevel */
     , (73370203,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370203, 124,          3) /* Version */
     , (73370203, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370203,  22, True ) /* Inscribable */
     , (73370203, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370203,  12,    0.66) /* Shade */
     , (73370203,  13,     1.3) /* ArmorModVsSlash */
     , (73370203,  14,       1) /* ArmorModVsPierce */
     , (73370203,  15,       1) /* ArmorModVsBludgeon */
     , (73370203,  16,     0.4) /* ArmorModVsCold */
     , (73370203,  17,     0.4) /* ArmorModVsFire */
     , (73370203,  18,     0.6) /* ArmorModVsAcid */
     , (73370203,  19,     0.4) /* ArmorModVsElectric */
     , (73370203,  39,     1.1) /* DefaultScale */
     , (73370203, 110,       1) /* BulkMod */
     , (73370203, 111,       1) /* SizeMod */
     , (73370203, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370203,   1, 'Skeletal Rynshay Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370203,   1, 0x020000D1) /* Setup */
     , (73370203,   3, 0x20000014) /* SoundTable */
     , (73370203,   6, 0x0400007E) /* PaletteBase */
     , (73370203,   7, 0x10000A03) /* ClothingBase */
     , (73370203,   8, 0x0600130C) /* Icon */
     , (73370203,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370203,  36, 0x0E000012) /* MutateFilter */
     , (73370203,  46, 0x38000032) /* TsysMutationFilter */
     , (73370203,  50, 0x06006412) /* IconOverlay */;

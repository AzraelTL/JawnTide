DELETE FROM `weenie` WHERE `class_Id` = 73370243;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370243, 'ace73370243-goldskeletalrynshaypauldrons', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370243,   1,          2) /* ItemType - Armor */
     , (73370243,   3,          4) /* PaletteTemplate - Brown */
     , (73370243,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370243,   5,        720) /* EncumbranceVal */
     , (73370243,   8,        360) /* Mass */
     , (73370243,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370243,  16,          1) /* ItemUseable - No */
     , (73370243,  19,        653) /* Value */
     , (73370243,  27,         32) /* ArmorType - Metal */
     , (73370243,  28,        110) /* ArmorLevel */
     , (73370243,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370243, 124,          3) /* Version */
     , (73370243, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370243,  22, True ) /* Inscribable */
     , (73370243, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370243,  12,    0.66) /* Shade */
     , (73370243,  13,     1.3) /* ArmorModVsSlash */
     , (73370243,  14,       1) /* ArmorModVsPierce */
     , (73370243,  15,       1) /* ArmorModVsBludgeon */
     , (73370243,  16,     0.4) /* ArmorModVsCold */
     , (73370243,  17,     0.4) /* ArmorModVsFire */
     , (73370243,  18,     0.6) /* ArmorModVsAcid */
     , (73370243,  19,     0.4) /* ArmorModVsElectric */
     , (73370243,  39,     1.1) /* DefaultScale */
     , (73370243, 110,       1) /* BulkMod */
     , (73370243, 111,       1) /* SizeMod */
     , (73370243, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370243,   1, 'Skeletal Rynshay Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370243,   1, 0x020000D1) /* Setup */
     , (73370243,   3, 0x20000014) /* SoundTable */
     , (73370243,   6, 0x0400007E) /* PaletteBase */
     , (73370243,   7, 0x10000A43) /* ClothingBase */
     , (73370243,   8, 0x0600130C) /* Icon */
     , (73370243,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370243,  36, 0x0E000012) /* MutateFilter */
     , (73370243,  46, 0x38000032) /* TsysMutationFilter */
     , (73370243,  50, 0x06006412) /* IconOverlay */;

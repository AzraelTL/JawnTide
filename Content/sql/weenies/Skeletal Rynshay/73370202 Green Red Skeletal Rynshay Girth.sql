DELETE FROM `weenie` WHERE `class_Id` = 73370202;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370202, 'ace73370202-greenredskeletalrynshaygirth', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370202,   1,          2) /* ItemType - Armor */
     , (73370202,   3,          4) /* PaletteTemplate - Brown */
     , (73370202,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370202,   5,       1099) /* EncumbranceVal */
     , (73370202,   8,        550) /* Mass */
     , (73370202,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370202,  16,          1) /* ItemUseable - No */
     , (73370202,  19,        980) /* Value */
     , (73370202,  27,         32) /* ArmorType - Metal */
     , (73370202,  28,        110) /* ArmorLevel */
     , (73370202,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370202, 124,          3) /* Version */
     , (73370202, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370202,  22, True ) /* Inscribable */
     , (73370202, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370202,  12,    0.66) /* Shade */
     , (73370202,  13,     1.3) /* ArmorModVsSlash */
     , (73370202,  14,       1) /* ArmorModVsPierce */
     , (73370202,  15,       1) /* ArmorModVsBludgeon */
     , (73370202,  16,     0.4) /* ArmorModVsCold */
     , (73370202,  17,     0.4) /* ArmorModVsFire */
     , (73370202,  18,     0.6) /* ArmorModVsAcid */
     , (73370202,  19,     0.4) /* ArmorModVsElectric */
     , (73370202, 110,       1) /* BulkMod */
     , (73370202, 111,     1.5) /* SizeMod */
     , (73370202, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370202,   1, 'Skeletal Rynshay Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370202,   1, 0x020000D7) /* Setup */
     , (73370202,   3, 0x20000014) /* SoundTable */
     , (73370202,   6, 0x0400007E) /* PaletteBase */
     , (73370202,   7, 0x10000A02) /* ClothingBase */
     , (73370202,   8, 0x060012F0) /* Icon */
     , (73370202,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370202,  36, 0x0E000012) /* MutateFilter */
     , (73370202,  46, 0x38000032) /* TsysMutationFilter */
     , (73370202,  50, 0x06006412) /* IconOverlay */;

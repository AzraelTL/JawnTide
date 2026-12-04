DELETE FROM `weenie` WHERE `class_Id` = 73370242;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370242, 'ace73370242-goldskeletalrynshaygirth', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370242,   1,          2) /* ItemType - Armor */
     , (73370242,   3,          4) /* PaletteTemplate - Brown */
     , (73370242,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370242,   5,       1099) /* EncumbranceVal */
     , (73370242,   8,        550) /* Mass */
     , (73370242,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370242,  16,          1) /* ItemUseable - No */
     , (73370242,  19,        980) /* Value */
     , (73370242,  27,         32) /* ArmorType - Metal */
     , (73370242,  28,        110) /* ArmorLevel */
     , (73370242,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370242, 124,          3) /* Version */
     , (73370242, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370242,  22, True ) /* Inscribable */
     , (73370242, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370242,  12,    0.66) /* Shade */
     , (73370242,  13,     1.3) /* ArmorModVsSlash */
     , (73370242,  14,       1) /* ArmorModVsPierce */
     , (73370242,  15,       1) /* ArmorModVsBludgeon */
     , (73370242,  16,     0.4) /* ArmorModVsCold */
     , (73370242,  17,     0.4) /* ArmorModVsFire */
     , (73370242,  18,     0.6) /* ArmorModVsAcid */
     , (73370242,  19,     0.4) /* ArmorModVsElectric */
     , (73370242, 110,       1) /* BulkMod */
     , (73370242, 111,     1.5) /* SizeMod */
     , (73370242, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370242,   1, 'Skeletal Rynshay Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370242,   1, 0x020000D7) /* Setup */
     , (73370242,   3, 0x20000014) /* SoundTable */
     , (73370242,   6, 0x0400007E) /* PaletteBase */
     , (73370242,   7, 0x10000A42) /* ClothingBase */
     , (73370242,   8, 0x060012F0) /* Icon */
     , (73370242,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370242,  36, 0x0E000012) /* MutateFilter */
     , (73370242,  46, 0x38000032) /* TsysMutationFilter */
     , (73370242,  50, 0x06006412) /* IconOverlay */;

DELETE FROM `weenie` WHERE `class_Id` = 73370212;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370212, 'ace73370212-yellowgreenskeletalrynshaygirth', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370212,   1,          2) /* ItemType - Armor */
     , (73370212,   3,          4) /* PaletteTemplate - Brown */
     , (73370212,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370212,   5,       1099) /* EncumbranceVal */
     , (73370212,   8,        550) /* Mass */
     , (73370212,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370212,  16,          1) /* ItemUseable - No */
     , (73370212,  19,        980) /* Value */
     , (73370212,  27,         32) /* ArmorType - Metal */
     , (73370212,  28,        110) /* ArmorLevel */
     , (73370212,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370212, 124,          3) /* Version */
     , (73370212, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370212,  22, True ) /* Inscribable */
     , (73370212, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370212,  12,    0.66) /* Shade */
     , (73370212,  13,     1.3) /* ArmorModVsSlash */
     , (73370212,  14,       1) /* ArmorModVsPierce */
     , (73370212,  15,       1) /* ArmorModVsBludgeon */
     , (73370212,  16,     0.4) /* ArmorModVsCold */
     , (73370212,  17,     0.4) /* ArmorModVsFire */
     , (73370212,  18,     0.6) /* ArmorModVsAcid */
     , (73370212,  19,     0.4) /* ArmorModVsElectric */
     , (73370212, 110,       1) /* BulkMod */
     , (73370212, 111,     1.5) /* SizeMod */
     , (73370212, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370212,   1, 'Skeletal Rynshay Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370212,   1, 0x020000D7) /* Setup */
     , (73370212,   3, 0x20000014) /* SoundTable */
     , (73370212,   6, 0x0400007E) /* PaletteBase */
     , (73370212,   7, 0x10000A12) /* ClothingBase */
     , (73370212,   8, 0x060012F0) /* Icon */
     , (73370212,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370212,  36, 0x0E000012) /* MutateFilter */
     , (73370212,  46, 0x38000032) /* TsysMutationFilter */
     , (73370212,  50, 0x06006412) /* IconOverlay */;

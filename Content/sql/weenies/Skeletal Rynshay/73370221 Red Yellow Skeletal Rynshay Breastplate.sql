DELETE FROM `weenie` WHERE `class_Id` = 73370221;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370221, 'ace73370221-redyellowskeletalrynshaybreastplate', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370221,   1,          2) /* ItemType - Armor */
     , (73370221,   3,          4) /* PaletteTemplate - Brown */
     , (73370221,   4,       1024) /* ClothingPriority - OuterwearChest */
     , (73370221,   5,       2200) /* EncumbranceVal */
     , (73370221,   8,       1100) /* Mass */
     , (73370221,   9,        512) /* ValidLocations - ChestArmor */
     , (73370221,  16,          1) /* ItemUseable - No */
     , (73370221,  19,       1631) /* Value */
     , (73370221,  27,         32) /* ArmorType - Metal */
     , (73370221,  28,        100) /* ArmorLevel */
     , (73370221,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370221, 124,          3) /* Version */
     , (73370221, 169,  118097668) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370221,  22, True ) /* Inscribable */
     , (73370221, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370221,  12,    0.66) /* Shade */
     , (73370221,  13,     1.3) /* ArmorModVsSlash */
     , (73370221,  14,       1) /* ArmorModVsPierce */
     , (73370221,  15,       1) /* ArmorModVsBludgeon */
     , (73370221,  16,     0.4) /* ArmorModVsCold */
     , (73370221,  17,     0.4) /* ArmorModVsFire */
     , (73370221,  18,     0.6) /* ArmorModVsAcid */
     , (73370221,  19,     0.4) /* ArmorModVsElectric */
     , (73370221, 110,       1) /* BulkMod */
     , (73370221, 111,     1.3) /* SizeMod */
     , (73370221, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370221,   1, 'Skeletal Rynshay Breastplate') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370221,   1, 0x020000D2) /* Setup */
     , (73370221,   3, 0x20000014) /* SoundTable */
     , (73370221,   6, 0x0400007E) /* PaletteBase */
     , (73370221,   7, 0x10000A21) /* ClothingBase */
     , (73370221,   8, 0x06000FDA) /* Icon */
     , (73370221,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370221,  36, 0x0E000012) /* MutateFilter */
     , (73370221,  46, 0x38000032) /* TsysMutationFilter */
     , (73370221,  50, 0x06006412) /* IconOverlay */;

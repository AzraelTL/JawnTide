DELETE FROM `weenie` WHERE `class_Id` = 73370231;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370231, 'ace73370231-redgreenskeletalrynshaybreastplate', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370231,   1,          2) /* ItemType - Armor */
     , (73370231,   3,          4) /* PaletteTemplate - Brown */
     , (73370231,   4,       1024) /* ClothingPriority - OuterwearChest */
     , (73370231,   5,       2200) /* EncumbranceVal */
     , (73370231,   8,       1100) /* Mass */
     , (73370231,   9,        512) /* ValidLocations - ChestArmor */
     , (73370231,  16,          1) /* ItemUseable - No */
     , (73370231,  19,       1631) /* Value */
     , (73370231,  27,         32) /* ArmorType - Metal */
     , (73370231,  28,        100) /* ArmorLevel */
     , (73370231,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370231, 124,          3) /* Version */
     , (73370231, 169,  118097668) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370231,  22, True ) /* Inscribable */
     , (73370231, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370231,  12,    0.66) /* Shade */
     , (73370231,  13,     1.3) /* ArmorModVsSlash */
     , (73370231,  14,       1) /* ArmorModVsPierce */
     , (73370231,  15,       1) /* ArmorModVsBludgeon */
     , (73370231,  16,     0.4) /* ArmorModVsCold */
     , (73370231,  17,     0.4) /* ArmorModVsFire */
     , (73370231,  18,     0.6) /* ArmorModVsAcid */
     , (73370231,  19,     0.4) /* ArmorModVsElectric */
     , (73370231, 110,       1) /* BulkMod */
     , (73370231, 111,     1.3) /* SizeMod */
     , (73370231, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370231,   1, 'Skeletal Rynshay Breastplate') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370231,   1, 0x020000D2) /* Setup */
     , (73370231,   3, 0x20000014) /* SoundTable */
     , (73370231,   6, 0x0400007E) /* PaletteBase */
     , (73370231,   7, 0x10000A31) /* ClothingBase */
     , (73370231,   8, 0x06000FDA) /* Icon */
     , (73370231,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370231,  36, 0x0E000012) /* MutateFilter */
     , (73370231,  46, 0x38000032) /* TsysMutationFilter */
     , (73370231,  50, 0x06006412) /* IconOverlay */;

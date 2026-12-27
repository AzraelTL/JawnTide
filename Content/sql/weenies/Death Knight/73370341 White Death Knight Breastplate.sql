DELETE FROM `weenie` WHERE `class_Id` = 73370341;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370341, 'ace73370341-whitedeathknightbreastplate', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370341,   1,          2) /* ItemType - Armor */
     , (73370341,   3,          9) /* PaletteTemplate - Grey */
     , (73370341,   4,       1024) /* ClothingPriority - OuterwearChest */
     , (73370341,   5,       2200) /* EncumbranceVal */
     , (73370341,   8,       1100) /* Mass */
     , (73370341,   9,        512) /* ValidLocations - ChestArmor */
     , (73370341,  16,          1) /* ItemUseable - No */
     , (73370341,  19,       1631) /* Value */
     , (73370341,  27,         32) /* ArmorType - Metal */
     , (73370341,  28,        100) /* ArmorLevel */
     , (73370341,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370341, 124,          3) /* Version */
     , (73370341, 169,  118097668) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370341,  22, True ) /* Inscribable */
     , (73370341, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370341,  12,       0) /* Shade */
     , (73370341,  13,     1.3) /* ArmorModVsSlash */
     , (73370341,  14,       1) /* ArmorModVsPierce */
     , (73370341,  15,       1) /* ArmorModVsBludgeon */
     , (73370341,  16,     0.4) /* ArmorModVsCold */
     , (73370341,  17,     0.4) /* ArmorModVsFire */
     , (73370341,  18,     0.6) /* ArmorModVsAcid */
     , (73370341,  19,     0.4) /* ArmorModVsElectric */
     , (73370341, 110,       1) /* BulkMod */
     , (73370341, 111,     1.3) /* SizeMod */
     , (73370341, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370341,   1, 'Death Knight Breastplate') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370341,   1, 0x020000D2) /* Setup */
     , (73370341,   3, 0x20000014) /* SoundTable */
     , (73370341,   6, 0x0400007E) /* PaletteBase */
     , (73370341,   7, 0x10000A51) /* ClothingBase */
     , (73370341,   8, 0x06000FDA) /* Icon */
     , (73370341,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370341,  36, 0x0E000012) /* MutateFilter */
     , (73370341,  46, 0x38000032) /* TsysMutationFilter */
     , (73370341,  50, 0x06006413) /* IconOverlay */;

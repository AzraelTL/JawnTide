DELETE FROM `weenie` WHERE `class_Id` = 73370386;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370386, 'ace73370386-bonedeathknighttassets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370386,   1,          2) /* ItemType - Armor */
     , (73370386,   3,         17) /* PaletteTemplate - Yellow */
     , (73370386,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370386,   5,        919) /* EncumbranceVal */
     , (73370386,   8,        460) /* Mass */
     , (73370386,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370386,  16,          1) /* ItemUseable - No */
     , (73370386,  19,        653) /* Value */
     , (73370386,  27,         32) /* ArmorType - Metal */
     , (73370386,  28,        110) /* ArmorLevel */
     , (73370386,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370386, 124,          3) /* Version */
     , (73370386, 169,  252313860) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370386,  22, True ) /* Inscribable */
     , (73370386, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370386,  12,       0) /* Shade */
     , (73370386,  13,     1.3) /* ArmorModVsSlash */
     , (73370386,  14,       1) /* ArmorModVsPierce */
     , (73370386,  15,       1) /* ArmorModVsBludgeon */
     , (73370386,  16,     0.4) /* ArmorModVsCold */
     , (73370386,  17,     0.4) /* ArmorModVsFire */
     , (73370386,  18,     0.6) /* ArmorModVsAcid */
     , (73370386,  19,     0.4) /* ArmorModVsElectric */
     , (73370386,  39,    1.33) /* DefaultScale */
     , (73370386, 110,       1) /* BulkMod */
     , (73370386, 111,       1) /* SizeMod */
     , (73370386, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370386,   1, 'Death Knight Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370386,   1, 0x020000E0) /* Setup */
     , (73370386,   3, 0x20000014) /* SoundTable */
     , (73370386,   6, 0x0400007E) /* PaletteBase */
     , (73370386,   7, 0x10000A56) /* ClothingBase */
     , (73370386,   8, 0x0600275B) /* Icon */
     , (73370386,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370386,  36, 0x0E000012) /* MutateFilter */
     , (73370386,  46, 0x38000032) /* TsysMutationFilter */
     , (73370386,  50, 0x06006413) /* IconOverlay */;

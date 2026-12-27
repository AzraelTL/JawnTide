DELETE FROM `weenie` WHERE `class_Id` = 73370388;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370388, 'ace73370388-bonedeathknightsollerets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370388,   1,          2) /* ItemType - Armor */
     , (73370388,   3,         17) /* PaletteTemplate - Yellow */
     , (73370388,   4,      65536) /* ClothingPriority - Feet */
     , (73370388,   5,        540) /* EncumbranceVal */
     , (73370388,   8,        360) /* Mass */
     , (73370388,   9,        256) /* ValidLocations - FootWear */
     , (73370388,  16,          1) /* ItemUseable - No */
     , (73370388,  19,        653) /* Value */
     , (73370388,  27,         32) /* ArmorType - Metal */
     , (73370388,  28,        150) /* ArmorLevel */
     , (73370388,  44,          3) /* Damage */
     , (73370388,  45,          4) /* DamageType - Bludgeon */
     , (73370388,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370388, 124,          3) /* Version */
     , (73370388, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370388,  22, True ) /* Inscribable */
     , (73370388, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370388,  12,       0) /* Shade */
     , (73370388,  13,     1.3) /* ArmorModVsSlash */
     , (73370388,  14,       1) /* ArmorModVsPierce */
     , (73370388,  15,       1) /* ArmorModVsBludgeon */
     , (73370388,  16,     0.4) /* ArmorModVsCold */
     , (73370388,  17,     0.4) /* ArmorModVsFire */
     , (73370388,  18,     0.6) /* ArmorModVsAcid */
     , (73370388,  19,     0.4) /* ArmorModVsElectric */
     , (73370388,  22,    0.75) /* DamageVariance */
     , (73370388, 110,       1) /* BulkMod */
     , (73370388, 111,       1) /* SizeMod */
     , (73370388, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370388,   1, 'Death Knight Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370388,   1, 0x020000DE) /* Setup */
     , (73370388,   3, 0x20000014) /* SoundTable */
     , (73370388,   6, 0x0400007E) /* PaletteBase */
     , (73370388,   7, 0x10000A58) /* ClothingBase */
     , (73370388,   8, 0x06000FAD) /* Icon */
     , (73370388,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370388,  36, 0x0E000012) /* MutateFilter */
     , (73370388,  46, 0x38000032) /* TsysMutationFilter */
     , (73370388,  50, 0x06006413) /* IconOverlay */;

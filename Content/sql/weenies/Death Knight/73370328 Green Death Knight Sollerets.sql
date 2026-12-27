DELETE FROM `weenie` WHERE `class_Id` = 73370328;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370328, 'ace73370328-greendeathknightsollerets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370328,   1,          2) /* ItemType - Armor */
     , (73370328,   3,          8) /* PaletteTemplate - Green */
     , (73370328,   4,      65536) /* ClothingPriority - Feet */
     , (73370328,   5,        540) /* EncumbranceVal */
     , (73370328,   8,        360) /* Mass */
     , (73370328,   9,        256) /* ValidLocations - FootWear */
     , (73370328,  16,          1) /* ItemUseable - No */
     , (73370328,  19,        653) /* Value */
     , (73370328,  27,         32) /* ArmorType - Metal */
     , (73370328,  28,        150) /* ArmorLevel */
     , (73370328,  44,          3) /* Damage */
     , (73370328,  45,          4) /* DamageType - Bludgeon */
     , (73370328,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370328, 124,          3) /* Version */
     , (73370328, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370328,  22, True ) /* Inscribable */
     , (73370328, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370328,  12,       0) /* Shade */
     , (73370328,  13,     1.3) /* ArmorModVsSlash */
     , (73370328,  14,       1) /* ArmorModVsPierce */
     , (73370328,  15,       1) /* ArmorModVsBludgeon */
     , (73370328,  16,     0.4) /* ArmorModVsCold */
     , (73370328,  17,     0.4) /* ArmorModVsFire */
     , (73370328,  18,     0.6) /* ArmorModVsAcid */
     , (73370328,  19,     0.4) /* ArmorModVsElectric */
     , (73370328,  22,    0.75) /* DamageVariance */
     , (73370328, 110,       1) /* BulkMod */
     , (73370328, 111,       1) /* SizeMod */
     , (73370328, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370328,   1, 'Death Knight Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370328,   1, 0x020000DE) /* Setup */
     , (73370328,   3, 0x20000014) /* SoundTable */
     , (73370328,   6, 0x0400007E) /* PaletteBase */
     , (73370328,   7, 0x10000A58) /* ClothingBase */
     , (73370328,   8, 0x06000FAD) /* Icon */
     , (73370328,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370328,  36, 0x0E000012) /* MutateFilter */
     , (73370328,  46, 0x38000032) /* TsysMutationFilter */
     , (73370328,  50, 0x06006413) /* IconOverlay */;

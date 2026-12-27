DELETE FROM `weenie` WHERE `class_Id` = 73370368;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370368, 'ace73370368-reddeathknightsollerets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370368,   1,          2) /* ItemType - Armor */
     , (73370368,   3,         14) /* PaletteTemplate - Red */
     , (73370368,   4,      65536) /* ClothingPriority - Feet */
     , (73370368,   5,        540) /* EncumbranceVal */
     , (73370368,   8,        360) /* Mass */
     , (73370368,   9,        256) /* ValidLocations - FootWear */
     , (73370368,  16,          1) /* ItemUseable - No */
     , (73370368,  19,        653) /* Value */
     , (73370368,  27,         32) /* ArmorType - Metal */
     , (73370368,  28,        150) /* ArmorLevel */
     , (73370368,  44,          3) /* Damage */
     , (73370368,  45,          4) /* DamageType - Bludgeon */
     , (73370368,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370368, 124,          3) /* Version */
     , (73370368, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370368,  22, True ) /* Inscribable */
     , (73370368, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370368,  12,       0) /* Shade */
     , (73370368,  13,     1.3) /* ArmorModVsSlash */
     , (73370368,  14,       1) /* ArmorModVsPierce */
     , (73370368,  15,       1) /* ArmorModVsBludgeon */
     , (73370368,  16,     0.4) /* ArmorModVsCold */
     , (73370368,  17,     0.4) /* ArmorModVsFire */
     , (73370368,  18,     0.6) /* ArmorModVsAcid */
     , (73370368,  19,     0.4) /* ArmorModVsElectric */
     , (73370368,  22,    0.75) /* DamageVariance */
     , (73370368, 110,       1) /* BulkMod */
     , (73370368, 111,       1) /* SizeMod */
     , (73370368, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370368,   1, 'Death Knight Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370368,   1, 0x020000DE) /* Setup */
     , (73370368,   3, 0x20000014) /* SoundTable */
     , (73370368,   6, 0x0400007E) /* PaletteBase */
     , (73370368,   7, 0x10000A58) /* ClothingBase */
     , (73370368,   8, 0x06000FAD) /* Icon */
     , (73370368,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370368,  36, 0x0E000012) /* MutateFilter */
     , (73370368,  46, 0x38000032) /* TsysMutationFilter */
     , (73370368,  50, 0x06006413) /* IconOverlay */;

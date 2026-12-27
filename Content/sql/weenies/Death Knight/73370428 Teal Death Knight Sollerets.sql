DELETE FROM `weenie` WHERE `class_Id` = 73370428;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370428, 'ace73370428-tealdeathknightsollerets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370428,   1,          2) /* ItemType - Armor */
     , (73370428,   3,         27) /* PaletteTemplate - DarkGreenMetal */
     , (73370428,   4,      65536) /* ClothingPriority - Feet */
     , (73370428,   5,        540) /* EncumbranceVal */
     , (73370428,   8,        360) /* Mass */
     , (73370428,   9,        256) /* ValidLocations - FootWear */
     , (73370428,  16,          1) /* ItemUseable - No */
     , (73370428,  19,        653) /* Value */
     , (73370428,  27,         32) /* ArmorType - Metal */
     , (73370428,  28,        150) /* ArmorLevel */
     , (73370428,  44,          3) /* Damage */
     , (73370428,  45,          4) /* DamageType - Bludgeon */
     , (73370428,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370428, 124,          3) /* Version */
     , (73370428, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370428,  22, True ) /* Inscribable */
     , (73370428, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370428,  12,       0) /* Shade */
     , (73370428,  13,     1.3) /* ArmorModVsSlash */
     , (73370428,  14,       1) /* ArmorModVsPierce */
     , (73370428,  15,       1) /* ArmorModVsBludgeon */
     , (73370428,  16,     0.4) /* ArmorModVsCold */
     , (73370428,  17,     0.4) /* ArmorModVsFire */
     , (73370428,  18,     0.6) /* ArmorModVsAcid */
     , (73370428,  19,     0.4) /* ArmorModVsElectric */
     , (73370428,  22,    0.75) /* DamageVariance */
     , (73370428, 110,       1) /* BulkMod */
     , (73370428, 111,       1) /* SizeMod */
     , (73370428, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370428,   1, 'Death Knight Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370428,   1, 0x020000DE) /* Setup */
     , (73370428,   3, 0x20000014) /* SoundTable */
     , (73370428,   6, 0x0400007E) /* PaletteBase */
     , (73370428,   7, 0x10000A58) /* ClothingBase */
     , (73370428,   8, 0x06000FAD) /* Icon */
     , (73370428,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370428,  36, 0x0E000012) /* MutateFilter */
     , (73370428,  46, 0x38000032) /* TsysMutationFilter */
     , (73370428,  50, 0x06006413) /* IconOverlay */;

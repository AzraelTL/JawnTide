DELETE FROM `weenie` WHERE `class_Id` = 73370308;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370308, 'ace73370308-deathknightsollerets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370308,   1,          2) /* ItemType - Armor */
     , (73370308,   3,         39) /* PaletteTemplate - Black */
     , (73370308,   4,      65536) /* ClothingPriority - Feet */
     , (73370308,   5,        540) /* EncumbranceVal */
     , (73370308,   8,        360) /* Mass */
     , (73370308,   9,        256) /* ValidLocations - FootWear */
     , (73370308,  16,          1) /* ItemUseable - No */
     , (73370308,  19,        653) /* Value */
     , (73370308,  27,         32) /* ArmorType - Metal */
     , (73370308,  28,        150) /* ArmorLevel */
     , (73370308,  44,          3) /* Damage */
     , (73370308,  45,          4) /* DamageType - Bludgeon */
     , (73370308,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370308, 124,          3) /* Version */
     , (73370308, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370308,  22, True ) /* Inscribable */
     , (73370308, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370308,  12,       0) /* Shade */
     , (73370308,  13,     1.3) /* ArmorModVsSlash */
     , (73370308,  14,       1) /* ArmorModVsPierce */
     , (73370308,  15,       1) /* ArmorModVsBludgeon */
     , (73370308,  16,     0.4) /* ArmorModVsCold */
     , (73370308,  17,     0.4) /* ArmorModVsFire */
     , (73370308,  18,     0.6) /* ArmorModVsAcid */
     , (73370308,  19,     0.4) /* ArmorModVsElectric */
     , (73370308,  22,    0.75) /* DamageVariance */
     , (73370308, 110,       1) /* BulkMod */
     , (73370308, 111,       1) /* SizeMod */
     , (73370308, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370308,   1, 'Death Knight Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370308,   1, 0x020000DE) /* Setup */
     , (73370308,   3, 0x20000014) /* SoundTable */
     , (73370308,   6, 0x0400007E) /* PaletteBase */
     , (73370308,   7, 0x10000A58) /* ClothingBase */
     , (73370308,   8, 0x06000FAD) /* Icon */
     , (73370308,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370308,  36, 0x0E000012) /* MutateFilter */
     , (73370308,  46, 0x38000032) /* TsysMutationFilter */
     , (73370308,  50, 0x06006412) /* IconOverlay */;

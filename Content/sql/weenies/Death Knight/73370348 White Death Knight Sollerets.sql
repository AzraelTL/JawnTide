DELETE FROM `weenie` WHERE `class_Id` = 73370348;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370348, 'ace73370348-whitedeathknightsollerets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370348,   1,          2) /* ItemType - Armor */
     , (73370348,   3,          9) /* PaletteTemplate - Grey */
     , (73370348,   4,      65536) /* ClothingPriority - Feet */
     , (73370348,   5,        540) /* EncumbranceVal */
     , (73370348,   8,        360) /* Mass */
     , (73370348,   9,        256) /* ValidLocations - FootWear */
     , (73370348,  16,          1) /* ItemUseable - No */
     , (73370348,  19,        653) /* Value */
     , (73370348,  27,         32) /* ArmorType - Metal */
     , (73370348,  28,        150) /* ArmorLevel */
     , (73370348,  44,          3) /* Damage */
     , (73370348,  45,          4) /* DamageType - Bludgeon */
     , (73370348,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370348, 124,          3) /* Version */
     , (73370348, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370348,  22, True ) /* Inscribable */
     , (73370348, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370348,  12,       0) /* Shade */
     , (73370348,  13,     1.3) /* ArmorModVsSlash */
     , (73370348,  14,       1) /* ArmorModVsPierce */
     , (73370348,  15,       1) /* ArmorModVsBludgeon */
     , (73370348,  16,     0.4) /* ArmorModVsCold */
     , (73370348,  17,     0.4) /* ArmorModVsFire */
     , (73370348,  18,     0.6) /* ArmorModVsAcid */
     , (73370348,  19,     0.4) /* ArmorModVsElectric */
     , (73370348,  22,    0.75) /* DamageVariance */
     , (73370348, 110,       1) /* BulkMod */
     , (73370348, 111,       1) /* SizeMod */
     , (73370348, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370348,   1, 'Death Knight Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370348,   1, 0x020000DE) /* Setup */
     , (73370348,   3, 0x20000014) /* SoundTable */
     , (73370348,   6, 0x0400007E) /* PaletteBase */
     , (73370348,   7, 0x10000A58) /* ClothingBase */
     , (73370348,   8, 0x06000FAD) /* Icon */
     , (73370348,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370348,  36, 0x0E000012) /* MutateFilter */
     , (73370348,  46, 0x38000032) /* TsysMutationFilter */
     , (73370348,  50, 0x06006413) /* IconOverlay */;

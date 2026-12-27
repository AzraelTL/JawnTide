DELETE FROM `weenie` WHERE `class_Id` = 73370408;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370408, 'ace73370408-copperdeathknightsollerets', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370408,   1,          2) /* ItemType - Armor */
     , (73370408,   3,         25) /* PaletteTemplate - DarkCopperMetal */
     , (73370408,   4,      65536) /* ClothingPriority - Feet */
     , (73370408,   5,        540) /* EncumbranceVal */
     , (73370408,   8,        360) /* Mass */
     , (73370408,   9,        256) /* ValidLocations - FootWear */
     , (73370408,  16,          1) /* ItemUseable - No */
     , (73370408,  19,        653) /* Value */
     , (73370408,  27,         32) /* ArmorType - Metal */
     , (73370408,  28,        150) /* ArmorLevel */
     , (73370408,  44,          3) /* Damage */
     , (73370408,  45,          4) /* DamageType - Bludgeon */
     , (73370408,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370408, 124,          3) /* Version */
     , (73370408, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370408,  22, True ) /* Inscribable */
     , (73370408, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370408,  12,       0) /* Shade */
     , (73370408,  13,     1.3) /* ArmorModVsSlash */
     , (73370408,  14,       1) /* ArmorModVsPierce */
     , (73370408,  15,       1) /* ArmorModVsBludgeon */
     , (73370408,  16,     0.4) /* ArmorModVsCold */
     , (73370408,  17,     0.4) /* ArmorModVsFire */
     , (73370408,  18,     0.6) /* ArmorModVsAcid */
     , (73370408,  19,     0.4) /* ArmorModVsElectric */
     , (73370408,  22,    0.75) /* DamageVariance */
     , (73370408, 110,       1) /* BulkMod */
     , (73370408, 111,       1) /* SizeMod */
     , (73370408, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370408,   1, 'Death Knight Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370408,   1, 0x020000DE) /* Setup */
     , (73370408,   3, 0x20000014) /* SoundTable */
     , (73370408,   6, 0x0400007E) /* PaletteBase */
     , (73370408,   7, 0x10000A58) /* ClothingBase */
     , (73370408,   8, 0x06000FAD) /* Icon */
     , (73370408,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370408,  36, 0x0E000012) /* MutateFilter */
     , (73370408,  46, 0x38000032) /* TsysMutationFilter */
     , (73370408,  50, 0x06006413) /* IconOverlay */;

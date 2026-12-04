DELETE FROM `weenie` WHERE `class_Id` = 73370238;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370238, 'ace73370238-redgreenskeletalrynshaysollerets', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370238,   1,          2) /* ItemType - Armor */
     , (73370238,   3,          4) /* PaletteTemplate - Brown */
     , (73370238,   4,      65536) /* ClothingPriority - Feet */
     , (73370238,   5,        540) /* EncumbranceVal */
     , (73370238,   8,        360) /* Mass */
     , (73370238,   9,        256) /* ValidLocations - FootWear */
     , (73370238,  16,          1) /* ItemUseable - No */
     , (73370238,  19,        653) /* Value */
     , (73370238,  27,         32) /* ArmorType - Metal */
     , (73370238,  28,        150) /* ArmorLevel */
     , (73370238,  44,          3) /* Damage */
     , (73370238,  45,          4) /* DamageType - Bludgeon */
     , (73370238,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370238, 124,          3) /* Version */
     , (73370238, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370238,  22, True ) /* Inscribable */
     , (73370238, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370238,  12,    0.66) /* Shade */
     , (73370238,  13,     1.3) /* ArmorModVsSlash */
     , (73370238,  14,       1) /* ArmorModVsPierce */
     , (73370238,  15,       1) /* ArmorModVsBludgeon */
     , (73370238,  16,     0.4) /* ArmorModVsCold */
     , (73370238,  17,     0.4) /* ArmorModVsFire */
     , (73370238,  18,     0.6) /* ArmorModVsAcid */
     , (73370238,  19,     0.4) /* ArmorModVsElectric */
     , (73370238,  22,    0.75) /* DamageVariance */
     , (73370238, 110,       1) /* BulkMod */
     , (73370238, 111,       1) /* SizeMod */
     , (73370238, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370238,   1, 'Skeletal Rynshay Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370238,   1, 0x020000DE) /* Setup */
     , (73370238,   3, 0x20000014) /* SoundTable */
     , (73370238,   6, 0x0400007E) /* PaletteBase */
     , (73370238,   7, 0x10000A38) /* ClothingBase */
     , (73370238,   8, 0x06000FAD) /* Icon */
     , (73370238,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370238,  36, 0x0E000012) /* MutateFilter */
     , (73370238,  46, 0x38000032) /* TsysMutationFilter */
     , (73370238,  50, 0x06006412) /* IconOverlay */;

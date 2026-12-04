DELETE FROM `weenie` WHERE `class_Id` = 73370228;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370228, 'ace73370228-redyellowskeletalrynshaysollerets', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370228,   1,          2) /* ItemType - Armor */
     , (73370228,   3,          4) /* PaletteTemplate - Brown */
     , (73370228,   4,      65536) /* ClothingPriority - Feet */
     , (73370228,   5,        540) /* EncumbranceVal */
     , (73370228,   8,        360) /* Mass */
     , (73370228,   9,        256) /* ValidLocations - FootWear */
     , (73370228,  16,          1) /* ItemUseable - No */
     , (73370228,  19,        653) /* Value */
     , (73370228,  27,         32) /* ArmorType - Metal */
     , (73370228,  28,        150) /* ArmorLevel */
     , (73370228,  44,          3) /* Damage */
     , (73370228,  45,          4) /* DamageType - Bludgeon */
     , (73370228,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370228, 124,          3) /* Version */
     , (73370228, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370228,  22, True ) /* Inscribable */
     , (73370228, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370228,  12,    0.66) /* Shade */
     , (73370228,  13,     1.3) /* ArmorModVsSlash */
     , (73370228,  14,       1) /* ArmorModVsPierce */
     , (73370228,  15,       1) /* ArmorModVsBludgeon */
     , (73370228,  16,     0.4) /* ArmorModVsCold */
     , (73370228,  17,     0.4) /* ArmorModVsFire */
     , (73370228,  18,     0.6) /* ArmorModVsAcid */
     , (73370228,  19,     0.4) /* ArmorModVsElectric */
     , (73370228,  22,    0.75) /* DamageVariance */
     , (73370228, 110,       1) /* BulkMod */
     , (73370228, 111,       1) /* SizeMod */
     , (73370228, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370228,   1, 'Skeletal Rynshay Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370228,   1, 0x020000DE) /* Setup */
     , (73370228,   3, 0x20000014) /* SoundTable */
     , (73370228,   6, 0x0400007E) /* PaletteBase */
     , (73370228,   7, 0x10000A28) /* ClothingBase */
     , (73370228,   8, 0x06000FAD) /* Icon */
     , (73370228,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370228,  36, 0x0E000012) /* MutateFilter */
     , (73370228,  46, 0x38000032) /* TsysMutationFilter */
     , (73370228,  50, 0x06006412) /* IconOverlay */;

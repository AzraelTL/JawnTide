DELETE FROM `weenie` WHERE `class_Id` = 73370205;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370205, 'ace73370205-greenredskeletalrynshaygauntlets', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370205,   1,          2) /* ItemType - Armor */
     , (73370205,   3,          4) /* PaletteTemplate - Brown */
     , (73370205,   4,      32768) /* ClothingPriority - Hands */
     , (73370205,   5,        919) /* EncumbranceVal */
     , (73370205,   8,        460) /* Mass */
     , (73370205,   9,         32) /* ValidLocations - HandWear */
     , (73370205,  16,          1) /* ItemUseable - No */
     , (73370205,  19,       1600) /* Value */
     , (73370205,  27,         32) /* ArmorType - Metal */
     , (73370205,  28,        150) /* ArmorLevel */
     , (73370205,  44,          3) /* Damage */
     , (73370205,  45,          4) /* DamageType - Bludgeon */
     , (73370205,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370205, 124,          3) /* Version */
     , (73370205, 169,  151651588) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370205,  22, True ) /* Inscribable */
     , (73370205, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370205,  12,    0.66) /* Shade */
     , (73370205,  13,     1.3) /* ArmorModVsSlash */
     , (73370205,  14,       1) /* ArmorModVsPierce */
     , (73370205,  15,       1) /* ArmorModVsBludgeon */
     , (73370205,  16,     0.4) /* ArmorModVsCold */
     , (73370205,  17,     0.4) /* ArmorModVsFire */
     , (73370205,  18,     0.6) /* ArmorModVsAcid */
     , (73370205,  19,     0.4) /* ArmorModVsElectric */
     , (73370205,  22,    0.75) /* DamageVariance */
     , (73370205, 110,       1) /* BulkMod */
     , (73370205, 111,       1) /* SizeMod */
     , (73370205, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370205,   1, 'Skeletal Rynshay Gauntlets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370205,   1, 0x020000D8) /* Setup */
     , (73370205,   3, 0x20000014) /* SoundTable */
     , (73370205,   6, 0x0400007E) /* PaletteBase */
     , (73370205,   7, 0x10000A05) /* ClothingBase */
     , (73370205,   8, 0x06000FCD) /* Icon */
     , (73370205,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370205,  36, 0x0E000012) /* MutateFilter */
     , (73370205,  46, 0x38000032) /* TsysMutationFilter */
     , (73370205,  50, 0x06006412) /* IconOverlay */;

DELETE FROM `weenie` WHERE `class_Id` = 73370225;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370225, 'ace73370225-redyellowskeletalrynshaygauntlets', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370225,   1,          2) /* ItemType - Armor */
     , (73370225,   3,          4) /* PaletteTemplate - Brown */
     , (73370225,   4,      32768) /* ClothingPriority - Hands */
     , (73370225,   5,        919) /* EncumbranceVal */
     , (73370225,   8,        460) /* Mass */
     , (73370225,   9,         32) /* ValidLocations - HandWear */
     , (73370225,  16,          1) /* ItemUseable - No */
     , (73370225,  19,       1600) /* Value */
     , (73370225,  27,         32) /* ArmorType - Metal */
     , (73370225,  28,        150) /* ArmorLevel */
     , (73370225,  44,          3) /* Damage */
     , (73370225,  45,          4) /* DamageType - Bludgeon */
     , (73370225,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370225, 124,          3) /* Version */
     , (73370225, 169,  151651588) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370225,  22, True ) /* Inscribable */
     , (73370225, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370225,  12,    0.66) /* Shade */
     , (73370225,  13,     1.3) /* ArmorModVsSlash */
     , (73370225,  14,       1) /* ArmorModVsPierce */
     , (73370225,  15,       1) /* ArmorModVsBludgeon */
     , (73370225,  16,     0.4) /* ArmorModVsCold */
     , (73370225,  17,     0.4) /* ArmorModVsFire */
     , (73370225,  18,     0.6) /* ArmorModVsAcid */
     , (73370225,  19,     0.4) /* ArmorModVsElectric */
     , (73370225,  22,    0.75) /* DamageVariance */
     , (73370225, 110,       1) /* BulkMod */
     , (73370225, 111,       1) /* SizeMod */
     , (73370225, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370225,   1, 'Skeletal Rynshay Gauntlets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370225,   1, 0x020000D8) /* Setup */
     , (73370225,   3, 0x20000014) /* SoundTable */
     , (73370225,   6, 0x0400007E) /* PaletteBase */
     , (73370225,   7, 0x10000A25) /* ClothingBase */
     , (73370225,   8, 0x06000FCD) /* Icon */
     , (73370225,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370225,  36, 0x0E000012) /* MutateFilter */
     , (73370225,  46, 0x38000032) /* TsysMutationFilter */
     , (73370225,  50, 0x06006412) /* IconOverlay */;

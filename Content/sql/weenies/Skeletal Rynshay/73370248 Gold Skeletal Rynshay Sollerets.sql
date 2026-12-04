DELETE FROM `weenie` WHERE `class_Id` = 73370248;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370248, 'ace73370248-goldskeletalrynshaysollerets', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370248,   1,          2) /* ItemType - Armor */
     , (73370248,   3,          4) /* PaletteTemplate - Brown */
     , (73370248,   4,      65536) /* ClothingPriority - Feet */
     , (73370248,   5,        540) /* EncumbranceVal */
     , (73370248,   8,        360) /* Mass */
     , (73370248,   9,        256) /* ValidLocations - FootWear */
     , (73370248,  16,          1) /* ItemUseable - No */
     , (73370248,  19,        653) /* Value */
     , (73370248,  27,         32) /* ArmorType - Metal */
     , (73370248,  28,        150) /* ArmorLevel */
     , (73370248,  44,          3) /* Damage */
     , (73370248,  45,          4) /* DamageType - Bludgeon */
     , (73370248,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370248, 124,          3) /* Version */
     , (73370248, 169,  185204996) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370248,  22, True ) /* Inscribable */
     , (73370248, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370248,  12,    0.66) /* Shade */
     , (73370248,  13,     1.3) /* ArmorModVsSlash */
     , (73370248,  14,       1) /* ArmorModVsPierce */
     , (73370248,  15,       1) /* ArmorModVsBludgeon */
     , (73370248,  16,     0.4) /* ArmorModVsCold */
     , (73370248,  17,     0.4) /* ArmorModVsFire */
     , (73370248,  18,     0.6) /* ArmorModVsAcid */
     , (73370248,  19,     0.4) /* ArmorModVsElectric */
     , (73370248,  22,    0.75) /* DamageVariance */
     , (73370248, 110,       1) /* BulkMod */
     , (73370248, 111,       1) /* SizeMod */
     , (73370248, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370248,   1, 'Skeletal Rynshay Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370248,   1, 0x020000DE) /* Setup */
     , (73370248,   3, 0x20000014) /* SoundTable */
     , (73370248,   6, 0x0400007E) /* PaletteBase */
     , (73370248,   7, 0x10000A48) /* ClothingBase */
     , (73370248,   8, 0x06000FAD) /* Icon */
     , (73370248,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370248,  36, 0x0E000012) /* MutateFilter */
     , (73370248,  46, 0x38000032) /* TsysMutationFilter */
     , (73370248,  50, 0x06006412) /* IconOverlay */;

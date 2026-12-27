DELETE FROM `weenie` WHERE `class_Id` = 73370309;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370309, 'ace73370309-deathknightspikedhelm', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370309,   1,          2) /* ItemType - Armor */
     , (73370309,   3,         39) /* PaletteTemplate - Black */
     , (73370309,   4,      16384) /* ClothingPriority - Head */
     , (73370309,   5,        533) /* EncumbranceVal */
     , (73370309,   8,        200) /* Mass */
     , (73370309,   9,          1) /* ValidLocations - HeadWear */
     , (73370309,  16,          1) /* ItemUseable - No */
     , (73370309,  19,       1700) /* Value */
     , (73370309,  27,         32) /* ArmorType - Metal */
     , (73370309,  28,        150) /* ArmorLevel */
     , (73370309,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370309, 124,          3) /* Version */
     , (73370309, 150,        103) /* HookPlacement - Hook */
     , (73370309, 151,          2) /* HookType - Wall */
     , (73370309, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370309,  22, True ) /* Inscribable */
     , (73370309, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370309,  12,       0) /* Shade */
     , (73370309,  13,     1.3) /* ArmorModVsSlash */
     , (73370309,  14,       1) /* ArmorModVsPierce */
     , (73370309,  15,       1) /* ArmorModVsBludgeon */
     , (73370309,  16,     0.4) /* ArmorModVsCold */
     , (73370309,  17,     0.4) /* ArmorModVsFire */
     , (73370309,  18,     0.6) /* ArmorModVsAcid */
     , (73370309,  19,     0.4) /* ArmorModVsElectric */
     , (73370309, 110,       1) /* BulkMod */
     , (73370309, 111,       1) /* SizeMod */
     , (73370309, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370309,   1, 'Death Knight Spiked Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370309,   1, 0x020000DA) /* Setup */
     , (73370309,   3, 0x20000014) /* SoundTable */
     , (73370309,   6, 0x0400007E) /* PaletteBase */
     , (73370309,   7, 0x10000A59) /* ClothingBase */
     , (73370309,   8, 0x06000FCF) /* Icon */
     , (73370309,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370309,  36, 0x0E000012) /* MutateFilter */
     , (73370309,  46, 0x38000032) /* TsysMutationFilter */
     , (73370309,  50, 0x06006412) /* IconOverlay */;

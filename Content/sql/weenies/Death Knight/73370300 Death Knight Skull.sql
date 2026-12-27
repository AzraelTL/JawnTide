DELETE FROM `weenie` WHERE `class_Id` = 73370300;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370300, 'ace73370300-deathknightskull', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370300,   1,          2) /* ItemType - Armor */
     , (73370300,   3,         39) /* PaletteTemplate - Black */
     , (73370300,   4,      16384) /* ClothingPriority - Head */
     , (73370300,   5,        533) /* EncumbranceVal */
     , (73370300,   8,        200) /* Mass */
     , (73370300,   9,          1) /* ValidLocations - HeadWear */
     , (73370300,  16,          1) /* ItemUseable - No */
     , (73370300,  19,       1700) /* Value */
     , (73370300,  27,         32) /* ArmorType - Metal */
     , (73370300,  28,        150) /* ArmorLevel */
     , (73370300,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370300, 124,          3) /* Version */
     , (73370300, 150,        103) /* HookPlacement - Hook */
     , (73370300, 151,          2) /* HookType - Wall */
     , (73370300, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370300,  22, True ) /* Inscribable */
     , (73370300, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370300,  12,       0) /* Shade */
     , (73370300,  13,     1.3) /* ArmorModVsSlash */
     , (73370300,  14,       1) /* ArmorModVsPierce */
     , (73370300,  15,       1) /* ArmorModVsBludgeon */
     , (73370300,  16,     0.4) /* ArmorModVsCold */
     , (73370300,  17,     0.4) /* ArmorModVsFire */
     , (73370300,  18,     0.6) /* ArmorModVsAcid */
     , (73370300,  19,     0.4) /* ArmorModVsElectric */
     , (73370300, 110,       1) /* BulkMod */
     , (73370300, 111,       1) /* SizeMod */
     , (73370300, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370300,   1, 'Death Knight Skull') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370300,   1, 0x020000DA) /* Setup */
     , (73370300,   3, 0x20000014) /* SoundTable */
     , (73370300,   6, 0x0400007E) /* PaletteBase */
     , (73370300,   7, 0x10000A50) /* ClothingBase */
     , (73370300,   8, 0x06000FCF) /* Icon */
     , (73370300,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370300,  36, 0x0E000012) /* MutateFilter */
     , (73370300,  46, 0x38000032) /* TsysMutationFilter */
     , (73370300,  50, 0x06006412) /* IconOverlay */;

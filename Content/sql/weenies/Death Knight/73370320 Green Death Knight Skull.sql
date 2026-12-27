DELETE FROM `weenie` WHERE `class_Id` = 73370320;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370320, 'ace73370320-greendeathknightskull', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370320,   1,          2) /* ItemType - Armor */
     , (73370320,   3,          8) /* PaletteTemplate - Green */
     , (73370320,   4,      16384) /* ClothingPriority - Head */
     , (73370320,   5,        533) /* EncumbranceVal */
     , (73370320,   8,        200) /* Mass */
     , (73370320,   9,          1) /* ValidLocations - HeadWear */
     , (73370320,  16,          1) /* ItemUseable - No */
     , (73370320,  19,       1700) /* Value */
     , (73370320,  27,         32) /* ArmorType - Metal */
     , (73370320,  28,        150) /* ArmorLevel */
     , (73370320,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370320, 124,          3) /* Version */
     , (73370320, 150,        103) /* HookPlacement - Hook */
     , (73370320, 151,          2) /* HookType - Wall */
     , (73370320, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370320,  22, True ) /* Inscribable */
     , (73370320, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370320,  12,       0) /* Shade */
     , (73370320,  13,     1.3) /* ArmorModVsSlash */
     , (73370320,  14,       1) /* ArmorModVsPierce */
     , (73370320,  15,       1) /* ArmorModVsBludgeon */
     , (73370320,  16,     0.4) /* ArmorModVsCold */
     , (73370320,  17,     0.4) /* ArmorModVsFire */
     , (73370320,  18,     0.6) /* ArmorModVsAcid */
     , (73370320,  19,     0.4) /* ArmorModVsElectric */
     , (73370320, 110,       1) /* BulkMod */
     , (73370320, 111,       1) /* SizeMod */
     , (73370320, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370320,   1, 'Death Knight Skull') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370320,   1, 0x020000DA) /* Setup */
     , (73370320,   3, 0x20000014) /* SoundTable */
     , (73370320,   6, 0x0400007E) /* PaletteBase */
     , (73370320,   7, 0x10000A50) /* ClothingBase */
     , (73370320,   8, 0x06000FCF) /* Icon */
     , (73370320,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370320,  36, 0x0E000012) /* MutateFilter */
     , (73370320,  46, 0x38000032) /* TsysMutationFilter */
     , (73370320,  50, 0x06006413) /* IconOverlay */;

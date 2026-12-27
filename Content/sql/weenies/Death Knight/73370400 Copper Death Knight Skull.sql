DELETE FROM `weenie` WHERE `class_Id` = 73370400;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370400, 'ace73370400-copperdeathknightskull', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370400,   1,          2) /* ItemType - Armor */
     , (73370400,   3,         25) /* PaletteTemplate - DarkCopperMetal */
     , (73370400,   4,      16384) /* ClothingPriority - Head */
     , (73370400,   5,        533) /* EncumbranceVal */
     , (73370400,   8,        200) /* Mass */
     , (73370400,   9,          1) /* ValidLocations - HeadWear */
     , (73370400,  16,          1) /* ItemUseable - No */
     , (73370400,  19,       1700) /* Value */
     , (73370400,  27,         32) /* ArmorType - Metal */
     , (73370400,  28,        150) /* ArmorLevel */
     , (73370400,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370400, 124,          3) /* Version */
     , (73370400, 150,        103) /* HookPlacement - Hook */
     , (73370400, 151,          2) /* HookType - Wall */
     , (73370400, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370400,  22, True ) /* Inscribable */
     , (73370400, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370400,  12,       0) /* Shade */
     , (73370400,  13,     1.3) /* ArmorModVsSlash */
     , (73370400,  14,       1) /* ArmorModVsPierce */
     , (73370400,  15,       1) /* ArmorModVsBludgeon */
     , (73370400,  16,     0.4) /* ArmorModVsCold */
     , (73370400,  17,     0.4) /* ArmorModVsFire */
     , (73370400,  18,     0.6) /* ArmorModVsAcid */
     , (73370400,  19,     0.4) /* ArmorModVsElectric */
     , (73370400, 110,       1) /* BulkMod */
     , (73370400, 111,       1) /* SizeMod */
     , (73370400, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370400,   1, 'Death Knight Skull') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370400,   1, 0x020000DA) /* Setup */
     , (73370400,   3, 0x20000014) /* SoundTable */
     , (73370400,   6, 0x0400007E) /* PaletteBase */
     , (73370400,   7, 0x10000A50) /* ClothingBase */
     , (73370400,   8, 0x06000FCF) /* Icon */
     , (73370400,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370400,  36, 0x0E000012) /* MutateFilter */
     , (73370400,  46, 0x38000032) /* TsysMutationFilter */
     , (73370400,  50, 0x06006413) /* IconOverlay */;

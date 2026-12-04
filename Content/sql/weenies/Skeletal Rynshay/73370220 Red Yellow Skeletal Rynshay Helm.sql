DELETE FROM `weenie` WHERE `class_Id` = 73370220;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370220, 'ace73370220-redyellowskeletalrynshayhelm', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370220,   1,          2) /* ItemType - Armor */
     , (73370220,   3,          4) /* PaletteTemplate - Brown */
     , (73370220,   4,      16384) /* ClothingPriority - Head */
     , (73370220,   5,        533) /* EncumbranceVal */
     , (73370220,   8,        200) /* Mass */
     , (73370220,   9,          1) /* ValidLocations - HeadWear */
     , (73370220,  16,          1) /* ItemUseable - No */
     , (73370220,  19,       1700) /* Value */
     , (73370220,  27,         32) /* ArmorType - Metal */
     , (73370220,  28,        150) /* ArmorLevel */
     , (73370220,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370220, 124,          3) /* Version */
     , (73370220, 150,        103) /* HookPlacement - Hook */
     , (73370220, 151,          2) /* HookType - Wall */
     , (73370220, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370220,  22, True ) /* Inscribable */
     , (73370220, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370220,  12,    0.66) /* Shade */
     , (73370220,  13,     1.3) /* ArmorModVsSlash */
     , (73370220,  14,       1) /* ArmorModVsPierce */
     , (73370220,  15,       1) /* ArmorModVsBludgeon */
     , (73370220,  16,     0.4) /* ArmorModVsCold */
     , (73370220,  17,     0.4) /* ArmorModVsFire */
     , (73370220,  18,     0.6) /* ArmorModVsAcid */
     , (73370220,  19,     0.4) /* ArmorModVsElectric */
     , (73370220, 110,       1) /* BulkMod */
     , (73370220, 111,       1) /* SizeMod */
     , (73370220, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370220,   1, 'Skeletal Rynshay Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370220,   1, 0x020000DA) /* Setup */
     , (73370220,   3, 0x20000014) /* SoundTable */
     , (73370220,   6, 0x0400007E) /* PaletteBase */
     , (73370220,   7, 0x10000A20) /* ClothingBase */
     , (73370220,   8, 0x06000FCF) /* Icon */
     , (73370220,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370220,  36, 0x0E000012) /* MutateFilter */
     , (73370220,  46, 0x38000032) /* TsysMutationFilter */
     , (73370220,  50, 0x06006412) /* IconOverlay */;

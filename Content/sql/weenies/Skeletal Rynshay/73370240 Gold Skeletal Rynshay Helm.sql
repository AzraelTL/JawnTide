DELETE FROM `weenie` WHERE `class_Id` = 73370240;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370240, 'ace73370240-goldskeletalrynshayhelm', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370240,   1,          2) /* ItemType - Armor */
     , (73370240,   3,          4) /* PaletteTemplate - Brown */
     , (73370240,   4,      16384) /* ClothingPriority - Head */
     , (73370240,   5,        533) /* EncumbranceVal */
     , (73370240,   8,        200) /* Mass */
     , (73370240,   9,          1) /* ValidLocations - HeadWear */
     , (73370240,  16,          1) /* ItemUseable - No */
     , (73370240,  19,       1700) /* Value */
     , (73370240,  27,         32) /* ArmorType - Metal */
     , (73370240,  28,        150) /* ArmorLevel */
     , (73370240,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370240, 124,          3) /* Version */
     , (73370240, 150,        103) /* HookPlacement - Hook */
     , (73370240, 151,          2) /* HookType - Wall */
     , (73370240, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370240,  22, True ) /* Inscribable */
     , (73370240, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370240,  12,    0.66) /* Shade */
     , (73370240,  13,     1.3) /* ArmorModVsSlash */
     , (73370240,  14,       1) /* ArmorModVsPierce */
     , (73370240,  15,       1) /* ArmorModVsBludgeon */
     , (73370240,  16,     0.4) /* ArmorModVsCold */
     , (73370240,  17,     0.4) /* ArmorModVsFire */
     , (73370240,  18,     0.6) /* ArmorModVsAcid */
     , (73370240,  19,     0.4) /* ArmorModVsElectric */
     , (73370240, 110,       1) /* BulkMod */
     , (73370240, 111,       1) /* SizeMod */
     , (73370240, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370240,   1, 'Skeletal Rynshay Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370240,   1, 0x020000DA) /* Setup */
     , (73370240,   3, 0x20000014) /* SoundTable */
     , (73370240,   6, 0x0400007E) /* PaletteBase */
     , (73370240,   7, 0x10000A40) /* ClothingBase */
     , (73370240,   8, 0x06000FCF) /* Icon */
     , (73370240,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370240,  36, 0x0E000012) /* MutateFilter */
     , (73370240,  46, 0x38000032) /* TsysMutationFilter */
     , (73370240,  50, 0x06006412) /* IconOverlay */;

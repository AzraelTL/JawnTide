DELETE FROM `weenie` WHERE `class_Id` = 73370210;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370210, 'ace73370210-yellowgreenskeletalrynshayhelm', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370210,   1,          2) /* ItemType - Armor */
     , (73370210,   3,          4) /* PaletteTemplate - Brown */
     , (73370210,   4,      16384) /* ClothingPriority - Head */
     , (73370210,   5,        533) /* EncumbranceVal */
     , (73370210,   8,        200) /* Mass */
     , (73370210,   9,          1) /* ValidLocations - HeadWear */
     , (73370210,  16,          1) /* ItemUseable - No */
     , (73370210,  19,       1700) /* Value */
     , (73370210,  27,         32) /* ArmorType - Metal */
     , (73370210,  28,        150) /* ArmorLevel */
     , (73370210,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370210, 124,          3) /* Version */
     , (73370210, 150,        103) /* HookPlacement - Hook */
     , (73370210, 151,          2) /* HookType - Wall */
     , (73370210, 169,  168429060) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370210,  22, True ) /* Inscribable */
     , (73370210, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370210,  12,    0.66) /* Shade */
     , (73370210,  13,     1.3) /* ArmorModVsSlash */
     , (73370210,  14,       1) /* ArmorModVsPierce */
     , (73370210,  15,       1) /* ArmorModVsBludgeon */
     , (73370210,  16,     0.4) /* ArmorModVsCold */
     , (73370210,  17,     0.4) /* ArmorModVsFire */
     , (73370210,  18,     0.6) /* ArmorModVsAcid */
     , (73370210,  19,     0.4) /* ArmorModVsElectric */
     , (73370210, 110,       1) /* BulkMod */
     , (73370210, 111,       1) /* SizeMod */
     , (73370210, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370210,   1, 'Skeletal Rynshay Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370210,   1, 0x020000DA) /* Setup */
     , (73370210,   3, 0x20000014) /* SoundTable */
     , (73370210,   6, 0x0400007E) /* PaletteBase */
     , (73370210,   7, 0x10000A10) /* ClothingBase */
     , (73370210,   8, 0x06000FCF) /* Icon */
     , (73370210,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370210,  36, 0x0E000012) /* MutateFilter */
     , (73370210,  46, 0x38000032) /* TsysMutationFilter */
     , (73370210,  50, 0x06006412) /* IconOverlay */;

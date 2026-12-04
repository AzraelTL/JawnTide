DELETE FROM `weenie` WHERE `class_Id` = 73370233;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370233, 'ace73370233-redgreenskeletalrynshaypauldrons', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370233,   1,          2) /* ItemType - Armor */
     , (73370233,   3,          4) /* PaletteTemplate - Brown */
     , (73370233,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370233,   5,        420) /* EncumbranceVal */
     , (73370233,   8,        140) /* Mass */
     , (73370233,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370233,  16,          1) /* ItemUseable - No */
     , (73370233,  19,         80) /* Value */
     , (73370233,  27,          2) /* ArmorType - Leather */
     , (73370233,  28,         20) /* ArmorLevel */
     , (73370233,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370233, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370233,  22, True ) /* Inscribable */
     , (73370233, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370233,  12, 0.6600000262260437) /* Shade */
     , (73370233,  13,       1) /* ArmorModVsSlash */
     , (73370233,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370233,  15,       1) /* ArmorModVsBludgeon */
     , (73370233,  16,     0.5) /* ArmorModVsCold */
     , (73370233,  17,     0.5) /* ArmorModVsFire */
     , (73370233,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370233,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370233, 110, 1.6699999570846558) /* BulkMod */
     , (73370233, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370233,   1, 'Red Green Skeletal Rynshay Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370233,   1,   33554642) /* Setup */
     , (73370233,   3,  536870932) /* SoundTable */
     , (73370233,   6,   67108990) /* PaletteBase */
     , (73370233,   7,  268438067) /* ClothingBase */
     , (73370233,   8,  100668174) /* Icon */
     , (73370233,  22,  872415275) /* PhysicsEffectTable */
     , (73370233,  36,  234881042) /* MutateFilter */
     , (73370233,  46,  939524146) /* TsysMutationFilter */;

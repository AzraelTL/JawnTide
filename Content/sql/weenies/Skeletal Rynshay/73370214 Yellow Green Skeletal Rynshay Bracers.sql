DELETE FROM `weenie` WHERE `class_Id` = 73370214;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370214, 'ace73370214-yellowgreenskeletalrynshaybracers', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370214,   1,          2) /* ItemType - Armor */
     , (73370214,   3,          4) /* PaletteTemplate - Brown */
     , (73370214,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370214,   5,        420) /* EncumbranceVal */
     , (73370214,   8,        140) /* Mass */
     , (73370214,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370214,  16,          1) /* ItemUseable - No */
     , (73370214,  19,         80) /* Value */
     , (73370214,  27,          2) /* ArmorType - Leather */
     , (73370214,  28,         20) /* ArmorLevel */
     , (73370214,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370214, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370214,  22, True ) /* Inscribable */
     , (73370214, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370214,  12, 0.6600000262260437) /* Shade */
     , (73370214,  13,       1) /* ArmorModVsSlash */
     , (73370214,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370214,  15,       1) /* ArmorModVsBludgeon */
     , (73370214,  16,     0.5) /* ArmorModVsCold */
     , (73370214,  17,     0.5) /* ArmorModVsFire */
     , (73370214,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370214,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370214, 110, 1.6699999570846558) /* BulkMod */
     , (73370214, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370214,   1, 'Yellow Green Skeletal Rynshay Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370214,   1,   33554642) /* Setup */
     , (73370214,   3,  536870932) /* SoundTable */
     , (73370214,   6,   67108990) /* PaletteBase */
     , (73370214,   7,  268438036) /* ClothingBase */
     , (73370214,   8,  100667350) /* Icon */
     , (73370214,  22,  872415275) /* PhysicsEffectTable */
     , (73370214,  36,  234881042) /* MutateFilter */
     , (73370214,  46,  939524146) /* TsysMutationFilter */;

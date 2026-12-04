DELETE FROM `weenie` WHERE `class_Id` = 73370213;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370213, 'ace73370213-yellowgreenskeletalrynshaypauldrons', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370213,   1,          2) /* ItemType - Armor */
     , (73370213,   3,          4) /* PaletteTemplate - Brown */
     , (73370213,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370213,   5,        420) /* EncumbranceVal */
     , (73370213,   8,        140) /* Mass */
     , (73370213,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370213,  16,          1) /* ItemUseable - No */
     , (73370213,  19,         80) /* Value */
     , (73370213,  27,          2) /* ArmorType - Leather */
     , (73370213,  28,         20) /* ArmorLevel */
     , (73370213,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370213, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370213,  22, True ) /* Inscribable */
     , (73370213, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370213,  12, 0.6600000262260437) /* Shade */
     , (73370213,  13,       1) /* ArmorModVsSlash */
     , (73370213,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370213,  15,       1) /* ArmorModVsBludgeon */
     , (73370213,  16,     0.5) /* ArmorModVsCold */
     , (73370213,  17,     0.5) /* ArmorModVsFire */
     , (73370213,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370213,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370213, 110, 1.6699999570846558) /* BulkMod */
     , (73370213, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370213,   1, 'Yellow Green Skeletal Rynshay Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370213,   1,   33554642) /* Setup */
     , (73370213,   3,  536870932) /* SoundTable */
     , (73370213,   6,   67108990) /* PaletteBase */
     , (73370213,   7,  268438035) /* ClothingBase */
     , (73370213,   8,  100668174) /* Icon */
     , (73370213,  22,  872415275) /* PhysicsEffectTable */
     , (73370213,  36,  234881042) /* MutateFilter */
     , (73370213,  46,  939524146) /* TsysMutationFilter */;

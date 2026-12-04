DELETE FROM `weenie` WHERE `class_Id` = 73370210;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370210, 'ace73370210-yellowgreenskeletalrynshayhelm', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370210,   1,          2) /* ItemType - Armor */
     , (73370210,   3,          4) /* PaletteTemplate - Brown */
     , (73370210,   4,      16384) /* ClothingPriority - Head */
     , (73370210,   5,        420) /* EncumbranceVal */
     , (73370210,   8,        140) /* Mass */
     , (73370210,   9,          1) /* ValidLocations - HeadWear */
     , (73370210,  16,          1) /* ItemUseable - No */
     , (73370210,  19,         80) /* Value */
     , (73370210,  27,          2) /* ArmorType - Leather */
     , (73370210,  28,         20) /* ArmorLevel */
     , (73370210,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370210, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370210,  22, True ) /* Inscribable */
     , (73370210, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370210,  12, 0.6600000262260437) /* Shade */
     , (73370210,  13,       1) /* ArmorModVsSlash */
     , (73370210,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370210,  15,       1) /* ArmorModVsBludgeon */
     , (73370210,  16,     0.5) /* ArmorModVsCold */
     , (73370210,  17,     0.5) /* ArmorModVsFire */
     , (73370210,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370210,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370210, 110, 1.6699999570846558) /* BulkMod */
     , (73370210, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370210,   1, 'Yellow Green Skeletal Rynshay Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370210,   1,   33554642) /* Setup */
     , (73370210,   3,  536870932) /* SoundTable */
     , (73370210,   6,   67108990) /* PaletteBase */
     , (73370210,   7,  268438032) /* ClothingBase */
     , (73370210,   8,  100667350) /* Icon */
     , (73370210,  22,  872415275) /* PhysicsEffectTable */
     , (73370210,  36,  234881042) /* MutateFilter */
     , (73370210,  46,  939524146) /* TsysMutationFilter */;

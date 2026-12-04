DELETE FROM `weenie` WHERE `class_Id` = 73370212;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370212, 'ace73370212-yellowgreenskeletalrynshaygirth', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370212,   1,          2) /* ItemType - Armor */
     , (73370212,   3,          4) /* PaletteTemplate - Brown */
     , (73370212,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370212,   5,        420) /* EncumbranceVal */
     , (73370212,   8,        140) /* Mass */
     , (73370212,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370212,  16,          1) /* ItemUseable - No */
     , (73370212,  19,         80) /* Value */
     , (73370212,  27,          2) /* ArmorType - Leather */
     , (73370212,  28,         20) /* ArmorLevel */
     , (73370212,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370212, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370212,  22, True ) /* Inscribable */
     , (73370212, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370212,  12, 0.6600000262260437) /* Shade */
     , (73370212,  13,       1) /* ArmorModVsSlash */
     , (73370212,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370212,  15,       1) /* ArmorModVsBludgeon */
     , (73370212,  16,     0.5) /* ArmorModVsCold */
     , (73370212,  17,     0.5) /* ArmorModVsFire */
     , (73370212,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370212,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370212, 110, 1.6699999570846558) /* BulkMod */
     , (73370212, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370212,   1, 'Yellow Green Skeletal Rynshay Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370212,   1,   33554642) /* Setup */
     , (73370212,   3,  536870932) /* SoundTable */
     , (73370212,   6,   67108990) /* PaletteBase */
     , (73370212,   7,  268438034) /* ClothingBase */
     , (73370212,   8,  100668145) /* Icon */
     , (73370212,  22,  872415275) /* PhysicsEffectTable */
     , (73370212,  36,  234881042) /* MutateFilter */
     , (73370212,  46,  939524146) /* TsysMutationFilter */;

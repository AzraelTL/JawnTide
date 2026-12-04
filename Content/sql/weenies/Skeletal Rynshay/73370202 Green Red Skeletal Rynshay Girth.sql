DELETE FROM `weenie` WHERE `class_Id` = 73370202;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370202, 'ace73370202-greenredskeletalrynshaygirth', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370202,   1,          2) /* ItemType - Armor */
     , (73370202,   3,          4) /* PaletteTemplate - Brown */
     , (73370202,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370202,   5,        420) /* EncumbranceVal */
     , (73370202,   8,        140) /* Mass */
     , (73370202,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370202,  16,          1) /* ItemUseable - No */
     , (73370202,  19,         80) /* Value */
     , (73370202,  27,          2) /* ArmorType - Leather */
     , (73370202,  28,         20) /* ArmorLevel */
     , (73370202,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370202, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370202,  22, True ) /* Inscribable */
     , (73370202, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370202,  12, 0.6600000262260437) /* Shade */
     , (73370202,  13,       1) /* ArmorModVsSlash */
     , (73370202,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370202,  15,       1) /* ArmorModVsBludgeon */
     , (73370202,  16,     0.5) /* ArmorModVsCold */
     , (73370202,  17,     0.5) /* ArmorModVsFire */
     , (73370202,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370202,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370202, 110, 1.6699999570846558) /* BulkMod */
     , (73370202, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370202,   1, 'Green Red Skeletal Rynshay Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370202,   1,   33554642) /* Setup */
     , (73370202,   3,  536870932) /* SoundTable */
     , (73370202,   6,   67108990) /* PaletteBase */
     , (73370202,   7,  268438018) /* ClothingBase */
     , (73370202,   8,  100668145) /* Icon */
     , (73370202,  22,  872415275) /* PhysicsEffectTable */
     , (73370202,  36,  234881042) /* MutateFilter */
     , (73370202,  46,  939524146) /* TsysMutationFilter */;

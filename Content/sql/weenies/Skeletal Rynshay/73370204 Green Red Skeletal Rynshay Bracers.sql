DELETE FROM `weenie` WHERE `class_Id` = 73370204;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370204, 'ace73370204-greenredskeletalrynshaybracers', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370204,   1,          2) /* ItemType - Armor */
     , (73370204,   3,          4) /* PaletteTemplate - Brown */
     , (73370204,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370204,   5,        420) /* EncumbranceVal */
     , (73370204,   8,        140) /* Mass */
     , (73370204,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370204,  16,          1) /* ItemUseable - No */
     , (73370204,  19,         80) /* Value */
     , (73370204,  27,          2) /* ArmorType - Leather */
     , (73370204,  28,         20) /* ArmorLevel */
     , (73370204,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370204, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370204,  22, True ) /* Inscribable */
     , (73370204, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370204,  12, 0.6600000262260437) /* Shade */
     , (73370204,  13,       1) /* ArmorModVsSlash */
     , (73370204,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370204,  15,       1) /* ArmorModVsBludgeon */
     , (73370204,  16,     0.5) /* ArmorModVsCold */
     , (73370204,  17,     0.5) /* ArmorModVsFire */
     , (73370204,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370204,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370204, 110, 1.6699999570846558) /* BulkMod */
     , (73370204, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370204,   1, 'Green Red Skeletal Rynshay Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370204,   1,   33554642) /* Setup */
     , (73370204,   3,  536870932) /* SoundTable */
     , (73370204,   6,   67108990) /* PaletteBase */
     , (73370204,   7,  268438020) /* ClothingBase */
     , (73370204,   8,  100667332) /* Icon */
     , (73370204,  22,  872415275) /* PhysicsEffectTable */
     , (73370204,  36,  234881042) /* MutateFilter */
     , (73370204,  46,  939524146) /* TsysMutationFilter */;

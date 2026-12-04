DELETE FROM `weenie` WHERE `class_Id` = 73370234;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370234, 'ace73370234-redgreenskeletalrynshaybracers', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370234,   1,          2) /* ItemType - Armor */
     , (73370234,   3,          4) /* PaletteTemplate - Brown */
     , (73370234,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370234,   5,        420) /* EncumbranceVal */
     , (73370234,   8,        140) /* Mass */
     , (73370234,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370234,  16,          1) /* ItemUseable - No */
     , (73370234,  19,         80) /* Value */
     , (73370234,  27,          2) /* ArmorType - Leather */
     , (73370234,  28,         20) /* ArmorLevel */
     , (73370234,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370234, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370234,  22, True ) /* Inscribable */
     , (73370234, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370234,  12, 0.6600000262260437) /* Shade */
     , (73370234,  13,       1) /* ArmorModVsSlash */
     , (73370234,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370234,  15,       1) /* ArmorModVsBludgeon */
     , (73370234,  16,     0.5) /* ArmorModVsCold */
     , (73370234,  17,     0.5) /* ArmorModVsFire */
     , (73370234,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370234,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370234, 110, 1.6699999570846558) /* BulkMod */
     , (73370234, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370234,   1, 'Red Green Skeletal Rynshay Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370234,   1,   33554642) /* Setup */
     , (73370234,   3,  536870932) /* SoundTable */
     , (73370234,   6,   67108990) /* PaletteBase */
     , (73370234,   7,  268438068) /* ClothingBase */
     , (73370234,   8,  100667350) /* Icon */
     , (73370234,  22,  872415275) /* PhysicsEffectTable */
     , (73370234,  36,  234881042) /* MutateFilter */
     , (73370234,  46,  939524146) /* TsysMutationFilter */;

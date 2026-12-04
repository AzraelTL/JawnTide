DELETE FROM `weenie` WHERE `class_Id` = 73370216;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370216, 'ace73370216-yellowgreenskeletalrynshaytassets', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370216,   1,          2) /* ItemType - Armor */
     , (73370216,   3,          4) /* PaletteTemplate - Brown */
     , (73370216,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370216,   5,        420) /* EncumbranceVal */
     , (73370216,   8,        140) /* Mass */
     , (73370216,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370216,  16,          1) /* ItemUseable - No */
     , (73370216,  19,         80) /* Value */
     , (73370216,  27,          2) /* ArmorType - Leather */
     , (73370216,  28,         20) /* ArmorLevel */
     , (73370216,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370216, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370216,  22, True ) /* Inscribable */
     , (73370216, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370216,  12, 0.6600000262260437) /* Shade */
     , (73370216,  13,       1) /* ArmorModVsSlash */
     , (73370216,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370216,  15,       1) /* ArmorModVsBludgeon */
     , (73370216,  16,     0.5) /* ArmorModVsCold */
     , (73370216,  17,     0.5) /* ArmorModVsFire */
     , (73370216,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370216,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370216, 110, 1.6699999570846558) /* BulkMod */
     , (73370216, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370216,   1, 'Yellow Green Skeletal Rynshay Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370216,   1,   33554642) /* Setup */
     , (73370216,   3,  536870932) /* SoundTable */
     , (73370216,   6,   67108990) /* PaletteBase */
     , (73370216,   7,  268438038) /* ClothingBase */
     , (73370216,   8,  100667350) /* Icon */
     , (73370216,  22,  872415275) /* PhysicsEffectTable */
     , (73370216,  36,  234881042) /* MutateFilter */
     , (73370216,  46,  939524146) /* TsysMutationFilter */;

DELETE FROM `weenie` WHERE `class_Id` = 73370206;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370206, 'ace73370206-greenredskeletalrynshaytassets', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370206,   1,          2) /* ItemType - Armor */
     , (73370206,   3,          4) /* PaletteTemplate - Brown */
     , (73370206,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370206,   5,        420) /* EncumbranceVal */
     , (73370206,   8,        140) /* Mass */
     , (73370206,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370206,  16,          1) /* ItemUseable - No */
     , (73370206,  19,         80) /* Value */
     , (73370206,  27,          2) /* ArmorType - Leather */
     , (73370206,  28,         20) /* ArmorLevel */
     , (73370206,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370206, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370206,  22, True ) /* Inscribable */
     , (73370206, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370206,  12, 0.6600000262260437) /* Shade */
     , (73370206,  13,       1) /* ArmorModVsSlash */
     , (73370206,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370206,  15,       1) /* ArmorModVsBludgeon */
     , (73370206,  16,     0.5) /* ArmorModVsCold */
     , (73370206,  17,     0.5) /* ArmorModVsFire */
     , (73370206,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370206,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370206, 110, 1.6699999570846558) /* BulkMod */
     , (73370206, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370206,   1, 'Green Red Skeletal Rynshay Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370206,   1,   33554642) /* Setup */
     , (73370206,   3,  536870932) /* SoundTable */
     , (73370206,   6,   67108990) /* PaletteBase */
     , (73370206,   7,  268438022) /* ClothingBase */
     , (73370206,   8,  100667350) /* Icon */
     , (73370206,  22,  872415275) /* PhysicsEffectTable */
     , (73370206,  36,  234881042) /* MutateFilter */
     , (73370206,  46,  939524146) /* TsysMutationFilter */;

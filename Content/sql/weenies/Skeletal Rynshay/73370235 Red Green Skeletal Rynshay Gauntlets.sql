DELETE FROM `weenie` WHERE `class_Id` = 73370235;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370235, 'ace73370235-redgreenskeletalrynshaygauntlets', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370235,   1,          2) /* ItemType - Armor */
     , (73370235,   3,          4) /* PaletteTemplate - Brown */
     , (73370235,   4,      32768) /* ClothingPriority - Hands */
     , (73370235,   5,        420) /* EncumbranceVal */
     , (73370235,   8,        140) /* Mass */
     , (73370235,   9,         32) /* ValidLocations - HandWear */
     , (73370235,  16,          1) /* ItemUseable - No */
     , (73370235,  19,         80) /* Value */
     , (73370235,  27,          2) /* ArmorType - Leather */
     , (73370235,  28,         20) /* ArmorLevel */
     , (73370235,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370235, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370235,  22, True ) /* Inscribable */
     , (73370235, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370235,  12, 0.6600000262260437) /* Shade */
     , (73370235,  13,       1) /* ArmorModVsSlash */
     , (73370235,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370235,  15,       1) /* ArmorModVsBludgeon */
     , (73370235,  16,     0.5) /* ArmorModVsCold */
     , (73370235,  17,     0.5) /* ArmorModVsFire */
     , (73370235,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370235,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370235, 110, 1.6699999570846558) /* BulkMod */
     , (73370235, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370235,   1, 'Red Green Skeletal Rynshay Gauntlets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370235,   1,   33554642) /* Setup */
     , (73370235,   3,  536870932) /* SoundTable */
     , (73370235,   6,   67108990) /* PaletteBase */
     , (73370235,   7,  268438069) /* ClothingBase */
     , (73370235,   8,  100667342) /* Icon */
     , (73370235,  22,  872415275) /* PhysicsEffectTable */
     , (73370235,  36,  234881042) /* MutateFilter */
     , (73370235,  46,  939524146) /* TsysMutationFilter */;

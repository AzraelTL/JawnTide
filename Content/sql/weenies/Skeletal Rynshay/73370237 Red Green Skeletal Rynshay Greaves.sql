DELETE FROM `weenie` WHERE `class_Id` = 73370237;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370237, 'ace73370237-redgreenskeletalrynshaygreaves', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370237,   1,          2) /* ItemType - Armor */
     , (73370237,   3,          4) /* PaletteTemplate - Brown */
     , (73370237,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370237,   5,        420) /* EncumbranceVal */
     , (73370237,   8,        140) /* Mass */
     , (73370237,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370237,  16,          1) /* ItemUseable - No */
     , (73370237,  19,         80) /* Value */
     , (73370237,  27,          2) /* ArmorType - Leather */
     , (73370237,  28,         20) /* ArmorLevel */
     , (73370237,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370237, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370237,  22, True ) /* Inscribable */
     , (73370237, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370237,  12, 0.6600000262260437) /* Shade */
     , (73370237,  13,       1) /* ArmorModVsSlash */
     , (73370237,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370237,  15,       1) /* ArmorModVsBludgeon */
     , (73370237,  16,     0.5) /* ArmorModVsCold */
     , (73370237,  17,     0.5) /* ArmorModVsFire */
     , (73370237,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370237,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370237, 110, 1.6699999570846558) /* BulkMod */
     , (73370237, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370237,   1, 'Red Green Skeletal Rynshay Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370237,   1,   33554642) /* Setup */
     , (73370237,   3,  536870932) /* SoundTable */
     , (73370237,   6,   67108990) /* PaletteBase */
     , (73370237,   7,  268438071) /* ClothingBase */
     , (73370237,   8,  100668123) /* Icon */
     , (73370237,  22,  872415275) /* PhysicsEffectTable */
     , (73370237,  36,  234881042) /* MutateFilter */
     , (73370237,  46,  939524146) /* TsysMutationFilter */;

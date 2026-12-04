DELETE FROM `weenie` WHERE `class_Id` = 73370217;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370217, 'ace73370217-yellowgreenskeletalrynshaygreaves', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370217,   1,          2) /* ItemType - Armor */
     , (73370217,   3,          4) /* PaletteTemplate - Brown */
     , (73370217,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370217,   5,        420) /* EncumbranceVal */
     , (73370217,   8,        140) /* Mass */
     , (73370217,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370217,  16,          1) /* ItemUseable - No */
     , (73370217,  19,         80) /* Value */
     , (73370217,  27,          2) /* ArmorType - Leather */
     , (73370217,  28,         20) /* ArmorLevel */
     , (73370217,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370217, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370217,  22, True ) /* Inscribable */
     , (73370217, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370217,  12, 0.6600000262260437) /* Shade */
     , (73370217,  13,       1) /* ArmorModVsSlash */
     , (73370217,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370217,  15,       1) /* ArmorModVsBludgeon */
     , (73370217,  16,     0.5) /* ArmorModVsCold */
     , (73370217,  17,     0.5) /* ArmorModVsFire */
     , (73370217,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370217,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370217, 110, 1.6699999570846558) /* BulkMod */
     , (73370217, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370217,   1, 'Yellow Green Skeletal Rynshay Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370217,   1,   33554642) /* Setup */
     , (73370217,   3,  536870932) /* SoundTable */
     , (73370217,   6,   67108990) /* PaletteBase */
     , (73370217,   7,  268438039) /* ClothingBase */
     , (73370217,   8,  100668123) /* Icon */
     , (73370217,  22,  872415275) /* PhysicsEffectTable */
     , (73370217,  36,  234881042) /* MutateFilter */
     , (73370217,  46,  939524146) /* TsysMutationFilter */;

DELETE FROM `weenie` WHERE `class_Id` = 73370246;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370246, 'ace73370246-goldskeletalrynshaytassets', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370246,   1,          2) /* ItemType - Armor */
     , (73370246,   3,          4) /* PaletteTemplate - Brown */
     , (73370246,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370246,   5,        420) /* EncumbranceVal */
     , (73370246,   8,        140) /* Mass */
     , (73370246,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370246,  16,          1) /* ItemUseable - No */
     , (73370246,  19,         80) /* Value */
     , (73370246,  27,          2) /* ArmorType - Leather */
     , (73370246,  28,         20) /* ArmorLevel */
     , (73370246,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370246, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370246,  22, True ) /* Inscribable */
     , (73370246, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370246,  12, 0.6600000262260437) /* Shade */
     , (73370246,  13,       1) /* ArmorModVsSlash */
     , (73370246,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370246,  15,       1) /* ArmorModVsBludgeon */
     , (73370246,  16,     0.5) /* ArmorModVsCold */
     , (73370246,  17,     0.5) /* ArmorModVsFire */
     , (73370246,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370246,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370246, 110, 1.6699999570846558) /* BulkMod */
     , (73370246, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370246,   1, 'Gold Skeletal Rynshay Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370246,   1,   33554642) /* Setup */
     , (73370246,   3,  536870932) /* SoundTable */
     , (73370246,   6,   67108990) /* PaletteBase */
     , (73370246,   7,  268438086) /* ClothingBase */
     , (73370246,   8,  100667350) /* Icon */
     , (73370246,  22,  872415275) /* PhysicsEffectTable */
     , (73370246,  36,  234881042) /* MutateFilter */
     , (73370246,  46,  939524146) /* TsysMutationFilter */;

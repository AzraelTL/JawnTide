DELETE FROM `weenie` WHERE `class_Id` = 73370226;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370226, 'ace73370226-redyellowskeletalrynshaytassets', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370226,   1,          2) /* ItemType - Armor */
     , (73370226,   3,          4) /* PaletteTemplate - Brown */
     , (73370226,   4,        256) /* ClothingPriority - OuterwearUpperLegs */
     , (73370226,   5,        420) /* EncumbranceVal */
     , (73370226,   8,        140) /* Mass */
     , (73370226,   9,       8192) /* ValidLocations - UpperLegArmor */
     , (73370226,  16,          1) /* ItemUseable - No */
     , (73370226,  19,         80) /* Value */
     , (73370226,  27,          2) /* ArmorType - Leather */
     , (73370226,  28,         20) /* ArmorLevel */
     , (73370226,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370226, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370226,  22, True ) /* Inscribable */
     , (73370226, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370226,  12, 0.6600000262260437) /* Shade */
     , (73370226,  13,       1) /* ArmorModVsSlash */
     , (73370226,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370226,  15,       1) /* ArmorModVsBludgeon */
     , (73370226,  16,     0.5) /* ArmorModVsCold */
     , (73370226,  17,     0.5) /* ArmorModVsFire */
     , (73370226,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370226,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370226, 110, 1.6699999570846558) /* BulkMod */
     , (73370226, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370226,   1, 'Red Yellow Skeletal Rynshay Tassets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370226,   1,   33554642) /* Setup */
     , (73370226,   3,  536870932) /* SoundTable */
     , (73370226,   6,   67108990) /* PaletteBase */
     , (73370226,   7,  268438054) /* ClothingBase */
     , (73370226,   8,  100667350) /* Icon */
     , (73370226,  22,  872415275) /* PhysicsEffectTable */
     , (73370226,  36,  234881042) /* MutateFilter */
     , (73370226,  46,  939524146) /* TsysMutationFilter */;

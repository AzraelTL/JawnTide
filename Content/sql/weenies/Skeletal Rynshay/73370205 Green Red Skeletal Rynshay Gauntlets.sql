DELETE FROM `weenie` WHERE `class_Id` = 73370205;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370205, 'ace73370205-greenredskeletalrynshaygauntlets', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370205,   1,          2) /* ItemType - Armor */
     , (73370205,   3,          4) /* PaletteTemplate - Brown */
     , (73370205,   4,      32768) /* ClothingPriority - Hands */
     , (73370205,   5,        420) /* EncumbranceVal */
     , (73370205,   8,        140) /* Mass */
     , (73370205,   9,         32) /* ValidLocations - HandWear */
     , (73370205,  16,          1) /* ItemUseable - No */
     , (73370205,  19,         80) /* Value */
     , (73370205,  27,          2) /* ArmorType - Leather */
     , (73370205,  28,         20) /* ArmorLevel */
     , (73370205,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370205, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370205,  22, True ) /* Inscribable */
     , (73370205, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370205,  12, 0.6600000262260437) /* Shade */
     , (73370205,  13,       1) /* ArmorModVsSlash */
     , (73370205,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370205,  15,       1) /* ArmorModVsBludgeon */
     , (73370205,  16,     0.5) /* ArmorModVsCold */
     , (73370205,  17,     0.5) /* ArmorModVsFire */
     , (73370205,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370205,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370205, 110, 1.6699999570846558) /* BulkMod */
     , (73370205, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370205,   1, 'Green Red Skeletal Rynshay Gauntlets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370205,   1,   33554642) /* Setup */
     , (73370205,   3,  536870932) /* SoundTable */
     , (73370205,   6,   67108990) /* PaletteBase */
     , (73370205,   7,  268438021) /* ClothingBase */
     , (73370205,   8,  100667342) /* Icon */
     , (73370205,  22,  872415275) /* PhysicsEffectTable */
     , (73370205,  36,  234881042) /* MutateFilter */
     , (73370205,  46,  939524146) /* TsysMutationFilter */;

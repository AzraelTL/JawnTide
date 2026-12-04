DELETE FROM `weenie` WHERE `class_Id` = 73370203;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370203, 'ace73370203-greenredskeletalrynshaypauldrons', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370203,   1,          2) /* ItemType - Armor */
     , (73370203,   3,          4) /* PaletteTemplate - Brown */
     , (73370203,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370203,   5,        420) /* EncumbranceVal */
     , (73370203,   8,        140) /* Mass */
     , (73370203,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370203,  16,          1) /* ItemUseable - No */
     , (73370203,  19,         80) /* Value */
     , (73370203,  27,          2) /* ArmorType - Leather */
     , (73370203,  28,         20) /* ArmorLevel */
     , (73370203,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370203, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370203,  22, True ) /* Inscribable */
     , (73370203, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370203,  12, 0.6600000262260437) /* Shade */
     , (73370203,  13,       1) /* ArmorModVsSlash */
     , (73370203,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370203,  15,       1) /* ArmorModVsBludgeon */
     , (73370203,  16,     0.5) /* ArmorModVsCold */
     , (73370203,  17,     0.5) /* ArmorModVsFire */
     , (73370203,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370203,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370203, 110, 1.6699999570846558) /* BulkMod */
     , (73370203, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370203,   1, 'Green Red Skeletal Rynshay Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370203,   1,   33554642) /* Setup */
     , (73370203,   3,  536870932) /* SoundTable */
     , (73370203,   6,   67108990) /* PaletteBase */
     , (73370203,   7,  268438019) /* ClothingBase */
     , (73370203,   8,  100668174) /* Icon */
     , (73370203,  22,  872415275) /* PhysicsEffectTable */
     , (73370203,  36,  234881042) /* MutateFilter */
     , (73370203,  46,  939524146) /* TsysMutationFilter */;

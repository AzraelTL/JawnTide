DELETE FROM `weenie` WHERE `class_Id` = 73370223;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370223, 'ace73370223-redyellowskeletalrynshaypauldrons', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370223,   1,          2) /* ItemType - Armor */
     , (73370223,   3,          4) /* PaletteTemplate - Brown */
     , (73370223,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370223,   5,        420) /* EncumbranceVal */
     , (73370223,   8,        140) /* Mass */
     , (73370223,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370223,  16,          1) /* ItemUseable - No */
     , (73370223,  19,         80) /* Value */
     , (73370223,  27,          2) /* ArmorType - Leather */
     , (73370223,  28,         20) /* ArmorLevel */
     , (73370223,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370223, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370223,  22, True ) /* Inscribable */
     , (73370223, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370223,  12, 0.6600000262260437) /* Shade */
     , (73370223,  13,       1) /* ArmorModVsSlash */
     , (73370223,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370223,  15,       1) /* ArmorModVsBludgeon */
     , (73370223,  16,     0.5) /* ArmorModVsCold */
     , (73370223,  17,     0.5) /* ArmorModVsFire */
     , (73370223,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370223,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370223, 110, 1.6699999570846558) /* BulkMod */
     , (73370223, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370223,   1, 'Red Yellow Skeletal Rynshay Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370223,   1,   33554642) /* Setup */
     , (73370223,   3,  536870932) /* SoundTable */
     , (73370223,   6,   67108990) /* PaletteBase */
     , (73370223,   7,  268438051) /* ClothingBase */
     , (73370223,   8,  100667350) /* Icon */
     , (73370223,  22,  872415275) /* PhysicsEffectTable */
     , (73370223,  36,  234881042) /* MutateFilter */
     , (73370223,  46,  939524146) /* TsysMutationFilter */;

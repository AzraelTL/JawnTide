DELETE FROM `weenie` WHERE `class_Id` = 73370243;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370243, 'ace73370243-goldskeletalrynshaypauldrons', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370243,   1,          2) /* ItemType - Armor */
     , (73370243,   3,          4) /* PaletteTemplate - Brown */
     , (73370243,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370243,   5,        420) /* EncumbranceVal */
     , (73370243,   8,        140) /* Mass */
     , (73370243,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370243,  16,          1) /* ItemUseable - No */
     , (73370243,  19,         80) /* Value */
     , (73370243,  27,          2) /* ArmorType - Leather */
     , (73370243,  28,         20) /* ArmorLevel */
     , (73370243,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370243, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370243,  22, True ) /* Inscribable */
     , (73370243, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370243,  12, 0.6600000262260437) /* Shade */
     , (73370243,  13,       1) /* ArmorModVsSlash */
     , (73370243,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370243,  15,       1) /* ArmorModVsBludgeon */
     , (73370243,  16,     0.5) /* ArmorModVsCold */
     , (73370243,  17,     0.5) /* ArmorModVsFire */
     , (73370243,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370243,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370243, 110, 1.6699999570846558) /* BulkMod */
     , (73370243, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370243,   1, 'Gold Skeletal Rynshay Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370243,   1,   33554642) /* Setup */
     , (73370243,   3,  536870932) /* SoundTable */
     , (73370243,   6,   67108990) /* PaletteBase */
     , (73370243,   7,  268438083) /* ClothingBase */
     , (73370243,   8,  100668174) /* Icon */
     , (73370243,  22,  872415275) /* PhysicsEffectTable */
     , (73370243,  36,  234881042) /* MutateFilter */
     , (73370243,  46,  939524146) /* TsysMutationFilter */;

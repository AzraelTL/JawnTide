DELETE FROM `weenie` WHERE `class_Id` = 73370242;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370242, 'ace73370242-goldskeletalrynshaygirth', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370242,   1,          2) /* ItemType - Armor */
     , (73370242,   3,          4) /* PaletteTemplate - Brown */
     , (73370242,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370242,   5,        420) /* EncumbranceVal */
     , (73370242,   8,        140) /* Mass */
     , (73370242,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370242,  16,          1) /* ItemUseable - No */
     , (73370242,  19,         80) /* Value */
     , (73370242,  27,          2) /* ArmorType - Leather */
     , (73370242,  28,         20) /* ArmorLevel */
     , (73370242,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370242, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370242,  22, True ) /* Inscribable */
     , (73370242, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370242,  12, 0.6600000262260437) /* Shade */
     , (73370242,  13,       1) /* ArmorModVsSlash */
     , (73370242,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370242,  15,       1) /* ArmorModVsBludgeon */
     , (73370242,  16,     0.5) /* ArmorModVsCold */
     , (73370242,  17,     0.5) /* ArmorModVsFire */
     , (73370242,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370242,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370242, 110, 1.6699999570846558) /* BulkMod */
     , (73370242, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370242,   1, 'Gold Skeletal Rynshay Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370242,   1,   33554642) /* Setup */
     , (73370242,   3,  536870932) /* SoundTable */
     , (73370242,   6,   67108990) /* PaletteBase */
     , (73370242,   7,  268438082) /* ClothingBase */
     , (73370242,   8,  100667350) /* Icon */
     , (73370242,  22,  872415275) /* PhysicsEffectTable */
     , (73370242,  36,  234881042) /* MutateFilter */
     , (73370242,  46,  939524146) /* TsysMutationFilter */;

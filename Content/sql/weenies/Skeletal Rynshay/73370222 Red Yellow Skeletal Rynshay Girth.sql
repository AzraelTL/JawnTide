DELETE FROM `weenie` WHERE `class_Id` = 73370222;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370222, 'ace73370222-redyellowskeletalrynshaygirth', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370222,   1,          2) /* ItemType - Armor */
     , (73370222,   3,          4) /* PaletteTemplate - Brown */
     , (73370222,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370222,   5,        420) /* EncumbranceVal */
     , (73370222,   8,        140) /* Mass */
     , (73370222,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370222,  16,          1) /* ItemUseable - No */
     , (73370222,  19,         80) /* Value */
     , (73370222,  27,          2) /* ArmorType - Leather */
     , (73370222,  28,         20) /* ArmorLevel */
     , (73370222,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370222, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370222,  22, True ) /* Inscribable */
     , (73370222, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370222,  12, 0.6600000262260437) /* Shade */
     , (73370222,  13,       1) /* ArmorModVsSlash */
     , (73370222,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370222,  15,       1) /* ArmorModVsBludgeon */
     , (73370222,  16,     0.5) /* ArmorModVsCold */
     , (73370222,  17,     0.5) /* ArmorModVsFire */
     , (73370222,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370222,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370222, 110, 1.6699999570846558) /* BulkMod */
     , (73370222, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370222,   1, 'Red Yellow Skeletal Rynshay Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370222,   1,   33554642) /* Setup */
     , (73370222,   3,  536870932) /* SoundTable */
     , (73370222,   6,   67108990) /* PaletteBase */
     , (73370222,   7,  268438050) /* ClothingBase */
     , (73370222,   8,  100668145) /* Icon */
     , (73370222,  22,  872415275) /* PhysicsEffectTable */
     , (73370222,  36,  234881042) /* MutateFilter */
     , (73370222,  46,  939524146) /* TsysMutationFilter */;

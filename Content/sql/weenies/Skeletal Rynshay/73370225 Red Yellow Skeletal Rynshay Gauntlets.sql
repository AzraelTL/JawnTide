DELETE FROM `weenie` WHERE `class_Id` = 73370225;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370225, 'ace73370225-redyellowskeletalrynshaygauntlets', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370225,   1,          2) /* ItemType - Armor */
     , (73370225,   3,          4) /* PaletteTemplate - Brown */
     , (73370225,   4,      32768) /* ClothingPriority - Hands */
     , (73370225,   5,        420) /* EncumbranceVal */
     , (73370225,   8,        140) /* Mass */
     , (73370225,   9,         32) /* ValidLocations - HandWear */
     , (73370225,  16,          1) /* ItemUseable - No */
     , (73370225,  19,         80) /* Value */
     , (73370225,  27,          2) /* ArmorType - Leather */
     , (73370225,  28,         20) /* ArmorLevel */
     , (73370225,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370225, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370225,  22, True ) /* Inscribable */
     , (73370225, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370225,  12, 0.6600000262260437) /* Shade */
     , (73370225,  13,       1) /* ArmorModVsSlash */
     , (73370225,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370225,  15,       1) /* ArmorModVsBludgeon */
     , (73370225,  16,     0.5) /* ArmorModVsCold */
     , (73370225,  17,     0.5) /* ArmorModVsFire */
     , (73370225,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370225,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370225, 110, 1.6699999570846558) /* BulkMod */
     , (73370225, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370225,   1, 'Red Yellow Skeletal Rynshay Gauntlets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370225,   1,   33554642) /* Setup */
     , (73370225,   3,  536870932) /* SoundTable */
     , (73370225,   6,   67108990) /* PaletteBase */
     , (73370225,   7,  268438053) /* ClothingBase */
     , (73370225,   8,  100667350) /* Icon */
     , (73370225,  22,  872415275) /* PhysicsEffectTable */
     , (73370225,  36,  234881042) /* MutateFilter */
     , (73370225,  46,  939524146) /* TsysMutationFilter */;

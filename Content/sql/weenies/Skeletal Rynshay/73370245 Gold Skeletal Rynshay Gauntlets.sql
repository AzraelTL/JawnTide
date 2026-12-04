DELETE FROM `weenie` WHERE `class_Id` = 73370245;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370245, 'ace73370245-goldskeletalrynshaygauntlets', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370245,   1,          2) /* ItemType - Armor */
     , (73370245,   3,          4) /* PaletteTemplate - Brown */
     , (73370245,   4,      32768) /* ClothingPriority - Hands */
     , (73370245,   5,        420) /* EncumbranceVal */
     , (73370245,   8,        140) /* Mass */
     , (73370245,   9,         32) /* ValidLocations - HandWear */
     , (73370245,  16,          1) /* ItemUseable - No */
     , (73370245,  19,         80) /* Value */
     , (73370245,  27,          2) /* ArmorType - Leather */
     , (73370245,  28,         20) /* ArmorLevel */
     , (73370245,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370245, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370245,  22, True ) /* Inscribable */
     , (73370245, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370245,  12, 0.6600000262260437) /* Shade */
     , (73370245,  13,       1) /* ArmorModVsSlash */
     , (73370245,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370245,  15,       1) /* ArmorModVsBludgeon */
     , (73370245,  16,     0.5) /* ArmorModVsCold */
     , (73370245,  17,     0.5) /* ArmorModVsFire */
     , (73370245,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370245,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370245, 110, 1.6699999570846558) /* BulkMod */
     , (73370245, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370245,   1, 'Gold Skeletal Rynshay Gauntlets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370245,   1,   33554642) /* Setup */
     , (73370245,   3,  536870932) /* SoundTable */
     , (73370245,   6,   67108990) /* PaletteBase */
     , (73370245,   7,  268438085) /* ClothingBase */
     , (73370245,   8,  100667342) /* Icon */
     , (73370245,  22,  872415275) /* PhysicsEffectTable */
     , (73370245,  36,  234881042) /* MutateFilter */
     , (73370245,  46,  939524146) /* TsysMutationFilter */;

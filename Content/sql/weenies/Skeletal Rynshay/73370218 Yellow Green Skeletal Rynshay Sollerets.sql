DELETE FROM `weenie` WHERE `class_Id` = 73370218;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370218, 'ace73370218-yellowgreenskeletalrynshaysollerets', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370218,   1,          2) /* ItemType - Armor */
     , (73370218,   3,          4) /* PaletteTemplate - Brown */
     , (73370218,   4,      65536) /* ClothingPriority - Feet */
     , (73370218,   5,        420) /* EncumbranceVal */
     , (73370218,   8,        140) /* Mass */
     , (73370218,   9,        256) /* ValidLocations - FootWear */
     , (73370218,  16,          1) /* ItemUseable - No */
     , (73370218,  19,         80) /* Value */
     , (73370218,  27,          2) /* ArmorType - Leather */
     , (73370218,  28,         20) /* ArmorLevel */
     , (73370218,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370218, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370218,  22, True ) /* Inscribable */
     , (73370218, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370218,  12, 0.6600000262260437) /* Shade */
     , (73370218,  13,       1) /* ArmorModVsSlash */
     , (73370218,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370218,  15,       1) /* ArmorModVsBludgeon */
     , (73370218,  16,     0.5) /* ArmorModVsCold */
     , (73370218,  17,     0.5) /* ArmorModVsFire */
     , (73370218,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370218,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370218, 110, 1.6699999570846558) /* BulkMod */
     , (73370218, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370218,   1, 'Yellow Green Skeletal Rynshay Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370218,   1,   33554642) /* Setup */
     , (73370218,   3,  536870932) /* SoundTable */
     , (73370218,   6,   67108990) /* PaletteBase */
     , (73370218,   7,  268438040) /* ClothingBase */
     , (73370218,   8,  100668177) /* Icon */
     , (73370218,  22,  872415275) /* PhysicsEffectTable */
     , (73370218,  36,  234881042) /* MutateFilter */
     , (73370218,  46,  939524146) /* TsysMutationFilter */;

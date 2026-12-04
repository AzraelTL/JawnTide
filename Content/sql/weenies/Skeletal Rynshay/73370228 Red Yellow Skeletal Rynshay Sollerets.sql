DELETE FROM `weenie` WHERE `class_Id` = 73370228;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370228, 'ace73370228-redyellowskeletalrynshaysollerets', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370228,   1,          2) /* ItemType - Armor */
     , (73370228,   3,          4) /* PaletteTemplate - Brown */
     , (73370228,   4,      65536) /* ClothingPriority - Feet */
     , (73370228,   5,        420) /* EncumbranceVal */
     , (73370228,   8,        140) /* Mass */
     , (73370228,   9,        256) /* ValidLocations - FootWear */
     , (73370228,  16,          1) /* ItemUseable - No */
     , (73370228,  19,         80) /* Value */
     , (73370228,  27,          2) /* ArmorType - Leather */
     , (73370228,  28,         20) /* ArmorLevel */
     , (73370228,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370228, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370228,  22, True ) /* Inscribable */
     , (73370228, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370228,  12, 0.6600000262260437) /* Shade */
     , (73370228,  13,       1) /* ArmorModVsSlash */
     , (73370228,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370228,  15,       1) /* ArmorModVsBludgeon */
     , (73370228,  16,     0.5) /* ArmorModVsCold */
     , (73370228,  17,     0.5) /* ArmorModVsFire */
     , (73370228,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370228,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370228, 110, 1.6699999570846558) /* BulkMod */
     , (73370228, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370228,   1, 'Red Yellow Skeletal Rynshay Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370228,   1,   33554642) /* Setup */
     , (73370228,   3,  536870932) /* SoundTable */
     , (73370228,   6,   67108990) /* PaletteBase */
     , (73370228,   7,  268438056) /* ClothingBase */
     , (73370228,   8,  100668177) /* Icon */
     , (73370228,  22,  872415275) /* PhysicsEffectTable */
     , (73370228,  36,  234881042) /* MutateFilter */
     , (73370228,  46,  939524146) /* TsysMutationFilter */;

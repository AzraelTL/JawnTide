DELETE FROM `weenie` WHERE `class_Id` = 73370240;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370240, 'ace73370240-goldskeletalrynshayhelm', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370240,   1,          2) /* ItemType - Armor */
     , (73370240,   3,          4) /* PaletteTemplate - Brown */
     , (73370240,   4,      16384) /* ClothingPriority - Head */
     , (73370240,   5,        420) /* EncumbranceVal */
     , (73370240,   8,        140) /* Mass */
     , (73370240,   9,          1) /* ValidLocations - HeadWear */
     , (73370240,  16,          1) /* ItemUseable - No */
     , (73370240,  19,         80) /* Value */
     , (73370240,  27,          2) /* ArmorType - Leather */
     , (73370240,  28,         20) /* ArmorLevel */
     , (73370240,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370240, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370240,  22, True ) /* Inscribable */
     , (73370240, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370240,  12, 0.6600000262260437) /* Shade */
     , (73370240,  13,       1) /* ArmorModVsSlash */
     , (73370240,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370240,  15,       1) /* ArmorModVsBludgeon */
     , (73370240,  16,     0.5) /* ArmorModVsCold */
     , (73370240,  17,     0.5) /* ArmorModVsFire */
     , (73370240,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370240,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370240, 110, 1.6699999570846558) /* BulkMod */
     , (73370240, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370240,   1, 'Gold Skeletal Rynshay Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370240,   1,   33554642) /* Setup */
     , (73370240,   3,  536870932) /* SoundTable */
     , (73370240,   6,   67108990) /* PaletteBase */
     , (73370240,   7,  268438080) /* ClothingBase */
     , (73370240,   8,  100668243) /* Icon */
     , (73370240,  22,  872415275) /* PhysicsEffectTable */
     , (73370240,  36,  234881042) /* MutateFilter */
     , (73370240,  46,  939524146) /* TsysMutationFilter */;

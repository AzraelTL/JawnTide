DELETE FROM `weenie` WHERE `class_Id` = 73370220;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370220, 'ace73370220-redyellowskeletalrynshayhelm', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370220,   1,          2) /* ItemType - Armor */
     , (73370220,   3,          4) /* PaletteTemplate - Brown */
     , (73370220,   4,      16384) /* ClothingPriority - Head */
     , (73370220,   5,        420) /* EncumbranceVal */
     , (73370220,   8,        140) /* Mass */
     , (73370220,   9,          1) /* ValidLocations - HeadWear */
     , (73370220,  16,          1) /* ItemUseable - No */
     , (73370220,  19,         80) /* Value */
     , (73370220,  27,          2) /* ArmorType - Leather */
     , (73370220,  28,         20) /* ArmorLevel */
     , (73370220,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370220, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370220,  22, True ) /* Inscribable */
     , (73370220, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370220,  12, 0.6600000262260437) /* Shade */
     , (73370220,  13,       1) /* ArmorModVsSlash */
     , (73370220,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370220,  15,       1) /* ArmorModVsBludgeon */
     , (73370220,  16,     0.5) /* ArmorModVsCold */
     , (73370220,  17,     0.5) /* ArmorModVsFire */
     , (73370220,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370220,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370220, 110, 1.6699999570846558) /* BulkMod */
     , (73370220, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370220,   1, 'Red Yellow Skeletal Rynshay Helm') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370220,   1,   33554642) /* Setup */
     , (73370220,   3,  536870932) /* SoundTable */
     , (73370220,   6,   67108990) /* PaletteBase */
     , (73370220,   7,  268438048) /* ClothingBase */
     , (73370220,   8,  100668243) /* Icon */
     , (73370220,  22,  872415275) /* PhysicsEffectTable */
     , (73370220,  36,  234881042) /* MutateFilter */
     , (73370220,  46,  939524146) /* TsysMutationFilter */;

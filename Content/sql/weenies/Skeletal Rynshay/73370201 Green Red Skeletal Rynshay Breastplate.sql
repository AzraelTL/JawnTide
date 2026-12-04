DELETE FROM `weenie` WHERE `class_Id` = 73370201;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370201, 'ace73370201-greenredskeletalrynshaybreastplate', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370201,   1,          2) /* ItemType - Armor */
     , (73370201,   3,          4) /* PaletteTemplate - Brown */
     , (73370201,   4,       1024) /* ClothingPriority - OuterwearChest */
     , (73370201,   5,        420) /* EncumbranceVal */
     , (73370201,   8,        140) /* Mass */
     , (73370201,   9,        512) /* ValidLocations - ChestArmor */
     , (73370201,  16,          1) /* ItemUseable - No */
     , (73370201,  19,         80) /* Value */
     , (73370201,  27,          2) /* ArmorType - Leather */
     , (73370201,  28,         20) /* ArmorLevel */
     , (73370201,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370201, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370201,  22, True ) /* Inscribable */
     , (73370201, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370201,  12, 0.6600000262260437) /* Shade */
     , (73370201,  13,       1) /* ArmorModVsSlash */
     , (73370201,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370201,  15,       1) /* ArmorModVsBludgeon */
     , (73370201,  16,     0.5) /* ArmorModVsCold */
     , (73370201,  17,     0.5) /* ArmorModVsFire */
     , (73370201,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370201,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370201, 110, 1.6699999570846558) /* BulkMod */
     , (73370201, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370201,   1, 'Green Red Skeletal Rynshay Breastplate') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370201,   1,   33554642) /* Setup */
     , (73370201,   3,  536870932) /* SoundTable */
     , (73370201,   6,   67108990) /* PaletteBase */
     , (73370201,   7,  268438017) /* ClothingBase */
     , (73370201,   8,  100667350) /* Icon */
     , (73370201,  22,  872415275) /* PhysicsEffectTable */
     , (73370201,  36,  234881042) /* MutateFilter */
     , (73370201,  46,  939524146) /* TsysMutationFilter */;

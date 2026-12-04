DELETE FROM `weenie` WHERE `class_Id` = 73370221;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370221, 'ace73370221-redyellowskeletalrynshaybreastplate', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370221,   1,          2) /* ItemType - Armor */
     , (73370221,   3,          4) /* PaletteTemplate - Brown */
     , (73370221,   4,       1024) /* ClothingPriority - OuterwearChest */
     , (73370221,   5,        420) /* EncumbranceVal */
     , (73370221,   8,        140) /* Mass */
     , (73370221,   9,        512) /* ValidLocations - ChestArmor */
     , (73370221,  16,          1) /* ItemUseable - No */
     , (73370221,  19,         80) /* Value */
     , (73370221,  27,          2) /* ArmorType - Leather */
     , (73370221,  28,         20) /* ArmorLevel */
     , (73370221,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370221, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370221,  22, True ) /* Inscribable */
     , (73370221, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370221,  12, 0.6600000262260437) /* Shade */
     , (73370221,  13,       1) /* ArmorModVsSlash */
     , (73370221,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370221,  15,       1) /* ArmorModVsBludgeon */
     , (73370221,  16,     0.5) /* ArmorModVsCold */
     , (73370221,  17,     0.5) /* ArmorModVsFire */
     , (73370221,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370221,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370221, 110, 1.6699999570846558) /* BulkMod */
     , (73370221, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370221,   1, 'Red Yellow Skeletal Rynshay Breastplate') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370221,   1,   33554642) /* Setup */
     , (73370221,   3,  536870932) /* SoundTable */
     , (73370221,   6,   67108990) /* PaletteBase */
     , (73370221,   7,  268438049) /* ClothingBase */
     , (73370221,   8,  100667350) /* Icon */
     , (73370221,  22,  872415275) /* PhysicsEffectTable */
     , (73370221,  36,  234881042) /* MutateFilter */
     , (73370221,  46,  939524146) /* TsysMutationFilter */;

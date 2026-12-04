DELETE FROM `weenie` WHERE `class_Id` = 73370244;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370244, 'ace73370244-goldskeletalrynshaybracers', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370244,   1,          2) /* ItemType - Armor */
     , (73370244,   3,          4) /* PaletteTemplate - Brown */
     , (73370244,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370244,   5,        420) /* EncumbranceVal */
     , (73370244,   8,        140) /* Mass */
     , (73370244,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370244,  16,          1) /* ItemUseable - No */
     , (73370244,  19,         80) /* Value */
     , (73370244,  27,          2) /* ArmorType - Leather */
     , (73370244,  28,         20) /* ArmorLevel */
     , (73370244,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370244, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370244,  22, True ) /* Inscribable */
     , (73370244, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370244,  12, 0.6600000262260437) /* Shade */
     , (73370244,  13,       1) /* ArmorModVsSlash */
     , (73370244,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370244,  15,       1) /* ArmorModVsBludgeon */
     , (73370244,  16,     0.5) /* ArmorModVsCold */
     , (73370244,  17,     0.5) /* ArmorModVsFire */
     , (73370244,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370244,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370244, 110, 1.6699999570846558) /* BulkMod */
     , (73370244, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370244,   1, 'Gold Skeletal Rynshay Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370244,   1,   33554642) /* Setup */
     , (73370244,   3,  536870932) /* SoundTable */
     , (73370244,   6,   67108990) /* PaletteBase */
     , (73370244,   7,  268438084) /* ClothingBase */
     , (73370244,   8,  100667350) /* Icon */
     , (73370244,  22,  872415275) /* PhysicsEffectTable */
     , (73370244,  36,  234881042) /* MutateFilter */
     , (73370244,  46,  939524146) /* TsysMutationFilter */;

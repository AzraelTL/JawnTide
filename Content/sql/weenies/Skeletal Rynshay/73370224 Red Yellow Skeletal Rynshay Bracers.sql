DELETE FROM `weenie` WHERE `class_Id` = 73370224;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370224, 'ace73370224-redyellowskeletalrynshaybracers', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370224,   1,          2) /* ItemType - Armor */
     , (73370224,   3,          4) /* PaletteTemplate - Brown */
     , (73370224,   4,       8192) /* ClothingPriority - OuterwearLowerArms */
     , (73370224,   5,        420) /* EncumbranceVal */
     , (73370224,   8,        140) /* Mass */
     , (73370224,   9,       4096) /* ValidLocations - LowerArmArmor */
     , (73370224,  16,          1) /* ItemUseable - No */
     , (73370224,  19,         80) /* Value */
     , (73370224,  27,          2) /* ArmorType - Leather */
     , (73370224,  28,         20) /* ArmorLevel */
     , (73370224,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370224, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370224,  22, True ) /* Inscribable */
     , (73370224, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370224,  12, 0.6600000262260437) /* Shade */
     , (73370224,  13,       1) /* ArmorModVsSlash */
     , (73370224,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370224,  15,       1) /* ArmorModVsBludgeon */
     , (73370224,  16,     0.5) /* ArmorModVsCold */
     , (73370224,  17,     0.5) /* ArmorModVsFire */
     , (73370224,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370224,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370224, 110, 1.6699999570846558) /* BulkMod */
     , (73370224, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370224,   1, 'Red Yellow Skeletal Rynshay Bracers') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370224,   1,   33554642) /* Setup */
     , (73370224,   3,  536870932) /* SoundTable */
     , (73370224,   6,   67108990) /* PaletteBase */
     , (73370224,   7,  268438052) /* ClothingBase */
     , (73370224,   8,  100667350) /* Icon */
     , (73370224,  22,  872415275) /* PhysicsEffectTable */
     , (73370224,  36,  234881042) /* MutateFilter */
     , (73370224,  46,  939524146) /* TsysMutationFilter */;

DELETE FROM `weenie` WHERE `class_Id` = 73370207;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370207, 'ace73370207-greenredskeletalrynshaygreaves', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370207,   1,          2) /* ItemType - Armor */
     , (73370207,   3,          4) /* PaletteTemplate - Brown */
     , (73370207,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370207,   5,        420) /* EncumbranceVal */
     , (73370207,   8,        140) /* Mass */
     , (73370207,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370207,  16,          1) /* ItemUseable - No */
     , (73370207,  19,         80) /* Value */
     , (73370207,  27,          2) /* ArmorType - Leather */
     , (73370207,  28,         20) /* ArmorLevel */
     , (73370207,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370207, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370207,  22, True ) /* Inscribable */
     , (73370207, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370207,  12, 0.6600000262260437) /* Shade */
     , (73370207,  13,       1) /* ArmorModVsSlash */
     , (73370207,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370207,  15,       1) /* ArmorModVsBludgeon */
     , (73370207,  16,     0.5) /* ArmorModVsCold */
     , (73370207,  17,     0.5) /* ArmorModVsFire */
     , (73370207,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370207,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370207, 110, 1.6699999570846558) /* BulkMod */
     , (73370207, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370207,   1, 'Green Red Skeletal Rynshay Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370207,   1,   33554642) /* Setup */
     , (73370207,   3,  536870932) /* SoundTable */
     , (73370207,   6,   67108990) /* PaletteBase */
     , (73370207,   7,  268438023) /* ClothingBase */
     , (73370207,   8,  100667350) /* Icon */
     , (73370207,  22,  872415275) /* PhysicsEffectTable */
     , (73370207,  36,  234881042) /* MutateFilter */
     , (73370207,  46,  939524146) /* TsysMutationFilter */;

DELETE FROM `weenie` WHERE `class_Id` = 73370247;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370247, 'ace73370247-goldskeletalrynshaygreaves', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370247,   1,          2) /* ItemType - Armor */
     , (73370247,   3,          4) /* PaletteTemplate - Brown */
     , (73370247,   4,        512) /* ClothingPriority - OuterwearLowerLegs */
     , (73370247,   5,        420) /* EncumbranceVal */
     , (73370247,   8,        140) /* Mass */
     , (73370247,   9,      16384) /* ValidLocations - LowerLegArmor */
     , (73370247,  16,          1) /* ItemUseable - No */
     , (73370247,  19,         80) /* Value */
     , (73370247,  27,          2) /* ArmorType - Leather */
     , (73370247,  28,         20) /* ArmorLevel */
     , (73370247,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370247, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370247,  22, True ) /* Inscribable */
     , (73370247, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370247,  12, 0.6600000262260437) /* Shade */
     , (73370247,  13,       1) /* ArmorModVsSlash */
     , (73370247,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370247,  15,       1) /* ArmorModVsBludgeon */
     , (73370247,  16,     0.5) /* ArmorModVsCold */
     , (73370247,  17,     0.5) /* ArmorModVsFire */
     , (73370247,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370247,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370247, 110, 1.6699999570846558) /* BulkMod */
     , (73370247, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370247,   1, 'Gold Skeletal Rynshay Greaves') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370247,   1,   33554642) /* Setup */
     , (73370247,   3,  536870932) /* SoundTable */
     , (73370247,   6,   67108990) /* PaletteBase */
     , (73370247,   7,  268438087) /* ClothingBase */
     , (73370247,   8,  100668123) /* Icon */
     , (73370247,  22,  872415275) /* PhysicsEffectTable */
     , (73370247,  36,  234881042) /* MutateFilter */
     , (73370247,  46,  939524146) /* TsysMutationFilter */;

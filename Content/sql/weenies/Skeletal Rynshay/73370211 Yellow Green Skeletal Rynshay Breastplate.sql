DELETE FROM `weenie` WHERE `class_Id` = 73370211;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370211, 'ace73370211-yellowgreenskeletalrynshaybreastplate', 2, '2026-06-10 16:35:18') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370211,   1,          2) /* ItemType - Armor */
     , (73370211,   3,          4) /* PaletteTemplate - Brown */
     , (73370211,   4,       1024) /* ClothingPriority - OuterwearChest */
     , (73370211,   5,        420) /* EncumbranceVal */
     , (73370211,   8,        140) /* Mass */
     , (73370211,   9,        512) /* ValidLocations - ChestArmor */
     , (73370211,  16,          1) /* ItemUseable - No */
     , (73370211,  19,         80) /* Value */
     , (73370211,  27,          2) /* ArmorType - Leather */
     , (73370211,  28,         20) /* ArmorLevel */
     , (73370211,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370211, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370211,  22, True ) /* Inscribable */
     , (73370211, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370211,  12, 0.6600000262260437) /* Shade */
     , (73370211,  13,       1) /* ArmorModVsSlash */
     , (73370211,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370211,  15,       1) /* ArmorModVsBludgeon */
     , (73370211,  16,     0.5) /* ArmorModVsCold */
     , (73370211,  17,     0.5) /* ArmorModVsFire */
     , (73370211,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370211,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370211, 110, 1.6699999570846558) /* BulkMod */
     , (73370211, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370211,   1, 'Yellow Green Skeletal Rynshay Breastplate') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370211,   1,   33554642) /* Setup */
     , (73370211,   3,  536870932) /* SoundTable */
     , (73370211,   6,   67108990) /* PaletteBase */
     , (73370211,   7,  268438033) /* ClothingBase */
     , (73370211,   8,  100667930) /* Icon */
     , (73370211,  22,  872415275) /* PhysicsEffectTable */
     , (73370211,  36,  234881042) /* MutateFilter */
     , (73370211,  46,  939524146) /* TsysMutationFilter */;

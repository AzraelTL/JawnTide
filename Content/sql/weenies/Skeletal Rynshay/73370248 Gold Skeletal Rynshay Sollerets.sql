DELETE FROM `weenie` WHERE `class_Id` = 73370248;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370248, 'ace73370248-goldskeletalrynshaysollerets', 2, '2026-06-10 16:48:41') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370248,   1,          2) /* ItemType - Armor */
     , (73370248,   3,          4) /* PaletteTemplate - Brown */
     , (73370248,   4,      65536) /* ClothingPriority - Feet */
     , (73370248,   5,        420) /* EncumbranceVal */
     , (73370248,   8,        140) /* Mass */
     , (73370248,   9,        256) /* ValidLocations - FootWear */
     , (73370248,  16,          1) /* ItemUseable - No */
     , (73370248,  19,         80) /* Value */
     , (73370248,  27,          2) /* ArmorType - Leather */
     , (73370248,  28,         20) /* ArmorLevel */
     , (73370248,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370248, 169,  118163214) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370248,  22, True ) /* Inscribable */
     , (73370248, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370248,  12, 0.6600000262260437) /* Shade */
     , (73370248,  13,       1) /* ArmorModVsSlash */
     , (73370248,  14, 0.800000011920929) /* ArmorModVsPierce */
     , (73370248,  15,       1) /* ArmorModVsBludgeon */
     , (73370248,  16,     0.5) /* ArmorModVsCold */
     , (73370248,  17,     0.5) /* ArmorModVsFire */
     , (73370248,  18, 0.30000001192092896) /* ArmorModVsAcid */
     , (73370248,  19, 0.6000000238418579) /* ArmorModVsElectric */
     , (73370248, 110, 1.6699999570846558) /* BulkMod */
     , (73370248, 111,     2.5) /* SizeMod */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370248,   1, 'Gold Skeletal Rynshay Sollerets') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370248,   1,   33554642) /* Setup */
     , (73370248,   3,  536870932) /* SoundTable */
     , (73370248,   6,   67108990) /* PaletteBase */
     , (73370248,   7,  268438088) /* ClothingBase */
     , (73370248,   8,  100668177) /* Icon */
     , (73370248,  22,  872415275) /* PhysicsEffectTable */
     , (73370248,  36,  234881042) /* MutateFilter */
     , (73370248,  46,  939524146) /* TsysMutationFilter */;

DELETE FROM `weenie` WHERE `class_Id` = 73370211;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370211, 'ace73370211-yellowgreenskeletalrynshaybreastplate', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370211,   1,          2) /* ItemType - Armor */
     , (73370211,   3,          4) /* PaletteTemplate - Brown */
     , (73370211,   4,       1024) /* ClothingPriority - OuterwearChest */
     , (73370211,   5,       2200) /* EncumbranceVal */
     , (73370211,   8,       1100) /* Mass */
     , (73370211,   9,        512) /* ValidLocations - ChestArmor */
     , (73370211,  16,          1) /* ItemUseable - No */
     , (73370211,  19,       1631) /* Value */
     , (73370211,  27,         32) /* ArmorType - Metal */
     , (73370211,  28,        100) /* ArmorLevel */
     , (73370211,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370211, 124,          3) /* Version */
     , (73370211, 169,  118097668) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370211,  22, True ) /* Inscribable */
     , (73370211, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370211,  12,    0.66) /* Shade */
     , (73370211,  13,     1.3) /* ArmorModVsSlash */
     , (73370211,  14,       1) /* ArmorModVsPierce */
     , (73370211,  15,       1) /* ArmorModVsBludgeon */
     , (73370211,  16,     0.4) /* ArmorModVsCold */
     , (73370211,  17,     0.4) /* ArmorModVsFire */
     , (73370211,  18,     0.6) /* ArmorModVsAcid */
     , (73370211,  19,     0.4) /* ArmorModVsElectric */
     , (73370211, 110,       1) /* BulkMod */
     , (73370211, 111,     1.3) /* SizeMod */
     , (73370211, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370211,   1, 'Skeletal Rynshay Breastplate') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370211,   1, 0x020000D2) /* Setup */
     , (73370211,   3, 0x20000014) /* SoundTable */
     , (73370211,   6, 0x0400007E) /* PaletteBase */
     , (73370211,   7, 0x10000A11) /* ClothingBase */
     , (73370211,   8, 0x06000FDA) /* Icon */
     , (73370211,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370211,  36, 0x0E000012) /* MutateFilter */
     , (73370211,  46, 0x38000032) /* TsysMutationFilter */
     , (73370211,  50, 0x06006412) /* IconOverlay */;

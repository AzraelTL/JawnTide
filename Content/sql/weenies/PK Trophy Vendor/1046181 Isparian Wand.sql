DELETE FROM `weenie` WHERE `class_Id` = 1046181;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046181, 'ace1046181-isparianwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046181,   1,      32768) /* ItemType - Caster */
     , (1046181,   3,          2) /* PaletteTemplate - Blue */
     , (1046181,   5,          1) /* EncumbranceVal */
     , (1046181,   9,   16777216) /* ValidLocations - Held */
     , (1046181,  16,          1) /* ItemUseable - No */
     , (1046181,  18,          1) /* UiEffects - Magical */
     , (1046181,  19,         20) /* Value */
     , (1046181,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046181,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046181,  94,         16) /* TargetType - Creature */
     , (1046181, 151,          2) /* HookType - Wall */
     , (1046181, 158,          7) /* WieldRequirements - Level */
     , (1046181, 159,          1) /* WieldSkillType */
     , (1046181, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046181,  11, True ) /* IgnoreCollisions */
     , (1046181,  13, True ) /* Ethereal */
     , (1046181,  14, True ) /* GravityStatus */
     , (1046181,  19, True ) /* Attackable */
     , (1046181,  22, True ) /* Inscribable */
     , (1046181,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046181,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046181,   1, 'Isparian Wand') /* Name */
     , (1046181,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046181,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046181,   1, 0x02000CE3) /* Setup */
     , (1046181,   3, 0x20000014) /* SoundTable */
     , (1046181,   6, 0x04000BEF) /* PaletteBase */
     , (1046181,   7, 0x100003AB) /* ClothingBase */
     , (1046181,   8, 0x060025DE) /* Icon */
     , (1046181,  22, 0x3400002B) /* PhysicsEffectTable */;

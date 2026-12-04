DELETE FROM `weenie` WHERE `class_Id` = 1046186;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046186, 'ace1046186-coruscatingisparianwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046186,   1,      32768) /* ItemType - Caster */
     , (1046186,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046186,   5,          1) /* EncumbranceVal */
     , (1046186,   9,   16777216) /* ValidLocations - Held */
     , (1046186,  16,          1) /* ItemUseable - No */
     , (1046186,  18,          1) /* UiEffects - Magical */
     , (1046186,  19,         20) /* Value */
     , (1046186,  45,         64) /* DamageType - Electric */
     , (1046186,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046186,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046186,  94,         16) /* TargetType - Creature */
     , (1046186, 151,          2) /* HookType - Wall */
     , (1046186, 158,          7) /* WieldRequirements - Level */
     , (1046186, 159,          1) /* WieldSkillType */
     , (1046186, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046186,  11, True ) /* IgnoreCollisions */
     , (1046186,  13, True ) /* Ethereal */
     , (1046186,  14, True ) /* GravityStatus */
     , (1046186,  19, True ) /* Attackable */
     , (1046186,  22, True ) /* Inscribable */
     , (1046186,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046186,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046186,   1, 'Coruscating Isparian Wand') /* Name */
     , (1046186,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046186,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046186,   1, 0x02000D1A) /* Setup */
     , (1046186,   3, 0x20000014) /* SoundTable */
     , (1046186,   6, 0x04000BEF) /* PaletteBase */
     , (1046186,   7, 0x100003AB) /* ClothingBase */
     , (1046186,   8, 0x060025E0) /* Icon */
     , (1046186,  22, 0x3400002B) /* PhysicsEffectTable */;

DELETE FROM `weenie` WHERE `class_Id` = 1046182;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046182, 'ace1046182-chillingisparianwandtailor', 35, '2026-12-04 00:00:00') /* Caster */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046182,   1,      32768) /* ItemType - Caster */
     , (1046182,   3,          2) /* PaletteTemplate - Blue */
     , (1046182,   5,          1) /* EncumbranceVal */
     , (1046182,   9,   16777216) /* ValidLocations - Held */
     , (1046182,  16,          1) /* ItemUseable - No */
     , (1046182,  18,          1) /* UiEffects - Magical */
     , (1046182,  19,         20) /* Value */
     , (1046182,  45,          8) /* DamageType - Cold */
     , (1046182,  46,        512) /* DefaultCombatStyle - Magic */
     , (1046182,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046182,  94,         16) /* TargetType - Creature */
     , (1046182, 151,          2) /* HookType - Wall */
     , (1046182, 158,          7) /* WieldRequirements - Level */
     , (1046182, 159,          1) /* WieldSkillType */
     , (1046182, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046182,  11, True ) /* IgnoreCollisions */
     , (1046182,  13, True ) /* Ethereal */
     , (1046182,  14, True ) /* GravityStatus */
     , (1046182,  19, True ) /* Attackable */
     , (1046182,  22, True ) /* Inscribable */
     , (1046182,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046182,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046182,   1, 'Chilling Isparian Wand') /* Name */
     , (1046182,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046182,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046182,   1, 0x02000D15) /* Setup */
     , (1046182,   3, 0x20000014) /* SoundTable */
     , (1046182,   6, 0x04000BEF) /* PaletteBase */
     , (1046182,   7, 0x100003AB) /* ClothingBase */
     , (1046182,   8, 0x060025DD) /* Icon */
     , (1046182,  22, 0x3400002B) /* PhysicsEffectTable */;

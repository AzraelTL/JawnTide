DELETE FROM `weenie` WHERE `class_Id` = 1046199;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046199, 'ace1046199-coruscatingispariantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046199,   1,          1) /* ItemType - MeleeWeapon */
     , (1046199,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046199,   5,          1) /* EncumbranceVal */
     , (1046199,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046199,  16,          1) /* ItemUseable - No */
     , (1046199,  18,          1) /* UiEffects - Magical */
     , (1046199,  19,         20) /* Value */
     , (1046199,  44,          0) /* Damage */
     , (1046199,  45,         64) /* DamageType - Electric */
     , (1046199,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046199,  47,          4) /* AttackType - Slash */
     , (1046199,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046199,  49,         50) /* WeaponTime */
     , (1046199,  51,          1) /* CombatUse - Melee */
     , (1046199,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046199, 151,          2) /* HookType - Wall */
     , (1046199, 158,          7) /* WieldRequirements - Level */
     , (1046199, 159,          1) /* WieldSkillType */
     , (1046199, 160,        999) /* WieldDifficulty */
     , (1046199, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046199,  11, True ) /* IgnoreCollisions */
     , (1046199,  13, True ) /* Ethereal */
     , (1046199,  14, True ) /* GravityStatus */
     , (1046199,  19, True ) /* Attackable */
     , (1046199,  22, True ) /* Inscribable */
     , (1046199,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046199,  21,       1) /* WeaponLength */
     , (1046199,  22,    0.29) /* DamageVariance */
     , (1046199,  29,       1) /* WeaponDefense */
     , (1046199,  39,    1.15) /* DefaultScale */
     , (1046199,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046199,   1, 'Coruscating Isparian Two Handed Sword') /* Name */
     , (1046199,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046199,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046199,   1, 0x02000798) /* Setup */
     , (1046199,   3, 0x20000014) /* SoundTable */
     , (1046199,   6, 0x04000BEF) /* PaletteBase */
     , (1046199,   7, 0x100003A1) /* ClothingBase */
     , (1046199,   8, 0x060073D0) /* Icon */
     , (1046199,  22, 0x3400002B) /* PhysicsEffectTable */;

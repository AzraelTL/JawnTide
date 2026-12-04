DELETE FROM `weenie` WHERE `class_Id` = 1046159;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046159, 'ace1046159-coruscatingispariandaggertailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046159,   1,          1) /* ItemType - MeleeWeapon */
     , (1046159,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046159,   5,          1) /* EncumbranceVal */
     , (1046159,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046159,  16,          1) /* ItemUseable - No */
     , (1046159,  18,          1) /* UiEffects - Magical */
     , (1046159,  19,         20) /* Value */
     , (1046159,  44,          0) /* Damage */
     , (1046159,  45,         64) /* DamageType - Electric */
     , (1046159,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046159,  47,          6) /* AttackType - Thrust, Slash */
     , (1046159,  48,         46) /* WeaponSkill - FinesseWeapons */
     , (1046159,  49,         55) /* WeaponTime */
     , (1046159,  51,          1) /* CombatUse - Melee */
     , (1046159,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046159, 151,          2) /* HookType - Wall */
     , (1046159, 158,          7) /* WieldRequirements - Level */
     , (1046159, 159,          1) /* WieldSkillType */
     , (1046159, 160,        999) /* WieldDifficulty */
     , (1046159, 353,          6) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046159,  11, True ) /* IgnoreCollisions */
     , (1046159,  13, True ) /* Ethereal */
     , (1046159,  14, True ) /* GravityStatus */
     , (1046159,  19, True ) /* Attackable */
     , (1046159,  22, True ) /* Inscribable */
     , (1046159,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046159,  21,       0) /* WeaponLength */
     , (1046159,  22,    0.45) /* DamageVariance */
     , (1046159,  29,       1) /* WeaponDefense */
     , (1046159,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046159,   1, 'Coruscating Isparian Dagger') /* Name */
     , (1046159,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046159,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046159,   1, 0x02000CED) /* Setup */
     , (1046159,   3, 0x20000014) /* SoundTable */
     , (1046159,   6, 0x04000BEF) /* PaletteBase */
     , (1046159,   7, 0x1000039A) /* ClothingBase */
     , (1046159,   8, 0x06002608) /* Icon */
     , (1046159,  22, 0x3400002B) /* PhysicsEffectTable */;

DELETE FROM `weenie` WHERE `class_Id` = 1046161;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046161, 'ace1046161-dissolvingispariandaggertailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046161,   1,          1) /* ItemType - MeleeWeapon */
     , (1046161,   3,          8) /* PaletteTemplate - Green */
     , (1046161,   5,          1) /* EncumbranceVal */
     , (1046161,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046161,  16,          1) /* ItemUseable - No */
     , (1046161,  18,          1) /* UiEffects - Magical */
     , (1046161,  19,         20) /* Value */
     , (1046161,  44,          0) /* Damage */
     , (1046161,  45,         32) /* DamageType - Acid */
     , (1046161,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046161,  47,          6) /* AttackType - Thrust, Slash */
     , (1046161,  48,         46) /* WeaponSkill - FinesseWeapons */
     , (1046161,  49,         55) /* WeaponTime */
     , (1046161,  51,          1) /* CombatUse - Melee */
     , (1046161,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046161, 151,          2) /* HookType - Wall */
     , (1046161, 158,          7) /* WieldRequirements - Level */
     , (1046161, 159,          1) /* WieldSkillType */
     , (1046161, 160,        999) /* WieldDifficulty */
     , (1046161, 353,          6) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046161,  11, True ) /* IgnoreCollisions */
     , (1046161,  13, True ) /* Ethereal */
     , (1046161,  14, True ) /* GravityStatus */
     , (1046161,  19, True ) /* Attackable */
     , (1046161,  22, True ) /* Inscribable */
     , (1046161,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046161,  21,       0) /* WeaponLength */
     , (1046161,  22,    0.45) /* DamageVariance */
     , (1046161,  29,       1) /* WeaponDefense */
     , (1046161,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046161,   1, 'Dissolving Isparian Dagger') /* Name */
     , (1046161,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046161,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046161,   1, 0x02000CE5) /* Setup */
     , (1046161,   3, 0x20000014) /* SoundTable */
     , (1046161,   6, 0x04000BEF) /* PaletteBase */
     , (1046161,   7, 0x1000039A) /* ClothingBase */
     , (1046161,   8, 0x0600260B) /* Icon */
     , (1046161,  22, 0x3400002B) /* PhysicsEffectTable */;

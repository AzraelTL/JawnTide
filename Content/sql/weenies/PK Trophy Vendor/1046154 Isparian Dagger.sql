DELETE FROM `weenie` WHERE `class_Id` = 1046154;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046154, 'ace1046154-ispariandaggertailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046154,   1,          1) /* ItemType - MeleeWeapon */
     , (1046154,   3,         39) /* PaletteTemplate - Black */
     , (1046154,   5,          1) /* EncumbranceVal */
     , (1046154,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046154,  16,          1) /* ItemUseable - No */
     , (1046154,  18,          1) /* UiEffects - Magical */
     , (1046154,  19,         20) /* Value */
     , (1046154,  44,          0) /* Damage */
     , (1046154,  45,          3) /* DamageType - Slash, Pierce */
     , (1046154,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046154,  47,          6) /* AttackType - Thrust, Slash */
     , (1046154,  48,         46) /* WeaponSkill - FinesseWeapons */
     , (1046154,  49,         55) /* WeaponTime */
     , (1046154,  51,          1) /* CombatUse - Melee */
     , (1046154,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046154, 151,          2) /* HookType - Wall */
     , (1046154, 158,          7) /* WieldRequirements - Level */
     , (1046154, 159,          1) /* WieldSkillType */
     , (1046154, 160,        999) /* WieldDifficulty */
     , (1046154, 353,          6) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046154,  11, True ) /* IgnoreCollisions */
     , (1046154,  13, True ) /* Ethereal */
     , (1046154,  14, True ) /* GravityStatus */
     , (1046154,  19, True ) /* Attackable */
     , (1046154,  22, True ) /* Inscribable */
     , (1046154,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046154,  21,       0) /* WeaponLength */
     , (1046154,  22,    0.45) /* DamageVariance */
     , (1046154,  29,       1) /* WeaponDefense */
     , (1046154,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046154,   1, 'Isparian Dagger') /* Name */
     , (1046154,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046154,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046154,   1, 0x02000CF2) /* Setup */
     , (1046154,   3, 0x20000014) /* SoundTable */
     , (1046154,   6, 0x04000BEF) /* PaletteBase */
     , (1046154,   7, 0x1000039A) /* ClothingBase */
     , (1046154,   8, 0x06002606) /* Icon */
     , (1046154,  22, 0x3400002B) /* PhysicsEffectTable */;

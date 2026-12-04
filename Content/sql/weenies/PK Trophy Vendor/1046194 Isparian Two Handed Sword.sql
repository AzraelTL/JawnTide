DELETE FROM `weenie` WHERE `class_Id` = 1046194;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046194, 'ace1046194-ispariantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046194,   1,          1) /* ItemType - MeleeWeapon */
     , (1046194,   3,         39) /* PaletteTemplate - Black */
     , (1046194,   5,          1) /* EncumbranceVal */
     , (1046194,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046194,  16,          1) /* ItemUseable - No */
     , (1046194,  18,          1) /* UiEffects - Magical */
     , (1046194,  19,         20) /* Value */
     , (1046194,  44,          0) /* Damage */
     , (1046194,  45,          1) /* DamageType - Slash */
     , (1046194,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046194,  47,          4) /* AttackType - Slash */
     , (1046194,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046194,  49,         20) /* WeaponTime */
     , (1046194,  51,          5) /* CombatUse - TwoHanded */
     , (1046194,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046194, 151,          2) /* HookType - Wall */
     , (1046194, 158,          7) /* WieldRequirements - Level */
     , (1046194, 159,          1) /* WieldSkillType */
     , (1046194, 160,        999) /* WieldDifficulty */
     , (1046194, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046194,  11, True ) /* IgnoreCollisions */
     , (1046194,  13, True ) /* Ethereal */
     , (1046194,  14, True ) /* GravityStatus */
     , (1046194,  19, True ) /* Attackable */
     , (1046194,  22, True ) /* Inscribable */
     , (1046194,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046194,  21,       1) /* WeaponLength */
     , (1046194,  22,    0.29) /* DamageVariance */
     , (1046194,  29,       1) /* WeaponDefense */
     , (1046194,  39,    1.15) /* DefaultScale */
     , (1046194,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046194,   1, 'Isparian Two Handed Sword') /* Name */
     , (1046194,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046194,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046194,   1, 0x02000726) /* Setup */
     , (1046194,   3, 0x20000014) /* SoundTable */
     , (1046194,   6, 0x04000BEF) /* PaletteBase */
     , (1046194,   7, 0x100003A1) /* ClothingBase */
     , (1046194,   8, 0x060073D2) /* Icon */
     , (1046194,  22, 0x3400002B) /* PhysicsEffectTable */;

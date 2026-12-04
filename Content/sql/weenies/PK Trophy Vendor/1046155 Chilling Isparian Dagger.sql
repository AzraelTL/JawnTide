DELETE FROM `weenie` WHERE `class_Id` = 1046155;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046155, 'ace1046155-chillingispariandaggertailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046155,   1,          1) /* ItemType - MeleeWeapon */
     , (1046155,   3,          2) /* PaletteTemplate - Blue */
     , (1046155,   5,          1) /* EncumbranceVal */
     , (1046155,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046155,  16,          1) /* ItemUseable - No */
     , (1046155,  18,          1) /* UiEffects - Magical */
     , (1046155,  19,         20) /* Value */
     , (1046155,  44,          0) /* Damage */
     , (1046155,  45,          8) /* DamageType - Cold */
     , (1046155,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046155,  47,          6) /* AttackType - Thrust, Slash */
     , (1046155,  48,         46) /* WeaponSkill - FinesseWeapons */
     , (1046155,  49,         55) /* WeaponTime */
     , (1046155,  51,          1) /* CombatUse - Melee */
     , (1046155,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046155, 151,          2) /* HookType - Wall */
     , (1046155, 158,          7) /* WieldRequirements - Level */
     , (1046155, 159,          1) /* WieldSkillType */
     , (1046155, 160,        999) /* WieldDifficulty */
     , (1046155, 353,          6) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046155,  11, True ) /* IgnoreCollisions */
     , (1046155,  13, True ) /* Ethereal */
     , (1046155,  14, True ) /* GravityStatus */
     , (1046155,  19, True ) /* Attackable */
     , (1046155,  22, True ) /* Inscribable */
     , (1046155,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046155,  21,       0) /* WeaponLength */
     , (1046155,  22,    0.45) /* DamageVariance */
     , (1046155,  29,       1) /* WeaponDefense */
     , (1046155,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046155,   1, 'Chilling Isparian Dagger') /* Name */
     , (1046155,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046155,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046155,   1, 0x02000CE6) /* Setup */
     , (1046155,   3, 0x20000014) /* SoundTable */
     , (1046155,   6, 0x04000BEF) /* PaletteBase */
     , (1046155,   7, 0x1000039A) /* ClothingBase */
     , (1046155,   8, 0x06002605) /* Icon */
     , (1046155,  22, 0x3400002B) /* PhysicsEffectTable */;

DELETE FROM `weenie` WHERE `class_Id` = 1046157;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046157, 'ace1046157-flamingispariandaggertailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046157,   1,          1) /* ItemType - MeleeWeapon */
     , (1046157,   3,         14) /* PaletteTemplate - Red */
     , (1046157,   5,          1) /* EncumbranceVal */
     , (1046157,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046157,  16,          1) /* ItemUseable - No */
     , (1046157,  18,          1) /* UiEffects - Magical */
     , (1046157,  19,         20) /* Value */
     , (1046157,  44,          0) /* Damage */
     , (1046157,  45,         16) /* DamageType - Fire */
     , (1046157,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046157,  47,          6) /* AttackType - Thrust, Slash */
     , (1046157,  48,         46) /* WeaponSkill - FinesseWeapons */
     , (1046157,  49,         55) /* WeaponTime */
     , (1046157,  51,          1) /* CombatUse - Melee */
     , (1046157,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046157, 151,          2) /* HookType - Wall */
     , (1046157, 158,          7) /* WieldRequirements - Level */
     , (1046157, 159,          1) /* WieldSkillType */
     , (1046157, 160,        999) /* WieldDifficulty */
     , (1046157, 353,          6) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046157,  11, True ) /* IgnoreCollisions */
     , (1046157,  13, True ) /* Ethereal */
     , (1046157,  14, True ) /* GravityStatus */
     , (1046157,  19, True ) /* Attackable */
     , (1046157,  22, True ) /* Inscribable */
     , (1046157,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046157,  21,       0) /* WeaponLength */
     , (1046157,  22,    0.45) /* DamageVariance */
     , (1046157,  29,       1) /* WeaponDefense */
     , (1046157,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046157,   1, 'Flaming Isparian Dagger') /* Name */
     , (1046157,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046157,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046157,   1, 0x02000CE8) /* Setup */
     , (1046157,   3, 0x20000014) /* SoundTable */
     , (1046157,   6, 0x04000BEF) /* PaletteBase */
     , (1046157,   7, 0x1000039A) /* ClothingBase */
     , (1046157,   8, 0x0600260C) /* Icon */
     , (1046157,  22, 0x3400002B) /* PhysicsEffectTable */;

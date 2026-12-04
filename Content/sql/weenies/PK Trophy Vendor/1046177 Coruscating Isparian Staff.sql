DELETE FROM `weenie` WHERE `class_Id` = 1046177;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046177, 'ace1046177-coruscatingisparianstafftailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046177,   1,          1) /* ItemType - MeleeWeapon */
     , (1046177,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046177,   5,          1) /* EncumbranceVal */
     , (1046177,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046177,  16,          1) /* ItemUseable - No */
     , (1046177,  18,          1) /* UiEffects - Magical */
     , (1046177,  19,         20) /* Value */
     , (1046177,  44,          0) /* Damage */
     , (1046177,  45,         64) /* DamageType - Electric */
     , (1046177,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046177,  47,          6) /* AttackType - Thrust, Slash */
     , (1046177,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046177,  49,         35) /* WeaponTime */
     , (1046177,  51,          1) /* CombatUse - Melee */
     , (1046177,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046177, 151,          2) /* HookType - Wall */
     , (1046177, 158,          7) /* WieldRequirements - Level */
     , (1046177, 159,          1) /* WieldSkillType */
     , (1046177, 160,        999) /* WieldDifficulty */
     , (1046177, 353,          7) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046177,  11, True ) /* IgnoreCollisions */
     , (1046177,  13, True ) /* Ethereal */
     , (1046177,  14, True ) /* GravityStatus */
     , (1046177,  19, True ) /* Attackable */
     , (1046177,  22, True ) /* Inscribable */
     , (1046177,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046177,  21,       0) /* WeaponLength */
     , (1046177,  22,    0.43) /* DamageVariance */
     , (1046177,  29,       1) /* WeaponDefense */
     , (1046177,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046177,   1, 'Coruscating Isparian Staff') /* Name */
     , (1046177,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046177,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046177,   1, 0x02000794) /* Setup */
     , (1046177,   3, 0x20000014) /* SoundTable */
     , (1046177,   6, 0x04000BEF) /* PaletteBase */
     , (1046177,   7, 0x100003A0) /* ClothingBase */
     , (1046177,   8, 0x060025A9) /* Icon */
     , (1046177,  22, 0x3400002B) /* PhysicsEffectTable */;

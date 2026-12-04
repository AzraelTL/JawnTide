DELETE FROM `weenie` WHERE `class_Id` = 1046175;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046175, 'ace1046175-flamingisparianstafftailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046175,   1,          1) /* ItemType - MeleeWeapon */
     , (1046175,   3,         14) /* PaletteTemplate - Red */
     , (1046175,   5,          1) /* EncumbranceVal */
     , (1046175,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046175,  16,          1) /* ItemUseable - No */
     , (1046175,  18,          1) /* UiEffects - Magical */
     , (1046175,  19,         20) /* Value */
     , (1046175,  44,          0) /* Damage */
     , (1046175,  45,         16) /* DamageType - Fire */
     , (1046175,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046175,  47,          6) /* AttackType - Thrust, Slash */
     , (1046175,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046175,  49,         35) /* WeaponTime */
     , (1046175,  51,          1) /* CombatUse - Melee */
     , (1046175,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046175, 151,          2) /* HookType - Wall */
     , (1046175, 158,          7) /* WieldRequirements - Level */
     , (1046175, 159,          1) /* WieldSkillType */
     , (1046175, 160,        999) /* WieldDifficulty */
     , (1046175, 353,          7) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046175,  11, True ) /* IgnoreCollisions */
     , (1046175,  13, True ) /* Ethereal */
     , (1046175,  14, True ) /* GravityStatus */
     , (1046175,  19, True ) /* Attackable */
     , (1046175,  22, True ) /* Inscribable */
     , (1046175,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046175,  21,       0) /* WeaponLength */
     , (1046175,  22,    0.43) /* DamageVariance */
     , (1046175,  29,       1) /* WeaponDefense */
     , (1046175,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046175,   1, 'Flaming Isparian Staff') /* Name */
     , (1046175,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046175,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046175,   1, 0x02000795) /* Setup */
     , (1046175,   3, 0x20000014) /* SoundTable */
     , (1046175,   6, 0x04000BEF) /* PaletteBase */
     , (1046175,   7, 0x100003A0) /* ClothingBase */
     , (1046175,   8, 0x060025AD) /* Icon */
     , (1046175,  22, 0x3400002B) /* PhysicsEffectTable */;

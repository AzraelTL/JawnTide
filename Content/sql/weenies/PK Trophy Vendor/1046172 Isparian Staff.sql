DELETE FROM `weenie` WHERE `class_Id` = 1046172;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046172, 'ace1046172-isparianstafftailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046172,   1,          1) /* ItemType - MeleeWeapon */
     , (1046172,   3,         39) /* PaletteTemplate - Black */
     , (1046172,   5,          1) /* EncumbranceVal */
     , (1046172,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046172,  16,          1) /* ItemUseable - No */
     , (1046172,  18,          1) /* UiEffects - Magical */
     , (1046172,  19,         20) /* Value */
     , (1046172,  44,          0) /* Damage */
     , (1046172,  45,          4) /* DamageType - Bludgeon */
     , (1046172,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046172,  47,          6) /* AttackType - Thrust, Slash */
     , (1046172,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046172,  49,         35) /* WeaponTime */
     , (1046172,  51,          1) /* CombatUse - Melee */
     , (1046172,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046172, 151,          2) /* HookType - Wall */
     , (1046172, 158,          7) /* WieldRequirements - Level */
     , (1046172, 159,          1) /* WieldSkillType */
     , (1046172, 160,        999) /* WieldDifficulty */
     , (1046172, 353,          7) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046172,  11, True ) /* IgnoreCollisions */
     , (1046172,  13, True ) /* Ethereal */
     , (1046172,  14, True ) /* GravityStatus */
     , (1046172,  19, True ) /* Attackable */
     , (1046172,  22, True ) /* Inscribable */
     , (1046172,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046172,  21,       0) /* WeaponLength */
     , (1046172,  22,    0.43) /* DamageVariance */
     , (1046172,  29,       1) /* WeaponDefense */
     , (1046172,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046172,   1, 'Isparian Staff') /* Name */
     , (1046172,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046172,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046172,   1, 0x02000725) /* Setup */
     , (1046172,   3, 0x20000014) /* SoundTable */
     , (1046172,   6, 0x04000BEF) /* PaletteBase */
     , (1046172,   7, 0x100003A0) /* ClothingBase */
     , (1046172,   8, 0x060025A7) /* Icon */
     , (1046172,  22, 0x3400002B) /* PhysicsEffectTable */;

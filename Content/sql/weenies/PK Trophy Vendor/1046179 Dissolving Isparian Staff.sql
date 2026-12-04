DELETE FROM `weenie` WHERE `class_Id` = 1046179;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046179, 'ace1046179-dissolvingisparianstafftailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046179,   1,          1) /* ItemType - MeleeWeapon */
     , (1046179,   3,          8) /* PaletteTemplate - Green */
     , (1046179,   5,          1) /* EncumbranceVal */
     , (1046179,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046179,  16,          1) /* ItemUseable - No */
     , (1046179,  18,          1) /* UiEffects - Magical */
     , (1046179,  19,         20) /* Value */
     , (1046179,  44,          0) /* Damage */
     , (1046179,  45,         32) /* DamageType - Acid */
     , (1046179,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046179,  47,          6) /* AttackType - Thrust, Slash */
     , (1046179,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046179,  49,         35) /* WeaponTime */
     , (1046179,  51,          1) /* CombatUse - Melee */
     , (1046179,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046179, 151,          2) /* HookType - Wall */
     , (1046179, 158,          7) /* WieldRequirements - Level */
     , (1046179, 159,          1) /* WieldSkillType */
     , (1046179, 160,        999) /* WieldDifficulty */
     , (1046179, 353,          7) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046179,  11, True ) /* IgnoreCollisions */
     , (1046179,  13, True ) /* Ethereal */
     , (1046179,  14, True ) /* GravityStatus */
     , (1046179,  19, True ) /* Attackable */
     , (1046179,  22, True ) /* Inscribable */
     , (1046179,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046179,  21,       0) /* WeaponLength */
     , (1046179,  22,    0.43) /* DamageVariance */
     , (1046179,  29,       1) /* WeaponDefense */
     , (1046179,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046179,   1, 'Dissolving Isparian Staff') /* Name */
     , (1046179,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046179,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046179,   1, 0x02000793) /* Setup */
     , (1046179,   3, 0x20000014) /* SoundTable */
     , (1046179,   6, 0x04000BEF) /* PaletteBase */
     , (1046179,   7, 0x100003A0) /* ClothingBase */
     , (1046179,   8, 0x060025AC) /* Icon */
     , (1046179,  22, 0x3400002B) /* PhysicsEffectTable */;

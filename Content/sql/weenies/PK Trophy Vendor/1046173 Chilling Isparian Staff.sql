DELETE FROM `weenie` WHERE `class_Id` = 1046173;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046173, 'ace1046173-chillingisparianstafftailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046173,   1,          1) /* ItemType - MeleeWeapon */
     , (1046173,   3,          2) /* PaletteTemplate - Blue */
     , (1046173,   5,          1) /* EncumbranceVal */
     , (1046173,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046173,  16,          1) /* ItemUseable - No */
     , (1046173,  18,          1) /* UiEffects - Magical */
     , (1046173,  19,         20) /* Value */
     , (1046173,  44,          0) /* Damage */
     , (1046173,  45,          8) /* DamageType - Cold */
     , (1046173,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046173,  47,          6) /* AttackType - Thrust, Slash */
     , (1046173,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046173,  49,         35) /* WeaponTime */
     , (1046173,  51,          1) /* CombatUse - Melee */
     , (1046173,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046173, 151,          2) /* HookType - Wall */
     , (1046173, 158,          7) /* WieldRequirements - Level */
     , (1046173, 159,          1) /* WieldSkillType */
     , (1046173, 160,        999) /* WieldDifficulty */
     , (1046173, 353,          7) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046173,  11, True ) /* IgnoreCollisions */
     , (1046173,  13, True ) /* Ethereal */
     , (1046173,  14, True ) /* GravityStatus */
     , (1046173,  19, True ) /* Attackable */
     , (1046173,  22, True ) /* Inscribable */
     , (1046173,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046173,  21,       0) /* WeaponLength */
     , (1046173,  22,    0.43) /* DamageVariance */
     , (1046173,  29,       1) /* WeaponDefense */
     , (1046173,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046173,   1, 'Chilling Isparian Staff') /* Name */
     , (1046173,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046173,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046173,   1, 0x020007A0) /* Setup */
     , (1046173,   3, 0x20000014) /* SoundTable */
     , (1046173,   6, 0x04000BEF) /* PaletteBase */
     , (1046173,   7, 0x100003A0) /* ClothingBase */
     , (1046173,   8, 0x060025A6) /* Icon */
     , (1046173,  22, 0x3400002B) /* PhysicsEffectTable */;

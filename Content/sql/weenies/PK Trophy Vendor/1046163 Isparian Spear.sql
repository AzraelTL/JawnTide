DELETE FROM `weenie` WHERE `class_Id` = 1046163;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046163, 'ace1046163-isparianspeartailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046163,   1,          1) /* ItemType - MeleeWeapon */
     , (1046163,   3,         39) /* PaletteTemplate - Black */
     , (1046163,   5,          1) /* EncumbranceVal */
     , (1046163,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046163,  16,          1) /* ItemUseable - No */
     , (1046163,  18,          1) /* UiEffects - Magical */
     , (1046163,  19,         20) /* Value */
     , (1046163,  44,          0) /* Damage */
     , (1046163,  45,          2) /* DamageType - Pierce */
     , (1046163,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046163,  47,          2) /* AttackType - Thrust */
     , (1046163,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046163,  49,         35) /* WeaponTime */
     , (1046163,  51,          1) /* CombatUse - Melee */
     , (1046163,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046163, 151,          2) /* HookType - Wall */
     , (1046163, 158,          7) /* WieldRequirements - Level */
     , (1046163, 159,          1) /* WieldSkillType */
     , (1046163, 160,        999) /* WieldDifficulty */
     , (1046163, 353,          5) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046163,  11, True ) /* IgnoreCollisions */
     , (1046163,  13, True ) /* Ethereal */
     , (1046163,  14, True ) /* GravityStatus */
     , (1046163,  19, True ) /* Attackable */
     , (1046163,  22, True ) /* Inscribable */
     , (1046163,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046163,  21,       0) /* WeaponLength */
     , (1046163,  22,    0.45) /* DamageVariance */
     , (1046163,  29,       1) /* WeaponDefense */
     , (1046163,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046163,   1, 'Isparian Spear') /* Name */
     , (1046163,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046163,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046163,   1, 0x02000724) /* Setup */
     , (1046163,   3, 0x20000014) /* SoundTable */
     , (1046163,   6, 0x04000BEF) /* PaletteBase */
     , (1046163,   7, 0x1000039F) /* ClothingBase */
     , (1046163,   8, 0x0600259D) /* Icon */
     , (1046163,  22, 0x3400002B) /* PhysicsEffectTable */;

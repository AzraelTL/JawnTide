DELETE FROM `weenie` WHERE `class_Id` = 1046170;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046170, 'ace1046170-dissolvingisparianspeartailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046170,   1,          1) /* ItemType - MeleeWeapon */
     , (1046170,   3,          8) /* PaletteTemplate - Green */
     , (1046170,   5,          1) /* EncumbranceVal */
     , (1046170,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046170,  16,          1) /* ItemUseable - No */
     , (1046170,  18,          1) /* UiEffects - Magical */
     , (1046170,  19,         20) /* Value */
     , (1046170,  44,          0) /* Damage */
     , (1046170,  45,         32) /* DamageType - Acid */
     , (1046170,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046170,  47,          6) /* AttackType - Thrust, Slash */
     , (1046170,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046170,  49,         35) /* WeaponTime */
     , (1046170,  51,          1) /* CombatUse - Melee */
     , (1046170,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046170, 151,          2) /* HookType - Wall */
     , (1046170, 158,          7) /* WieldRequirements - Level */
     , (1046170, 159,          1) /* WieldSkillType */
     , (1046170, 160,        999) /* WieldDifficulty */
     , (1046170, 353,          5) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046170,  11, True ) /* IgnoreCollisions */
     , (1046170,  13, True ) /* Ethereal */
     , (1046170,  14, True ) /* GravityStatus */
     , (1046170,  19, True ) /* Attackable */
     , (1046170,  22, True ) /* Inscribable */
     , (1046170,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046170,  21,       0) /* WeaponLength */
     , (1046170,  22,    0.45) /* DamageVariance */
     , (1046170,  29,       1) /* WeaponDefense */
     , (1046170,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046170,   1, 'Dissolving Isparian Spear') /* Name */
     , (1046170,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046170,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046170,   1, 0x0200078F) /* Setup */
     , (1046170,   3, 0x20000014) /* SoundTable */
     , (1046170,   6, 0x04000BEF) /* PaletteBase */
     , (1046170,   7, 0x1000039F) /* ClothingBase */
     , (1046170,   8, 0x060025A2) /* Icon */
     , (1046170,  22, 0x3400002B) /* PhysicsEffectTable */;

DELETE FROM `weenie` WHERE `class_Id` = 1046168;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046168, 'ace1046168-coruscatingisparianspeartailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046168,   1,          1) /* ItemType - MeleeWeapon */
     , (1046168,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046168,   5,          1) /* EncumbranceVal */
     , (1046168,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046168,  16,          1) /* ItemUseable - No */
     , (1046168,  18,          1) /* UiEffects - Magical */
     , (1046168,  19,         20) /* Value */
     , (1046168,  44,          0) /* Damage */
     , (1046168,  45,         64) /* DamageType - Electric */
     , (1046168,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046168,  47,          6) /* AttackType - Thrust, Slash */
     , (1046168,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046168,  49,         35) /* WeaponTime */
     , (1046168,  51,          1) /* CombatUse - Melee */
     , (1046168,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046168, 151,          2) /* HookType - Wall */
     , (1046168, 158,          7) /* WieldRequirements - Level */
     , (1046168, 159,          1) /* WieldSkillType */
     , (1046168, 160,        999) /* WieldDifficulty */
     , (1046168, 353,          5) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046168,  11, True ) /* IgnoreCollisions */
     , (1046168,  13, True ) /* Ethereal */
     , (1046168,  14, True ) /* GravityStatus */
     , (1046168,  19, True ) /* Attackable */
     , (1046168,  22, True ) /* Inscribable */
     , (1046168,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046168,  21,       0) /* WeaponLength */
     , (1046168,  22,    0.45) /* DamageVariance */
     , (1046168,  29,       1) /* WeaponDefense */
     , (1046168,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046168,   1, 'Coruscating Isparian Spear') /* Name */
     , (1046168,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046168,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046168,   1, 0x02000790) /* Setup */
     , (1046168,   3, 0x20000014) /* SoundTable */
     , (1046168,   6, 0x04000BEF) /* PaletteBase */
     , (1046168,   7, 0x1000039F) /* ClothingBase */
     , (1046168,   8, 0x0600259F) /* Icon */
     , (1046168,  22, 0x3400002B) /* PhysicsEffectTable */;

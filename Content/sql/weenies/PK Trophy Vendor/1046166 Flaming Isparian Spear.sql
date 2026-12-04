DELETE FROM `weenie` WHERE `class_Id` = 1046166;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046166, 'ace1046166-flamingisparianspeartailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046166,   1,          1) /* ItemType - MeleeWeapon */
     , (1046166,   3,         14) /* PaletteTemplate - Red */
     , (1046166,   5,          1) /* EncumbranceVal */
     , (1046166,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046166,  16,          1) /* ItemUseable - No */
     , (1046166,  18,          1) /* UiEffects - Magical */
     , (1046166,  19,         20) /* Value */
     , (1046166,  44,          0) /* Damage */
     , (1046166,  45,         16) /* DamageType - Fire */
     , (1046166,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046166,  47,          6) /* AttackType - Thrust, Slash */
     , (1046166,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046166,  49,         35) /* WeaponTime */
     , (1046166,  51,          1) /* CombatUse - Melee */
     , (1046166,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046166, 151,          2) /* HookType - Wall */
     , (1046166, 158,          7) /* WieldRequirements - Level */
     , (1046166, 159,          1) /* WieldSkillType */
     , (1046166, 160,        999) /* WieldDifficulty */
     , (1046166, 353,          5) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046166,  11, True ) /* IgnoreCollisions */
     , (1046166,  13, True ) /* Ethereal */
     , (1046166,  14, True ) /* GravityStatus */
     , (1046166,  19, True ) /* Attackable */
     , (1046166,  22, True ) /* Inscribable */
     , (1046166,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046166,  21,       0) /* WeaponLength */
     , (1046166,  22,    0.45) /* DamageVariance */
     , (1046166,  29,       1) /* WeaponDefense */
     , (1046166,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046166,   1, 'Flaming Isparian Spear') /* Name */
     , (1046166,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046166,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046166,   1, 0x02000791) /* Setup */
     , (1046166,   3, 0x20000014) /* SoundTable */
     , (1046166,   6, 0x04000BEF) /* PaletteBase */
     , (1046166,   7, 0x1000039F) /* ClothingBase */
     , (1046166,   8, 0x060025A3) /* Icon */
     , (1046166,  22, 0x3400002B) /* PhysicsEffectTable */;

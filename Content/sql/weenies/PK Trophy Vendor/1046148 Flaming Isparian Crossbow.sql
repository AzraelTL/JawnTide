DELETE FROM `weenie` WHERE `class_Id` = 1046148;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046148, 'ace1046148-flamingispariancrossbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046148,   1,        256) /* ItemType - MissileWeapon */
     , (1046148,   3,         14) /* PaletteTemplate - Red */
     , (1046148,   5,          1) /* EncumbranceVal */
     , (1046148,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046148,  16,          1) /* ItemUseable - No */
     , (1046148,  18,          1) /* UiEffects - Magical */
     , (1046148,  19,         20) /* Value */
     , (1046148,  44,          0) /* Damage */
     , (1046148,  45,         16) /* DamageType - Fire */
     , (1046148,  46,         32) /* DefaultCombatStyle - Crossbow */
     , (1046148,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046148,  49,         45) /* WeaponTime */
     , (1046148,  50,          2) /* AmmoType - Bolt */
     , (1046148,  51,          2) /* CombatUse - Missile */
     , (1046148,  52,          2) /* ParentLocation - LeftHand */
     , (1046148,  53,          3) /* PlacementPosition - LeftHand */
     , (1046148,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046148, 151,          2) /* HookType - Wall */
     , (1046148, 158,          7) /* WieldRequirements - Level */
     , (1046148, 159,          1) /* WieldSkillType */
     , (1046148, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046148,  11, True ) /* IgnoreCollisions */
     , (1046148,  13, True ) /* Ethereal */
     , (1046148,  14, True ) /* GravityStatus */
     , (1046148,  19, True ) /* Attackable */
     , (1046148,  22, True ) /* Inscribable */
     , (1046148,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046148,  21,       0) /* WeaponLength */
     , (1046148,  22,       0) /* DamageVariance */
     , (1046148,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046148,   1, 'Flaming Isparian Crossbow') /* Name */
     , (1046148,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046148,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046148,   1, 0x02000D0E) /* Setup */
     , (1046148,   3, 0x20000014) /* SoundTable */
     , (1046148,   6, 0x04000BEF) /* PaletteBase */
     , (1046148,   7, 0x100003AC) /* ClothingBase */
     , (1046148,   8, 0x06002602) /* Icon */
     , (1046148,  22, 0x3400002B) /* PhysicsEffectTable */;

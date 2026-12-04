DELETE FROM `weenie` WHERE `class_Id` = 1046150;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046150, 'ace1046150-coruscatingispariancrossbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046150,   1,        256) /* ItemType - MissileWeapon */
     , (1046150,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046150,   5,          1) /* EncumbranceVal */
     , (1046150,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046150,  16,          1) /* ItemUseable - No */
     , (1046150,  18,          1) /* UiEffects - Magical */
     , (1046150,  19,         20) /* Value */
     , (1046150,  44,          0) /* Damage */
     , (1046150,  45,         64) /* DamageType - Electric */
     , (1046150,  46,         32) /* DefaultCombatStyle - Crossbow */
     , (1046150,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046150,  49,         45) /* WeaponTime */
     , (1046150,  50,          2) /* AmmoType - Bolt */
     , (1046150,  51,          2) /* CombatUse - Missile */
     , (1046150,  52,          2) /* ParentLocation - LeftHand */
     , (1046150,  53,          3) /* PlacementPosition - LeftHand */
     , (1046150,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046150, 151,          2) /* HookType - Wall */
     , (1046150, 158,          7) /* WieldRequirements - Level */
     , (1046150, 159,          1) /* WieldSkillType */
     , (1046150, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046150,  11, True ) /* IgnoreCollisions */
     , (1046150,  13, True ) /* Ethereal */
     , (1046150,  14, True ) /* GravityStatus */
     , (1046150,  19, True ) /* Attackable */
     , (1046150,  22, True ) /* Inscribable */
     , (1046150,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046150,  21,       0) /* WeaponLength */
     , (1046150,  22,       0) /* DamageVariance */
     , (1046150,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046150,   1, 'Coruscating Isparian Crossbow') /* Name */
     , (1046150,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046150,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046150,   1, 0x02000D0C) /* Setup */
     , (1046150,   3, 0x20000014) /* SoundTable */
     , (1046150,   6, 0x04000BEF) /* PaletteBase */
     , (1046150,   7, 0x100003AC) /* ClothingBase */
     , (1046150,   8, 0x060025FE) /* Icon */
     , (1046150,  22, 0x3400002B) /* PhysicsEffectTable */;

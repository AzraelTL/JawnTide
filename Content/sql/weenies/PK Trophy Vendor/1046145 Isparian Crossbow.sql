DELETE FROM `weenie` WHERE `class_Id` = 1046145;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046145, 'ace1046145-ispariancrossbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046145,   1,        256) /* ItemType - MissileWeapon */
     , (1046145,   5,          1) /* EncumbranceVal */
     , (1046145,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046145,  16,          1) /* ItemUseable - No */
     , (1046145,  18,          1) /* UiEffects - Magical */
     , (1046145,  19,         20) /* Value */
     , (1046145,  44,          0) /* Damage */
     , (1046145,  46,         32) /* DefaultCombatStyle - Crossbow */
     , (1046145,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046145,  49,         40) /* WeaponTime */
     , (1046145,  50,          2) /* AmmoType - Bolt */
     , (1046145,  51,          2) /* CombatUse - Missile */
     , (1046145,  52,          2) /* ParentLocation - LeftHand */
     , (1046145,  53,          3) /* PlacementPosition - LeftHand */
     , (1046145,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046145, 151,          2) /* HookType - Wall */
     , (1046145, 158,          7) /* WieldRequirements - Level */
     , (1046145, 159,          1) /* WieldSkillType */
     , (1046145, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046145,  11, True ) /* IgnoreCollisions */
     , (1046145,  13, True ) /* Ethereal */
     , (1046145,  14, True ) /* GravityStatus */
     , (1046145,  19, True ) /* Attackable */
     , (1046145,  22, True ) /* Inscribable */
     , (1046145,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046145,  21,       0) /* WeaponLength */
     , (1046145,  22,       0) /* DamageVariance */
     , (1046145,  29,       1) /* WeaponDefense */
     , (1046145,  39,    1.25) /* DefaultScale */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046145,   1, 'Isparian Crossbow') /* Name */
     , (1046145,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046145,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046145,   1, 0x02000CE2) /* Setup */
     , (1046145,   3, 0x20000014) /* SoundTable */
     , (1046145,   6, 0x04000BEF) /* PaletteBase */
     , (1046145,   8, 0x060025FC) /* Icon */
     , (1046145,  22, 0x3400002B) /* PhysicsEffectTable */;

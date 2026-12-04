DELETE FROM `weenie` WHERE `class_Id` = 1046146;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046146, 'ace1046146-chillingispariancrossbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046146,   1,        256) /* ItemType - MissileWeapon */
     , (1046146,   3,          2) /* PaletteTemplate - Blue */
     , (1046146,   5,          1) /* EncumbranceVal */
     , (1046146,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046146,  16,          1) /* ItemUseable - No */
     , (1046146,  18,          1) /* UiEffects - Magical */
     , (1046146,  19,         20) /* Value */
     , (1046146,  44,          0) /* Damage */
     , (1046146,  45,          8) /* DamageType - Cold */
     , (1046146,  46,         32) /* DefaultCombatStyle - Crossbow */
     , (1046146,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046146,  49,         45) /* WeaponTime */
     , (1046146,  50,          2) /* AmmoType - Bolt */
     , (1046146,  51,          2) /* CombatUse - Missile */
     , (1046146,  52,          2) /* ParentLocation - LeftHand */
     , (1046146,  53,          3) /* PlacementPosition - LeftHand */
     , (1046146,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046146, 151,          2) /* HookType - Wall */
     , (1046146, 158,          7) /* WieldRequirements - Level */
     , (1046146, 159,          1) /* WieldSkillType */
     , (1046146, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046146,  11, True ) /* IgnoreCollisions */
     , (1046146,  13, True ) /* Ethereal */
     , (1046146,  14, True ) /* GravityStatus */
     , (1046146,  19, True ) /* Attackable */
     , (1046146,  22, True ) /* Inscribable */
     , (1046146,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046146,  21,       0) /* WeaponLength */
     , (1046146,  22,       0) /* DamageVariance */
     , (1046146,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046146,   1, 'Chilling Isparian Crossbow') /* Name */
     , (1046146,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046146,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046146,   1, 0x02000D07) /* Setup */
     , (1046146,   3, 0x20000014) /* SoundTable */
     , (1046146,   6, 0x04000BEF) /* PaletteBase */
     , (1046146,   7, 0x100003AC) /* ClothingBase */
     , (1046146,   8, 0x060025FB) /* Icon */
     , (1046146,  22, 0x3400002B) /* PhysicsEffectTable */;

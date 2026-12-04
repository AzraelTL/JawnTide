DELETE FROM `weenie` WHERE `class_Id` = 1046152;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046152, 'ace1046152-dissolvingispariancrossbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046152,   1,        256) /* ItemType - MissileWeapon */
     , (1046152,   3,          8) /* PaletteTemplate - Green */
     , (1046152,   5,          1) /* EncumbranceVal */
     , (1046152,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046152,  16,          1) /* ItemUseable - No */
     , (1046152,  18,          1) /* UiEffects - Magical */
     , (1046152,  19,         20) /* Value */
     , (1046152,  44,          0) /* Damage */
     , (1046152,  45,         32) /* DamageType - Acid */
     , (1046152,  46,         32) /* DefaultCombatStyle - Crossbow */
     , (1046152,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046152,  49,         45) /* WeaponTime */
     , (1046152,  50,          2) /* AmmoType - Bolt */
     , (1046152,  51,          2) /* CombatUse - Missile */
     , (1046152,  52,          2) /* ParentLocation - LeftHand */
     , (1046152,  53,          3) /* PlacementPosition - LeftHand */
     , (1046152,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046152, 151,          2) /* HookType - Wall */
     , (1046152, 158,          7) /* WieldRequirements - Level */
     , (1046152, 159,          1) /* WieldSkillType */
     , (1046152, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046152,  11, True ) /* IgnoreCollisions */
     , (1046152,  13, True ) /* Ethereal */
     , (1046152,  14, True ) /* GravityStatus */
     , (1046152,  19, True ) /* Attackable */
     , (1046152,  22, True ) /* Inscribable */
     , (1046152,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046152,  21,       0) /* WeaponLength */
     , (1046152,  22,       0) /* DamageVariance */
     , (1046152,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046152,   1, 'Dissolving Isparian Crossbow') /* Name */
     , (1046152,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046152,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046152,   1, 0x02000D09) /* Setup */
     , (1046152,   3, 0x20000014) /* SoundTable */
     , (1046152,   6, 0x04000BEF) /* PaletteBase */
     , (1046152,   7, 0x100003AC) /* ClothingBase */
     , (1046152,   8, 0x06002601) /* Icon */
     , (1046152,  22, 0x3400002B) /* PhysicsEffectTable */;

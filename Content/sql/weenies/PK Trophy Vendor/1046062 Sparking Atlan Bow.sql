DELETE FROM `weenie` WHERE `class_Id` = 1046062;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046062, 'ace1046062-sparkingatlanbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046062,   1,        256) /* ItemType - MissileWeapon */
     , (1046062,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046062,   5,          1) /* EncumbranceVal */
     , (1046062,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046062,  16,          1) /* ItemUseable - No */
     , (1046062,  18,          1) /* UiEffects - Magical */
     , (1046062,  19,         20) /* Value */
     , (1046062,  44,          0) /* Damage */
     , (1046062,  45,         64) /* DamageType - Electric */
     , (1046062,  46,         16) /* DefaultCombatStyle - Bow */
     , (1046062,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046062,  49,         45) /* WeaponTime */
     , (1046062,  50,          1) /* AmmoType - Arrow */
     , (1046062,  51,          2) /* CombatUse - Missile */
     , (1046062,  52,          2) /* ParentLocation - LeftHand */
     , (1046062,  53,          3) /* PlacementPosition - LeftHand */
     , (1046062,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046062, 151,          2) /* HookType - Wall */
     , (1046062, 158,          7) /* WieldRequirements - Level */
     , (1046062, 159,          1) /* WieldSkillType */
     , (1046062, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046062,  11, True ) /* IgnoreCollisions */
     , (1046062,  13, True ) /* Ethereal */
     , (1046062,  14, True ) /* GravityStatus */
     , (1046062,  19, True ) /* Attackable */
     , (1046062,  22, True ) /* Inscribable */
     , (1046062,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046062,  12,       0) /* Shade */
     , (1046062,  29,       1) /* WeaponDefense */
     , (1046062,  39,     1.1) /* DefaultScale */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046062,   1, 'Sparking Atlan Bow') /* Name */
     , (1046062,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046062,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046062,   1, 0x02000CFD) /* Setup */
     , (1046062,   3, 0x20000014) /* SoundTable */
     , (1046062,   6, 0x04000BEF) /* PaletteBase */
     , (1046062,   7, 0x1000083A) /* ClothingBase */
     , (1046062,   8, 0x060025F4) /* Icon */
     , (1046062,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046062,  52, 0x060011CB) /* IconUnderlay */;

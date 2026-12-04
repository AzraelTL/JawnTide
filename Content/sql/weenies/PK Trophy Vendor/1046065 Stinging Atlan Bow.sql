DELETE FROM `weenie` WHERE `class_Id` = 1046065;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046065, 'ace1046065-stingingatlanbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046065,   1,        256) /* ItemType - MissileWeapon */
     , (1046065,   3,          8) /* PaletteTemplate - Green */
     , (1046065,   5,          1) /* EncumbranceVal */
     , (1046065,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046065,  16,          1) /* ItemUseable - No */
     , (1046065,  18,          1) /* UiEffects - Magical */
     , (1046065,  19,         20) /* Value */
     , (1046065,  44,          0) /* Damage */
     , (1046065,  45,         32) /* DamageType - Acid */
     , (1046065,  46,         16) /* DefaultCombatStyle - Bow */
     , (1046065,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046065,  49,         45) /* WeaponTime */
     , (1046065,  50,          1) /* AmmoType - Arrow */
     , (1046065,  51,          2) /* CombatUse - Missile */
     , (1046065,  52,          2) /* ParentLocation - LeftHand */
     , (1046065,  53,          3) /* PlacementPosition - LeftHand */
     , (1046065,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046065, 151,          2) /* HookType - Wall */
     , (1046065, 158,          7) /* WieldRequirements - Level */
     , (1046065, 159,          1) /* WieldSkillType */
     , (1046065, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046065,  11, True ) /* IgnoreCollisions */
     , (1046065,  13, True ) /* Ethereal */
     , (1046065,  14, True ) /* GravityStatus */
     , (1046065,  19, True ) /* Attackable */
     , (1046065,  22, True ) /* Inscribable */
     , (1046065,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046065,  12,       0) /* Shade */
     , (1046065,  29,       1) /* WeaponDefense */
     , (1046065,  39,     1.1) /* DefaultScale */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046065,   1, 'Stinging Atlan Bow') /* Name */
     , (1046065,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046065,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046065,   1, 0x02000CFA) /* Setup */
     , (1046065,   3, 0x20000014) /* SoundTable */
     , (1046065,   6, 0x04000BEF) /* PaletteBase */
     , (1046065,   7, 0x1000083A) /* ClothingBase */
     , (1046065,   8, 0x060025F7) /* Icon */
     , (1046065,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046065,  52, 0x060011CB) /* IconUnderlay */;

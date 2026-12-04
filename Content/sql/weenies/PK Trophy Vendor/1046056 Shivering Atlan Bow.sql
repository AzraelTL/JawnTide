DELETE FROM `weenie` WHERE `class_Id` = 1046056;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046056, 'ace1046056-shiveringatlanbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046056,   1,        256) /* ItemType - MissileWeapon */
     , (1046056,   3,          2) /* PaletteTemplate - Blue */
     , (1046056,   5,          1) /* EncumbranceVal */
     , (1046056,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046056,  16,          1) /* ItemUseable - No */
     , (1046056,  18,          1) /* UiEffects - Magical */
     , (1046056,  19,         20) /* Value */
     , (1046056,  44,          0) /* Damage */
     , (1046056,  45,          8) /* DamageType - Cold */
     , (1046056,  46,         16) /* DefaultCombatStyle - Bow */
     , (1046056,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046056,  49,         45) /* WeaponTime */
     , (1046056,  50,          1) /* AmmoType - Arrow */
     , (1046056,  51,          2) /* CombatUse - Missile */
     , (1046056,  52,          2) /* ParentLocation - LeftHand */
     , (1046056,  53,          3) /* PlacementPosition - LeftHand */
     , (1046056,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046056, 151,          2) /* HookType - Wall */
     , (1046056, 158,          7) /* WieldRequirements - Level */
     , (1046056, 159,          1) /* WieldSkillType */
     , (1046056, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046056,  11, True ) /* IgnoreCollisions */
     , (1046056,  13, True ) /* Ethereal */
     , (1046056,  14, True ) /* GravityStatus */
     , (1046056,  19, True ) /* Attackable */
     , (1046056,  22, True ) /* Inscribable */
     , (1046056,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046056,  12,       0) /* Shade */
     , (1046056,  29,       1) /* WeaponDefense */
     , (1046056,  39,     1.1) /* DefaultScale */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046056,   1, 'Shivering Atlan Bow') /* Name */
     , (1046056,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046056,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046056,   1, 0x02000CF8) /* Setup */
     , (1046056,   3, 0x20000014) /* SoundTable */
     , (1046056,   6, 0x04000BEF) /* PaletteBase */
     , (1046056,   7, 0x1000083A) /* ClothingBase */
     , (1046056,   8, 0x060025F1) /* Icon */
     , (1046056,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046056,  52, 0x060011CB) /* IconUnderlay */;

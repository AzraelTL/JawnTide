DELETE FROM `weenie` WHERE `class_Id` = 1046139;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046139, 'ace1046139-atlanbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046139,   1,        256) /* ItemType - MissileWeapon */
     , (1046139,   3,         39) /* PaletteTemplate - Black */
     , (1046139,   5,          1) /* EncumbranceVal */
     , (1046139,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046139,  16,          1) /* ItemUseable - No */
     , (1046139,  19,         20) /* Value */
     , (1046139,  44,          0) /* Damage */
     , (1046139,  46,         16) /* DefaultCombatStyle - Bow */
     , (1046139,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046139,  49,         40) /* WeaponTime */
     , (1046139,  50,          1) /* AmmoType - Arrow */
     , (1046139,  51,          2) /* CombatUse - Missile */
     , (1046139,  52,          2) /* ParentLocation - LeftHand */
     , (1046139,  53,          3) /* PlacementPosition - LeftHand */
     , (1046139,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046139, 151,          2) /* HookType - Wall */
     , (1046139, 158,          7) /* WieldRequirements - Level */
     , (1046139, 159,          1) /* WieldSkillType */
     , (1046139, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046139,  11, True ) /* IgnoreCollisions */
     , (1046139,  13, True ) /* Ethereal */
     , (1046139,  14, True ) /* GravityStatus */
     , (1046139,  19, True ) /* Attackable */
     , (1046139,  22, True ) /* Inscribable */
     , (1046139,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046139,  12,       0) /* Shade */
     , (1046139,  21,       0) /* WeaponLength */
     , (1046139,  22,       0) /* DamageVariance */
     , (1046139,  29,       1) /* WeaponDefense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046139,   1, 'Atlan Bow') /* Name */
     , (1046139,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046139,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046139,   1, 0x02000CE1) /* Setup */
     , (1046139,   3, 0x20000014) /* SoundTable */
     , (1046139,   6, 0x04000BEF) /* PaletteBase */
     , (1046139,   7, 0x100003AA) /* ClothingBase */
     , (1046139,   8, 0x060025F2) /* Icon */
     , (1046139,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046139,  52, 0x060011CB) /* IconUnderlay */;

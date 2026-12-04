DELETE FROM `weenie` WHERE `class_Id` = 1046037;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046037, 'ace1046037-atlanaxetailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046037,   1,          1) /* ItemType - MeleeWeapon */
     , (1046037,   3,         39) /* PaletteTemplate - Black */
     , (1046037,   5,          1) /* EncumbranceVal */
     , (1046037,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046037,  16,          1) /* ItemUseable - No */
     , (1046037,  19,         20) /* Value */
     , (1046037,  44,          0) /* Damage */
     , (1046037,  45,          1) /* DamageType - Slash */
     , (1046037,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046037,  47,          4) /* AttackType - Slash */
     , (1046037,  48,         46) /* WeaponSkill - FinesseWeapons */
     , (1046037,  49,         55) /* WeaponTime */
     , (1046037,  51,          1) /* CombatUse - Melee */
     , (1046037,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046037, 151,          2) /* HookType - Wall */
     , (1046037, 158,          7) /* WieldRequirements - Level */
     , (1046037, 159,          1) /* WieldSkillType */
     , (1046037, 160,        999) /* WieldDifficulty */
     , (1046037, 353,          3) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046037,  11, True ) /* IgnoreCollisions */
     , (1046037,  13, True ) /* Ethereal */
     , (1046037,  14, True ) /* GravityStatus */
     , (1046037,  19, True ) /* Attackable */
     , (1046037,  22, True ) /* Inscribable */
     , (1046037,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046037,  12,       0) /* Shade */
     , (1046037,  22,    0.45) /* DamageVariance */
     , (1046037,  29,       1) /* WeaponDefense */
     , (1046037,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046037,   1, 'Atlan Axe') /* Name */
     , (1046037,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046037,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046037,   1, 0x02000720) /* Setup */
     , (1046037,   3, 0x20000014) /* SoundTable */
     , (1046037,   6, 0x04000BEF) /* PaletteBase */
     , (1046037,   7, 0x100001A3) /* ClothingBase */
     , (1046037,   8, 0x06001C2D) /* Icon */
     , (1046037,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046037,  52, 0x060011CB) /* IconUnderlay */;

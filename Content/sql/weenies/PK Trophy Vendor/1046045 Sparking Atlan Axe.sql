DELETE FROM `weenie` WHERE `class_Id` = 1046045;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046045, 'ace1046045-sparkingatlanaxetailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046045,   1,          1) /* ItemType - MeleeWeapon */
     , (1046045,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046045,   5,          1) /* EncumbranceVal */
     , (1046045,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046045,  16,          1) /* ItemUseable - No */
     , (1046045,  18,          1) /* UiEffects - Magical */
     , (1046045,  19,         20) /* Value */
     , (1046045,  44,          0) /* Damage */
     , (1046045,  45,         64) /* DamageType - Electric */
     , (1046045,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046045,  47,          4) /* AttackType - Slash */
     , (1046045,  48,         46) /* WeaponSkill - FinesseWeapons */
     , (1046045,  49,         55) /* WeaponTime */
     , (1046045,  51,          1) /* CombatUse - Melee */
     , (1046045,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046045, 151,          2) /* HookType - Wall */
     , (1046045, 158,          7) /* WieldRequirements - Level */
     , (1046045, 159,          1) /* WieldSkillType */
     , (1046045, 160,        999) /* WieldDifficulty */
     , (1046045, 353,          3) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046045,  11, True ) /* IgnoreCollisions */
     , (1046045,  13, True ) /* Ethereal */
     , (1046045,  14, True ) /* GravityStatus */
     , (1046045,  19, True ) /* Attackable */
     , (1046045,  22, True ) /* Inscribable */
     , (1046045,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046045,  22,    0.45) /* DamageVariance */
     , (1046045,  29,       1) /* WeaponDefense */
     , (1046045,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046045,   1, 'Sparking Atlan Axe') /* Name */
     , (1046045,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046045,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046045,   1, 0x02000780) /* Setup */
     , (1046045,   3, 0x20000014) /* SoundTable */
     , (1046045,   6, 0x04000BEF) /* PaletteBase */
     , (1046045,   7, 0x100001DB) /* ClothingBase */
     , (1046045,   8, 0x06001C2F) /* Icon */
     , (1046045,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046045,  52, 0x060011CB) /* IconUnderlay */;

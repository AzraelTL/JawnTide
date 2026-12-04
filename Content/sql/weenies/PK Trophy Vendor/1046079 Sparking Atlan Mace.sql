DELETE FROM `weenie` WHERE `class_Id` = 1046079;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046079, 'ace1046079-sparkingatlanmacetailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046079,   1,          1) /* ItemType - MeleeWeapon */
     , (1046079,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046079,   5,          1) /* EncumbranceVal */
     , (1046079,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046079,  16,          1) /* ItemUseable - No */
     , (1046079,  18,          1) /* UiEffects - Magical */
     , (1046079,  19,         20) /* Value */
     , (1046079,  44,          0) /* Damage */
     , (1046079,  45,         64) /* DamageType - Electric */
     , (1046079,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046079,  47,          4) /* AttackType - Slash */
     , (1046079,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046079,  49,         35) /* WeaponTime */
     , (1046079,  51,          1) /* CombatUse - Melee */
     , (1046079,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046079, 151,          2) /* HookType - Wall */
     , (1046079, 158,          7) /* WieldRequirements - Level */
     , (1046079, 159,          1) /* WieldSkillType */
     , (1046079, 160,        999) /* WieldDifficulty */
     , (1046079, 353,          4) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046079,  11, True ) /* IgnoreCollisions */
     , (1046079,  13, True ) /* Ethereal */
     , (1046079,  14, True ) /* GravityStatus */
     , (1046079,  19, True ) /* Attackable */
     , (1046079,  22, True ) /* Inscribable */
     , (1046079,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046079,  22,    0.45) /* DamageVariance */
     , (1046079,  29,       1) /* WeaponDefense */
     , (1046079,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046079,   1, 'Sparking Atlan Mace') /* Name */
     , (1046079,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046079,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046079,   1, 0x0200078C) /* Setup */
     , (1046079,   3, 0x20000014) /* SoundTable */
     , (1046079,   6, 0x04000BEF) /* PaletteBase */
     , (1046079,   7, 0x100001E7) /* ClothingBase */
     , (1046079,   8, 0x06001C4D) /* Icon */
     , (1046079,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046079,  52, 0x060011CB) /* IconUnderlay */;

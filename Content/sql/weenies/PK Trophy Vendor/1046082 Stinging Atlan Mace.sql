DELETE FROM `weenie` WHERE `class_Id` = 1046082;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046082, 'ace1046082-stingingatlanmacetailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046082,   1,          1) /* ItemType - MeleeWeapon */
     , (1046082,   3,          8) /* PaletteTemplate - Green */
     , (1046082,   5,          1) /* EncumbranceVal */
     , (1046082,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046082,  16,          1) /* ItemUseable - No */
     , (1046082,  18,          1) /* UiEffects - Magical */
     , (1046082,  19,         20) /* Value */
     , (1046082,  44,          0) /* Damage */
     , (1046082,  45,         32) /* DamageType - Acid */
     , (1046082,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046082,  47,          4) /* AttackType - Slash */
     , (1046082,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046082,  49,         35) /* WeaponTime */
     , (1046082,  51,          1) /* CombatUse - Melee */
     , (1046082,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046082, 151,          2) /* HookType - Wall */
     , (1046082, 158,          7) /* WieldRequirements - Level */
     , (1046082, 159,          1) /* WieldSkillType */
     , (1046082, 160,        999) /* WieldDifficulty */
     , (1046082, 353,          4) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046082,  11, True ) /* IgnoreCollisions */
     , (1046082,  13, True ) /* Ethereal */
     , (1046082,  14, True ) /* GravityStatus */
     , (1046082,  19, True ) /* Attackable */
     , (1046082,  22, True ) /* Inscribable */
     , (1046082,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046082,  22,    0.45) /* DamageVariance */
     , (1046082,  29,       1) /* WeaponDefense */
     , (1046082,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046082,   1, 'Stinging Atlan Mace') /* Name */
     , (1046082,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046082,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046082,   1, 0x0200078B) /* Setup */
     , (1046082,   3, 0x20000014) /* SoundTable */
     , (1046082,   6, 0x04000BEF) /* PaletteBase */
     , (1046082,   7, 0x100001E6) /* ClothingBase */
     , (1046082,   8, 0x06001C50) /* Icon */
     , (1046082,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046082,  52, 0x060011CB) /* IconUnderlay */;

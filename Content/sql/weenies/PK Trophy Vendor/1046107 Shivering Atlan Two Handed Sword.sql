DELETE FROM `weenie` WHERE `class_Id` = 1046107;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046107, 'ace1046107-shiveringatlantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046107,   1,          1) /* ItemType - MeleeWeapon */
     , (1046107,   3,          2) /* PaletteTemplate - Blue */
     , (1046107,   5,          1) /* EncumbranceVal */
     , (1046107,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046107,  16,          1) /* ItemUseable - No */
     , (1046107,  18,          1) /* UiEffects - Magical */
     , (1046107,  19,         20) /* Value */
     , (1046107,  44,          0) /* Damage */
     , (1046107,  45,          8) /* DamageType - Cold */
     , (1046107,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046107,  47,          4) /* AttackType - Slash */
     , (1046107,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046107,  49,         50) /* WeaponTime */
     , (1046107,  51,          5) /* CombatUse - TwoHanded */
     , (1046107,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046107, 151,          2) /* HookType - Wall */
     , (1046107, 158,          7) /* WieldRequirements - Level */
     , (1046107, 159,          1) /* WieldSkillType */
     , (1046107, 160,        999) /* WieldDifficulty */
     , (1046107, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046107,  11, True ) /* IgnoreCollisions */
     , (1046107,  13, True ) /* Ethereal */
     , (1046107,  14, True ) /* GravityStatus */
     , (1046107,  19, True ) /* Attackable */
     , (1046107,  22, True ) /* Inscribable */
     , (1046107,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046107,  21,       1) /* WeaponLength */
     , (1046107,  22,    0.29) /* DamageVariance */
     , (1046107,  29,       1) /* WeaponDefense */
     , (1046107,  39,    1.25) /* DefaultScale */
     , (1046107,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046107,   1, 'Shivering Atlan Two Handed Sword') /* Name */
     , (1046107,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046107,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046107,   1, 0x020007A1) /* Setup */
     , (1046107,   3, 0x20000014) /* SoundTable */
     , (1046107,   6, 0x04000BEF) /* PaletteBase */
     , (1046107,   7, 0x100001FC) /* ClothingBase */
     , (1046107,   8, 0x060073CA) /* Icon */
     , (1046107,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046107,  52, 0x060011CB) /* IconUnderlay */;

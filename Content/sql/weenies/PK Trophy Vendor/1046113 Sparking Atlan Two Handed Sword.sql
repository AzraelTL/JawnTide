DELETE FROM `weenie` WHERE `class_Id` = 1046113;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046113, 'ace1046113-sparkingatlantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046113,   1,          1) /* ItemType - MeleeWeapon */
     , (1046113,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046113,   5,          1) /* EncumbranceVal */
     , (1046113,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046113,  16,          1) /* ItemUseable - No */
     , (1046113,  18,          1) /* UiEffects - Magical */
     , (1046113,  19,         20) /* Value */
     , (1046113,  44,          0) /* Damage */
     , (1046113,  45,         64) /* DamageType - Electric */
     , (1046113,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046113,  47,          4) /* AttackType - Slash */
     , (1046113,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046113,  49,         50) /* WeaponTime */
     , (1046113,  51,          5) /* CombatUse - TwoHanded */
     , (1046113,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046113, 151,          2) /* HookType - Wall */
     , (1046113, 158,          7) /* WieldRequirements - Level */
     , (1046113, 159,          1) /* WieldSkillType */
     , (1046113, 160,        999) /* WieldDifficulty */
     , (1046113, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046113,  11, True ) /* IgnoreCollisions */
     , (1046113,  13, True ) /* Ethereal */
     , (1046113,  14, True ) /* GravityStatus */
     , (1046113,  19, True ) /* Attackable */
     , (1046113,  22, True ) /* Inscribable */
     , (1046113,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046113,  21,       1) /* WeaponLength */
     , (1046113,  22,    0.29) /* DamageVariance */
     , (1046113,  29,       1) /* WeaponDefense */
     , (1046113,  39,    1.25) /* DefaultScale */
     , (1046113,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046113,   1, 'Sparking Atlan Two Handed Sword') /* Name */
     , (1046113,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046113,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046113,   1, 0x02000798) /* Setup */
     , (1046113,   3, 0x20000014) /* SoundTable */
     , (1046113,   6, 0x04000BEF) /* PaletteBase */
     , (1046113,   7, 0x100001F3) /* ClothingBase */
     , (1046113,   8, 0x060073CC) /* Icon */
     , (1046113,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046113,  52, 0x060011CB) /* IconUnderlay */;

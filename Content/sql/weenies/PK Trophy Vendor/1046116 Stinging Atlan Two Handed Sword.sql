DELETE FROM `weenie` WHERE `class_Id` = 1046116;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046116, 'ace1046116-stingingatlantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046116,   1,          1) /* ItemType - MeleeWeapon */
     , (1046116,   3,          8) /* PaletteTemplate - Green */
     , (1046116,   5,          1) /* EncumbranceVal */
     , (1046116,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046116,  16,          1) /* ItemUseable - No */
     , (1046116,  18,          1) /* UiEffects - Magical */
     , (1046116,  19,         20) /* Value */
     , (1046116,  44,          0) /* Damage */
     , (1046116,  45,         32) /* DamageType - Acid */
     , (1046116,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046116,  47,          4) /* AttackType - Slash */
     , (1046116,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046116,  49,         50) /* WeaponTime */
     , (1046116,  51,          5) /* CombatUse - TwoHanded */
     , (1046116,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046116, 151,          2) /* HookType - Wall */
     , (1046116, 158,          7) /* WieldRequirements - Level */
     , (1046116, 159,          1) /* WieldSkillType */
     , (1046116, 160,        999) /* WieldDifficulty */
     , (1046116, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046116,  11, True ) /* IgnoreCollisions */
     , (1046116,  13, True ) /* Ethereal */
     , (1046116,  14, True ) /* GravityStatus */
     , (1046116,  19, True ) /* Attackable */
     , (1046116,  22, True ) /* Inscribable */
     , (1046116,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046116,  12,       0) /* Shade */
     , (1046116,  21,       1) /* WeaponLength */
     , (1046116,  22,    0.29) /* DamageVariance */
     , (1046116,  29,       1) /* WeaponDefense */
     , (1046116,  39,    1.25) /* DefaultScale */
     , (1046116,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046116,   1, 'Stinging Atlan Two Handed Sword') /* Name */
     , (1046116,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046116,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046116,   1, 0x02000797) /* Setup */
     , (1046116,   3, 0x20000014) /* SoundTable */
     , (1046116,   6, 0x04000BEF) /* PaletteBase */
     , (1046116,   7, 0x100001F2) /* ClothingBase */
     , (1046116,   8, 0x060073CD) /* Icon */
     , (1046116,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046116,  52, 0x060011CB) /* IconUnderlay */;

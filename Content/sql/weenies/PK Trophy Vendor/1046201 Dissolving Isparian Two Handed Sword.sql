DELETE FROM `weenie` WHERE `class_Id` = 1046201;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046201, 'ace1046201-dissolvingispariantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046201,   1,          1) /* ItemType - MeleeWeapon */
     , (1046201,   3,          8) /* PaletteTemplate - Green */
     , (1046201,   5,          1) /* EncumbranceVal */
     , (1046201,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046201,  16,          1) /* ItemUseable - No */
     , (1046201,  18,          1) /* UiEffects - Magical */
     , (1046201,  19,         20) /* Value */
     , (1046201,  44,          0) /* Damage */
     , (1046201,  45,         32) /* DamageType - Acid */
     , (1046201,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046201,  47,          4) /* AttackType - Slash */
     , (1046201,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046201,  49,         50) /* WeaponTime */
     , (1046201,  51,          1) /* CombatUse - Melee */
     , (1046201,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046201, 151,          2) /* HookType - Wall */
     , (1046201, 158,          7) /* WieldRequirements - Level */
     , (1046201, 159,          1) /* WieldSkillType */
     , (1046201, 160,        999) /* WieldDifficulty */
     , (1046201, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046201,  11, True ) /* IgnoreCollisions */
     , (1046201,  13, True ) /* Ethereal */
     , (1046201,  14, True ) /* GravityStatus */
     , (1046201,  19, True ) /* Attackable */
     , (1046201,  22, True ) /* Inscribable */
     , (1046201,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046201,  21,       1) /* WeaponLength */
     , (1046201,  22,    0.29) /* DamageVariance */
     , (1046201,  29,       1) /* WeaponDefense */
     , (1046201,  39,    1.15) /* DefaultScale */
     , (1046201,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046201,   1, 'Dissolving Isparian Two Handed Sword') /* Name */
     , (1046201,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046201,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046201,   1, 0x02000797) /* Setup */
     , (1046201,   3, 0x20000014) /* SoundTable */
     , (1046201,   6, 0x04000BEF) /* PaletteBase */
     , (1046201,   7, 0x100003A1) /* ClothingBase */
     , (1046201,   8, 0x060073D1) /* Icon */
     , (1046201,  22, 0x3400002B) /* PhysicsEffectTable */;

DELETE FROM `weenie` WHERE `class_Id` = 1046195;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046195, 'ace1046195-chillingispariantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046195,   1,          1) /* ItemType - MeleeWeapon */
     , (1046195,   3,          2) /* PaletteTemplate - Blue */
     , (1046195,   5,          1) /* EncumbranceVal */
     , (1046195,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046195,  16,          1) /* ItemUseable - No */
     , (1046195,  18,          1) /* UiEffects - Magical */
     , (1046195,  19,         20) /* Value */
     , (1046195,  44,          0) /* Damage */
     , (1046195,  45,          8) /* DamageType - Cold */
     , (1046195,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046195,  47,          4) /* AttackType - Slash */
     , (1046195,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046195,  49,         50) /* WeaponTime */
     , (1046195,  51,          1) /* CombatUse - Melee */
     , (1046195,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046195, 151,          2) /* HookType - Wall */
     , (1046195, 158,          7) /* WieldRequirements - Level */
     , (1046195, 159,          1) /* WieldSkillType */
     , (1046195, 160,        999) /* WieldDifficulty */
     , (1046195, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046195,  11, True ) /* IgnoreCollisions */
     , (1046195,  13, True ) /* Ethereal */
     , (1046195,  14, True ) /* GravityStatus */
     , (1046195,  19, True ) /* Attackable */
     , (1046195,  22, True ) /* Inscribable */
     , (1046195,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046195,  21,       1) /* WeaponLength */
     , (1046195,  22,    0.29) /* DamageVariance */
     , (1046195,  29,       1) /* WeaponDefense */
     , (1046195,  39,    1.15) /* DefaultScale */
     , (1046195,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046195,   1, 'Chilling Isparian Two Handed Sword') /* Name */
     , (1046195,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046195,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046195,   1, 0x020007A1) /* Setup */
     , (1046195,   3, 0x20000014) /* SoundTable */
     , (1046195,   6, 0x04000BEF) /* PaletteBase */
     , (1046195,   7, 0x100003A1) /* ClothingBase */
     , (1046195,   8, 0x060073CA) /* Icon */
     , (1046195,  22, 0x3400002B) /* PhysicsEffectTable */;

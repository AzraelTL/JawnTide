DELETE FROM `weenie` WHERE `class_Id` = 1046197;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046197, 'ace1046197-flamingispariantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046197,   1,          1) /* ItemType - MeleeWeapon */
     , (1046197,   3,         14) /* PaletteTemplate - Red */
     , (1046197,   5,          1) /* EncumbranceVal */
     , (1046197,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046197,  16,          1) /* ItemUseable - No */
     , (1046197,  18,          1) /* UiEffects - Magical */
     , (1046197,  19,         20) /* Value */
     , (1046197,  44,          0) /* Damage */
     , (1046197,  45,         16) /* DamageType - Fire */
     , (1046197,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046197,  47,          4) /* AttackType - Slash */
     , (1046197,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046197,  49,         50) /* WeaponTime */
     , (1046197,  51,          1) /* CombatUse - Melee */
     , (1046197,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046197, 151,          2) /* HookType - Wall */
     , (1046197, 158,          7) /* WieldRequirements - Level */
     , (1046197, 159,          1) /* WieldSkillType */
     , (1046197, 160,        999) /* WieldDifficulty */
     , (1046197, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046197,  11, True ) /* IgnoreCollisions */
     , (1046197,  13, True ) /* Ethereal */
     , (1046197,  14, True ) /* GravityStatus */
     , (1046197,  19, True ) /* Attackable */
     , (1046197,  22, True ) /* Inscribable */
     , (1046197,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046197,  21,       1) /* WeaponLength */
     , (1046197,  22,    0.29) /* DamageVariance */
     , (1046197,  29,       1) /* WeaponDefense */
     , (1046197,  39,    1.15) /* DefaultScale */
     , (1046197,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046197,   1, 'Flaming Isparian Two Handed Sword') /* Name */
     , (1046197,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046197,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046197,   1, 0x02000799) /* Setup */
     , (1046197,   3, 0x20000014) /* SoundTable */
     , (1046197,   6, 0x04000BEF) /* PaletteBase */
     , (1046197,   7, 0x100003A1) /* ClothingBase */
     , (1046197,   8, 0x060073CF) /* Icon */
     , (1046197,  22, 0x3400002B) /* PhysicsEffectTable */;

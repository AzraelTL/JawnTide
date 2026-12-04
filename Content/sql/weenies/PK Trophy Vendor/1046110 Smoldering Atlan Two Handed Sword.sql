DELETE FROM `weenie` WHERE `class_Id` = 1046110;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046110, 'ace1046110-smolderingatlantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046110,   1,          1) /* ItemType - MeleeWeapon */
     , (1046110,   3,         14) /* PaletteTemplate - Red */
     , (1046110,   5,          1) /* EncumbranceVal */
     , (1046110,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046110,  16,          1) /* ItemUseable - No */
     , (1046110,  18,          1) /* UiEffects - Magical */
     , (1046110,  19,         20) /* Value */
     , (1046110,  44,          0) /* Damage */
     , (1046110,  45,         16) /* DamageType - Fire */
     , (1046110,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046110,  47,          4) /* AttackType - Slash */
     , (1046110,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046110,  49,         50) /* WeaponTime */
     , (1046110,  51,          5) /* CombatUse - TwoHanded */
     , (1046110,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046110, 151,          2) /* HookType - Wall */
     , (1046110, 158,          7) /* WieldRequirements - Level */
     , (1046110, 159,          1) /* WieldSkillType */
     , (1046110, 160,        999) /* WieldDifficulty */
     , (1046110, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046110,  11, True ) /* IgnoreCollisions */
     , (1046110,  13, True ) /* Ethereal */
     , (1046110,  14, True ) /* GravityStatus */
     , (1046110,  19, True ) /* Attackable */
     , (1046110,  22, True ) /* Inscribable */
     , (1046110,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046110,  12,       0) /* Shade */
     , (1046110,  21,       1) /* WeaponLength */
     , (1046110,  22,    0.29) /* DamageVariance */
     , (1046110,  29,       1) /* WeaponDefense */
     , (1046110,  39,    1.25) /* DefaultScale */
     , (1046110,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046110,   1, 'Smoldering Atlan Two Handed Sword') /* Name */
     , (1046110,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046110,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046110,   1, 0x02000799) /* Setup */
     , (1046110,   3, 0x20000014) /* SoundTable */
     , (1046110,   6, 0x04000BEF) /* PaletteBase */
     , (1046110,   7, 0x100001F4) /* ClothingBase */
     , (1046110,   8, 0x060073CB) /* Icon */
     , (1046110,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046110,  52, 0x060011CB) /* IconUnderlay */;

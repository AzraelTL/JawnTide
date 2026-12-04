DELETE FROM `weenie` WHERE `class_Id` = 1046093;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046093, 'ace1046093-smolderingatlanswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046093,   1,          1) /* ItemType - MeleeWeapon */
     , (1046093,   3,         14) /* PaletteTemplate - Red */
     , (1046093,   5,          1) /* EncumbranceVal */
     , (1046093,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046093,  16,          1) /* ItemUseable - No */
     , (1046093,  18,          1) /* UiEffects - Magical */
     , (1046093,  19,         20) /* Value */
     , (1046093,  44,          0) /* Damage */
     , (1046093,  45,         16) /* DamageType - Fire */
     , (1046093,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046093,  47,          6) /* AttackType - Thrust, Slash */
     , (1046093,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046093,  49,         35) /* WeaponTime */
     , (1046093,  51,          1) /* CombatUse - Melee */
     , (1046093,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046093, 151,          2) /* HookType - Wall */
     , (1046093, 158,          7) /* WieldRequirements - Level */
     , (1046093, 159,          1) /* WieldSkillType */
     , (1046093, 160,        999) /* WieldDifficulty */
     , (1046093, 353,          2) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046093,  11, True ) /* IgnoreCollisions */
     , (1046093,  13, True ) /* Ethereal */
     , (1046093,  14, True ) /* GravityStatus */
     , (1046093,  19, True ) /* Attackable */
     , (1046093,  22, True ) /* Inscribable */
     , (1046093,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046093,  12,       0) /* Shade */
     , (1046093,  22,    0.43) /* DamageVariance */
     , (1046093,  29,       1) /* WeaponDefense */
     , (1046093,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046093,   1, 'Smoldering Atlan Sword') /* Name */
     , (1046093,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046093,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046093,   1, 0x02000799) /* Setup */
     , (1046093,   3, 0x20000014) /* SoundTable */
     , (1046093,   6, 0x04000BEF) /* PaletteBase */
     , (1046093,   7, 0x100001F4) /* ClothingBase */
     , (1046093,   8, 0x06001C6F) /* Icon */
     , (1046093,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046093,  52, 0x060011CB) /* IconUnderlay */;

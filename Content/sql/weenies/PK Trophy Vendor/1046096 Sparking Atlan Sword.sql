DELETE FROM `weenie` WHERE `class_Id` = 1046096;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046096, 'ace1046096-sparkingatlanswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046096,   1,          1) /* ItemType - MeleeWeapon */
     , (1046096,   3,         82) /* PaletteTemplate - PinkPurple */
     , (1046096,   5,          1) /* EncumbranceVal */
     , (1046096,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046096,  16,          1) /* ItemUseable - No */
     , (1046096,  18,          1) /* UiEffects - Magical */
     , (1046096,  19,         20) /* Value */
     , (1046096,  44,          0) /* Damage */
     , (1046096,  45,         64) /* DamageType - Electric */
     , (1046096,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046096,  47,          6) /* AttackType - Thrust, Slash */
     , (1046096,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046096,  49,         35) /* WeaponTime */
     , (1046096,  51,          1) /* CombatUse - Melee */
     , (1046096,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046096, 151,          2) /* HookType - Wall */
     , (1046096, 158,          7) /* WieldRequirements - Level */
     , (1046096, 159,          1) /* WieldSkillType */
     , (1046096, 160,        999) /* WieldDifficulty */
     , (1046096, 353,          2) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046096,  11, True ) /* IgnoreCollisions */
     , (1046096,  13, True ) /* Ethereal */
     , (1046096,  14, True ) /* GravityStatus */
     , (1046096,  19, True ) /* Attackable */
     , (1046096,  22, True ) /* Inscribable */
     , (1046096,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046096,  12,       0) /* Shade */
     , (1046096,  22,    0.43) /* DamageVariance */
     , (1046096,  29,       1) /* WeaponDefense */
     , (1046096,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046096,   1, 'Sparking Atlan Sword') /* Name */
     , (1046096,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046096,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046096,   1, 0x02000798) /* Setup */
     , (1046096,   3, 0x20000014) /* SoundTable */
     , (1046096,   6, 0x04000BEF) /* PaletteBase */
     , (1046096,   7, 0x100001F3) /* ClothingBase */
     , (1046096,   8, 0x06001C6B) /* Icon */
     , (1046096,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046096,  52, 0x060011CB) /* IconUnderlay */;

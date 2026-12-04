DELETE FROM `weenie` WHERE `class_Id` = 1046090;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046090, 'ace1046090-shiveringatlanswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046090,   1,          1) /* ItemType - MeleeWeapon */
     , (1046090,   3,          2) /* PaletteTemplate - Blue */
     , (1046090,   5,          1) /* EncumbranceVal */
     , (1046090,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046090,  16,          1) /* ItemUseable - No */
     , (1046090,  18,          1) /* UiEffects - Magical */
     , (1046090,  19,         20) /* Value */
     , (1046090,  44,          0) /* Damage */
     , (1046090,  45,          8) /* DamageType - Cold */
     , (1046090,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046090,  47,          6) /* AttackType - Thrust, Slash */
     , (1046090,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046090,  49,         35) /* WeaponTime */
     , (1046090,  51,          1) /* CombatUse - Melee */
     , (1046090,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046090, 151,          2) /* HookType - Wall */
     , (1046090, 158,          7) /* WieldRequirements - Level */
     , (1046090, 159,          1) /* WieldSkillType */
     , (1046090, 160,        999) /* WieldDifficulty */
     , (1046090, 353,          2) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046090,  11, True ) /* IgnoreCollisions */
     , (1046090,  13, True ) /* Ethereal */
     , (1046090,  14, True ) /* GravityStatus */
     , (1046090,  19, True ) /* Attackable */
     , (1046090,  22, True ) /* Inscribable */
     , (1046090,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046090,  21,       0) /* WeaponLength */
     , (1046090,  22,    0.43) /* DamageVariance */
     , (1046090,  29,       1) /* WeaponDefense */
     , (1046090,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046090,   1, 'Shivering Atlan Sword') /* Name */
     , (1046090,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046090,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046090,   1, 0x020007A1) /* Setup */
     , (1046090,   3, 0x20000014) /* SoundTable */
     , (1046090,   6, 0x04000BEF) /* PaletteBase */
     , (1046090,   7, 0x100001FC) /* ClothingBase */
     , (1046090,   8, 0x06001C68) /* Icon */
     , (1046090,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046090,  52, 0x060011CB) /* IconUnderlay */;

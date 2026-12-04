DELETE FROM `weenie` WHERE `class_Id` = 1046039;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046039, 'ace1046039-shiveringatlanaxetailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046039,   1,          1) /* ItemType - MeleeWeapon */
     , (1046039,   3,          2) /* PaletteTemplate - Blue */
     , (1046039,   5,          1) /* EncumbranceVal */
     , (1046039,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046039,  16,          1) /* ItemUseable - No */
     , (1046039,  18,          1) /* UiEffects - Magical */
     , (1046039,  19,         20) /* Value */
     , (1046039,  44,          0) /* Damage */
     , (1046039,  45,          8) /* DamageType - Cold */
     , (1046039,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046039,  47,          4) /* AttackType - Slash */
     , (1046039,  48,         46) /* WeaponSkill - FinesseWeapons */
     , (1046039,  49,         55) /* WeaponTime */
     , (1046039,  51,          1) /* CombatUse - Melee */
     , (1046039,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046039, 151,          2) /* HookType - Wall */
     , (1046039, 158,          7) /* WieldRequirements - Level */
     , (1046039, 159,          1) /* WieldSkillType */
     , (1046039, 160,        999) /* WieldDifficulty */
     , (1046039, 353,          3) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046039,  11, True ) /* IgnoreCollisions */
     , (1046039,  13, True ) /* Ethereal */
     , (1046039,  14, True ) /* GravityStatus */
     , (1046039,  19, True ) /* Attackable */
     , (1046039,  22, True ) /* Inscribable */
     , (1046039,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046039,  22,    0.45) /* DamageVariance */
     , (1046039,  29,       1) /* WeaponDefense */
     , (1046039,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046039,   1, 'Shivering Atlan Axe') /* Name */
     , (1046039,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046039,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046039,   1, 0x0200079B) /* Setup */
     , (1046039,   3, 0x20000014) /* SoundTable */
     , (1046039,   6, 0x04000BEF) /* PaletteBase */
     , (1046039,   7, 0x100001F6) /* ClothingBase */
     , (1046039,   8, 0x06001C2C) /* Icon */
     , (1046039,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046039,  52, 0x060011CB) /* IconUnderlay */;

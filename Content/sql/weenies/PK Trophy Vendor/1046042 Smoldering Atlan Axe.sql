DELETE FROM `weenie` WHERE `class_Id` = 1046042;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046042, 'ace1046042-smolderingatlanaxetailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046042,   1,          1) /* ItemType - MeleeWeapon */
     , (1046042,   3,         14) /* PaletteTemplate - Red */
     , (1046042,   5,          1) /* EncumbranceVal */
     , (1046042,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046042,  16,          1) /* ItemUseable - No */
     , (1046042,  18,          1) /* UiEffects - Magical */
     , (1046042,  19,         20) /* Value */
     , (1046042,  44,          0) /* Damage */
     , (1046042,  45,         16) /* DamageType - Fire */
     , (1046042,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046042,  47,          4) /* AttackType - Slash */
     , (1046042,  48,         46) /* WeaponSkill - FinesseWeapons */
     , (1046042,  49,         55) /* WeaponTime */
     , (1046042,  51,          1) /* CombatUse - Melee */
     , (1046042,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046042, 151,          2) /* HookType - Wall */
     , (1046042, 158,          7) /* WieldRequirements - Level */
     , (1046042, 159,          1) /* WieldSkillType */
     , (1046042, 160,        999) /* WieldDifficulty */
     , (1046042, 353,          3) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046042,  11, True ) /* IgnoreCollisions */
     , (1046042,  13, True ) /* Ethereal */
     , (1046042,  14, True ) /* GravityStatus */
     , (1046042,  19, True ) /* Attackable */
     , (1046042,  22, True ) /* Inscribable */
     , (1046042,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046042,  12,       0) /* Shade */
     , (1046042,  22,    0.45) /* DamageVariance */
     , (1046042,  29,       1) /* WeaponDefense */
     , (1046042,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046042,   1, 'Smoldering Atlan Axe') /* Name */
     , (1046042,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046042,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046042,   1, 0x02000781) /* Setup */
     , (1046042,   3, 0x20000014) /* SoundTable */
     , (1046042,   6, 0x04000BEF) /* PaletteBase */
     , (1046042,   7, 0x100001DC) /* ClothingBase */
     , (1046042,   8, 0x06001C33) /* Icon */
     , (1046042,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046042,  52, 0x060011CB) /* IconUnderlay */;

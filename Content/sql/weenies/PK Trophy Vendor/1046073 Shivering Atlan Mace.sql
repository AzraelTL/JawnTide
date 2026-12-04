DELETE FROM `weenie` WHERE `class_Id` = 1046073;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046073, 'ace1046073-shiveringatlanmacetailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046073,   1,          1) /* ItemType - MeleeWeapon */
     , (1046073,   3,          2) /* PaletteTemplate - Blue */
     , (1046073,   5,          1) /* EncumbranceVal */
     , (1046073,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046073,  16,          1) /* ItemUseable - No */
     , (1046073,  18,          1) /* UiEffects - Magical */
     , (1046073,  19,         20) /* Value */
     , (1046073,  44,          0) /* Damage */
     , (1046073,  45,          8) /* DamageType - Cold */
     , (1046073,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046073,  47,          4) /* AttackType - Slash */
     , (1046073,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046073,  49,         35) /* WeaponTime */
     , (1046073,  51,          1) /* CombatUse - Melee */
     , (1046073,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046073, 151,          2) /* HookType - Wall */
     , (1046073, 158,          7) /* WieldRequirements - Level */
     , (1046073, 159,          1) /* WieldSkillType */
     , (1046073, 160,        999) /* WieldDifficulty */
     , (1046073, 353,          4) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046073,  11, True ) /* IgnoreCollisions */
     , (1046073,  13, True ) /* Ethereal */
     , (1046073,  14, True ) /* GravityStatus */
     , (1046073,  19, True ) /* Attackable */
     , (1046073,  22, True ) /* Inscribable */
     , (1046073,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046073,  12,       0) /* Shade */
     , (1046073,  22,    0.45) /* DamageVariance */
     , (1046073,  29,       1) /* WeaponDefense */
     , (1046073,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046073,   1, 'Shivering Atlan Mace') /* Name */
     , (1046073,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046073,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046073,   1, 0x0200079E) /* Setup */
     , (1046073,   3, 0x20000014) /* SoundTable */
     , (1046073,   6, 0x04000BEF) /* PaletteBase */
     , (1046073,   7, 0x100001F9) /* ClothingBase */
     , (1046073,   8, 0x06001C4A) /* Icon */
     , (1046073,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046073,  52, 0x060011CB) /* IconUnderlay */;

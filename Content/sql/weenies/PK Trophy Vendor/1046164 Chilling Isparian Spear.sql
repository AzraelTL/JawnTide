DELETE FROM `weenie` WHERE `class_Id` = 1046164;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046164, 'ace1046164-chillingisparianspeartailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046164,   1,          1) /* ItemType - MeleeWeapon */
     , (1046164,   3,          2) /* PaletteTemplate - Blue */
     , (1046164,   5,          1) /* EncumbranceVal */
     , (1046164,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046164,  16,          1) /* ItemUseable - No */
     , (1046164,  18,          1) /* UiEffects - Magical */
     , (1046164,  19,         20) /* Value */
     , (1046164,  44,          0) /* Damage */
     , (1046164,  45,          8) /* DamageType - Cold */
     , (1046164,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046164,  47,          6) /* AttackType - Thrust, Slash */
     , (1046164,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046164,  49,         35) /* WeaponTime */
     , (1046164,  51,          1) /* CombatUse - Melee */
     , (1046164,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046164, 151,          2) /* HookType - Wall */
     , (1046164, 158,          7) /* WieldRequirements - Level */
     , (1046164, 159,          1) /* WieldSkillType */
     , (1046164, 160,        999) /* WieldDifficulty */
     , (1046164, 353,          5) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046164,  11, True ) /* IgnoreCollisions */
     , (1046164,  13, True ) /* Ethereal */
     , (1046164,  14, True ) /* GravityStatus */
     , (1046164,  19, True ) /* Attackable */
     , (1046164,  22, True ) /* Inscribable */
     , (1046164,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046164,  21,       0) /* WeaponLength */
     , (1046164,  22,    0.45) /* DamageVariance */
     , (1046164,  29,       1) /* WeaponDefense */
     , (1046164,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046164,   1, 'Chilling Isparian Spear') /* Name */
     , (1046164,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046164,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046164,   1, 0x0200079F) /* Setup */
     , (1046164,   3, 0x20000014) /* SoundTable */
     , (1046164,   6, 0x04000BEF) /* PaletteBase */
     , (1046164,   7, 0x1000039F) /* ClothingBase */
     , (1046164,   8, 0x0600259C) /* Icon */
     , (1046164,  22, 0x3400002B) /* PhysicsEffectTable */;

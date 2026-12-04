DELETE FROM `weenie` WHERE `class_Id` = 1046099;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046099, 'ace1046099-stingingatlanswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046099,   1,          1) /* ItemType - MeleeWeapon */
     , (1046099,   3,          8) /* PaletteTemplate - Green */
     , (1046099,   5,          1) /* EncumbranceVal */
     , (1046099,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046099,  16,          1) /* ItemUseable - No */
     , (1046099,  18,          1) /* UiEffects - Magical */
     , (1046099,  19,         20) /* Value */
     , (1046099,  44,          0) /* Damage */
     , (1046099,  45,         32) /* DamageType - Acid */
     , (1046099,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046099,  47,          6) /* AttackType - Thrust, Slash */
     , (1046099,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046099,  49,         35) /* WeaponTime */
     , (1046099,  51,          1) /* CombatUse - Melee */
     , (1046099,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046099, 151,          2) /* HookType - Wall */
     , (1046099, 158,          7) /* WieldRequirements - Level */
     , (1046099, 159,          1) /* WieldSkillType */
     , (1046099, 160,        999) /* WieldDifficulty */
     , (1046099, 353,          2) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046099,  11, True ) /* IgnoreCollisions */
     , (1046099,  13, True ) /* Ethereal */
     , (1046099,  14, True ) /* GravityStatus */
     , (1046099,  19, True ) /* Attackable */
     , (1046099,  22, True ) /* Inscribable */
     , (1046099,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046099,  12,       0) /* Shade */
     , (1046099,  22,    0.43) /* DamageVariance */
     , (1046099,  29,       1) /* WeaponDefense */
     , (1046099,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046099,   1, 'Stinging Atlan Sword') /* Name */
     , (1046099,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046099,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046099,   1, 0x02000797) /* Setup */
     , (1046099,   3, 0x20000014) /* SoundTable */
     , (1046099,   6, 0x04000BEF) /* PaletteBase */
     , (1046099,   7, 0x100001F2) /* ClothingBase */
     , (1046099,   8, 0x06001C6E) /* Icon */
     , (1046099,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046099,  52, 0x060011CB) /* IconUnderlay */;

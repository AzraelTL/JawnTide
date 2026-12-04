DELETE FROM `weenie` WHERE `class_Id` = 1046105;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046105, 'ace1046105-atlantwohandedswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046105,   1,          1) /* ItemType - MeleeWeapon */
     , (1046105,   3,         39) /* PaletteTemplate - Black */
     , (1046105,   5,          1) /* EncumbranceVal */
     , (1046105,   9,   33554432) /* ValidLocations - TwoHanded */
     , (1046105,  16,          1) /* ItemUseable - No */
     , (1046105,  19,         20) /* Value */
     , (1046105,  44,          0) /* Damage */
     , (1046105,  45,          1) /* DamageType - Slash */
     , (1046105,  46,          8) /* DefaultCombatStyle - TwoHanded */
     , (1046105,  47,          4) /* AttackType - Slash */
     , (1046105,  48,         41) /* WeaponSkill - TwoHandedCombat */
     , (1046105,  49,         20) /* WeaponTime */
     , (1046105,  51,          5) /* CombatUse - TwoHanded */
     , (1046105,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046105, 151,          2) /* HookType - Wall */
     , (1046105, 158,          7) /* WieldRequirements - Level */
     , (1046105, 159,          1) /* WieldSkillType */
     , (1046105, 160,        999) /* WieldDifficulty */
     , (1046105, 353,         11) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046105,  11, True ) /* IgnoreCollisions */
     , (1046105,  13, True ) /* Ethereal */
     , (1046105,  14, True ) /* GravityStatus */
     , (1046105,  19, True ) /* Attackable */
     , (1046105,  22, True ) /* Inscribable */
     , (1046105,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046105,  12,       0) /* Shade */
     , (1046105,  21,       1) /* WeaponLength */
     , (1046105,  22,    0.29) /* DamageVariance */
     , (1046105,  29,       1) /* WeaponDefense */
     , (1046105,  39,    1.25) /* DefaultScale */
     , (1046105,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046105,   1, 'Atlan Two Handed Sword') /* Name */
     , (1046105,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046105,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046105,   1, 0x02000726) /* Setup */
     , (1046105,   3, 0x20000014) /* SoundTable */
     , (1046105,   6, 0x04000BEF) /* PaletteBase */
     , (1046105,   7, 0x100001A2) /* ClothingBase */
     , (1046105,   8, 0x060073C9) /* Icon */
     , (1046105,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046105,  52, 0x060011CB) /* IconUnderlay */;

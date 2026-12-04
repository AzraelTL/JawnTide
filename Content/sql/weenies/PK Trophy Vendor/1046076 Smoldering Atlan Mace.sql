DELETE FROM `weenie` WHERE `class_Id` = 1046076;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046076, 'ace1046076-smolderingatlanmacetailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046076,   1,          1) /* ItemType - MeleeWeapon */
     , (1046076,   3,         14) /* PaletteTemplate - Red */
     , (1046076,   5,          1) /* EncumbranceVal */
     , (1046076,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046076,  16,          1) /* ItemUseable - No */
     , (1046076,  18,          1) /* UiEffects - Magical */
     , (1046076,  19,         20) /* Value */
     , (1046076,  44,          0) /* Damage */
     , (1046076,  45,         16) /* DamageType - Fire */
     , (1046076,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046076,  47,          4) /* AttackType - Slash */
     , (1046076,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046076,  49,         35) /* WeaponTime */
     , (1046076,  51,          1) /* CombatUse - Melee */
     , (1046076,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046076, 151,          2) /* HookType - Wall */
     , (1046076, 158,          7) /* WieldRequirements - Level */
     , (1046076, 159,          1) /* WieldSkillType */
     , (1046076, 160,        999) /* WieldDifficulty */
     , (1046076, 353,          4) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046076,  11, True ) /* IgnoreCollisions */
     , (1046076,  13, True ) /* Ethereal */
     , (1046076,  14, True ) /* GravityStatus */
     , (1046076,  19, True ) /* Attackable */
     , (1046076,  22, True ) /* Inscribable */
     , (1046076,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046076,  12,       0) /* Shade */
     , (1046076,  22,    0.45) /* DamageVariance */
     , (1046076,  29,       1) /* WeaponDefense */
     , (1046076,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046076,   1, 'Smoldering Atlan Mace') /* Name */
     , (1046076,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046076,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046076,   1, 0x0200078D) /* Setup */
     , (1046076,   3, 0x20000014) /* SoundTable */
     , (1046076,   6, 0x04000BEF) /* PaletteBase */
     , (1046076,   7, 0x100001E8) /* ClothingBase */
     , (1046076,   8, 0x06001C51) /* Icon */
     , (1046076,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046076,  52, 0x060011CB) /* IconUnderlay */;

DELETE FROM `weenie` WHERE `class_Id` = 1046088;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046088, 'ace1046088-atlanswordtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046088,   1,          1) /* ItemType - MeleeWeapon */
     , (1046088,   3,         39) /* PaletteTemplate - Black */
     , (1046088,   5,          1) /* EncumbranceVal */
     , (1046088,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046088,  16,          1) /* ItemUseable - No */
     , (1046088,  19,         20) /* Value */
     , (1046088,  44,          0) /* Damage */
     , (1046088,  45,          3) /* DamageType - Slash, Pierce */
     , (1046088,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046088,  47,          6) /* AttackType - Thrust, Slash */
     , (1046088,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1046088,  49,         35) /* WeaponTime */
     , (1046088,  51,          1) /* CombatUse - Melee */
     , (1046088,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046088, 151,          2) /* HookType - Wall */
     , (1046088, 158,          7) /* WieldRequirements - Level */
     , (1046088, 159,          1) /* WieldSkillType */
     , (1046088, 160,        999) /* WieldDifficulty */
     , (1046088, 353,          2) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046088,  11, True ) /* IgnoreCollisions */
     , (1046088,  13, True ) /* Ethereal */
     , (1046088,  14, True ) /* GravityStatus */
     , (1046088,  19, True ) /* Attackable */
     , (1046088,  22, True ) /* Inscribable */
     , (1046088,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046088,  12,       0) /* Shade */
     , (1046088,  21,       0) /* WeaponLength */
     , (1046088,  22,    0.43) /* DamageVariance */
     , (1046088,  29,       1) /* WeaponDefense */
     , (1046088,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046088,   1, 'Atlan Sword') /* Name */
     , (1046088,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046088,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046088,   1, 0x02000726) /* Setup */
     , (1046088,   3, 0x20000014) /* SoundTable */
     , (1046088,   6, 0x04000BEF) /* PaletteBase */
     , (1046088,   7, 0x100001A2) /* ClothingBase */
     , (1046088,   8, 0x06001C69) /* Icon */
     , (1046088,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046088,  52, 0x060011CB) /* IconUnderlay */;

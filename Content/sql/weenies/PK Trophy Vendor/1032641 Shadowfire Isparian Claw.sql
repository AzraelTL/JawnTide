DELETE FROM `weenie` WHERE `class_Id` = 1032641;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1032641, 'ace1032641-shadowfireisparianclawtailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1032641,   1,          1) /* ItemType - MeleeWeapon */
     , (1032641,   3,         39) /* PaletteTemplate - Black */
     , (1032641,   5,          1) /* EncumbranceVal */
     , (1032641,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1032641,  16,          1) /* ItemUseable - No */
     , (1032641,  18,          1) /* UiEffects - Magical */
     , (1032641,  19,         20) /* Value */
     , (1032641,  44,          0) /* Damage */
     , (1032641,  45,         16) /* DamageType - Fire */
     , (1032641,  46,          1) /* DefaultCombatStyle - Unarmed */
     , (1032641,  47,          1) /* AttackType - Punch */
     , (1032641,  48,         44) /* WeaponSkill - HeavyWeapons */
     , (1032641,  49,         12) /* WeaponTime */
     , (1032641,  51,          1) /* CombatUse - Melee */
     , (1032641,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1032641, 150,        103) /* HookPlacement - Hook */
     , (1032641, 151,          2) /* HookType - Wall */
     , (1032641, 158,          7) /* WieldRequirements - Level */
     , (1032641, 159,          1) /* WieldSkillType */
     , (1032641, 160,        999) /* WieldDifficulty */
     , (1032641, 353,          1) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1032641,  11, True ) /* IgnoreCollisions */
     , (1032641,  13, True ) /* Ethereal */
     , (1032641,  14, True ) /* GravityStatus */
     , (1032641,  19, True ) /* Attackable */
     , (1032641,  22, True ) /* Inscribable */
     , (1032641,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1032641,  21,    0.55) /* WeaponLength */
     , (1032641,  22,    0.55) /* DamageVariance */
     , (1032641,  29,       1) /* WeaponDefense */
     , (1032641,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1032641,   1, 'Shadowfire Isparian Claw') /* Name */
     , (1032641,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1032641,  16, 'A weapon of Isparian design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1032641,   1, 0x0200150B) /* Setup */
     , (1032641,   3, 0x20000014) /* SoundTable */
     , (1032641,   6, 0x04000BEF) /* PaletteBase */
     , (1032641,   7, 0x1000039C) /* ClothingBase */
     , (1032641,   8, 0x060062B2) /* Icon */
     , (1032641,  22, 0x3400002B) /* PhysicsEffectTable */;

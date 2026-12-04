DELETE FROM `weenie` WHERE `class_Id` = 1046071;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046071, 'ace1046071-atlanmacetailor', 6, '2026-12-04 00:00:00') /* MeleeWeapon */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046071,   1,          1) /* ItemType - MeleeWeapon */
     , (1046071,   3,         39) /* PaletteTemplate - Black */
     , (1046071,   5,          1) /* EncumbranceVal */
     , (1046071,   9,    1048576) /* ValidLocations - MeleeWeapon */
     , (1046071,  16,          1) /* ItemUseable - No */
     , (1046071,  19,         20) /* Value */
     , (1046071,  44,          0) /* Damage */
     , (1046071,  45,          4) /* DamageType - Bludgeon */
     , (1046071,  46,          2) /* DefaultCombatStyle - OneHanded */
     , (1046071,  47,          4) /* AttackType - Slash */
     , (1046071,  48,         45) /* WeaponSkill - LightWeapons */
     , (1046071,  49,         35) /* WeaponTime */
     , (1046071,  51,          1) /* CombatUse - Melee */
     , (1046071,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046071, 151,          2) /* HookType - Wall */
     , (1046071, 158,          7) /* WieldRequirements - Level */
     , (1046071, 159,          1) /* WieldSkillType */
     , (1046071, 160,        999) /* WieldDifficulty */
     , (1046071, 353,          4) /* WeaponType */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046071,  11, True ) /* IgnoreCollisions */
     , (1046071,  13, True ) /* Ethereal */
     , (1046071,  14, True ) /* GravityStatus */
     , (1046071,  19, True ) /* Attackable */
     , (1046071,  22, True ) /* Inscribable */
     , (1046071,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046071,  12,       0) /* Shade */
     , (1046071,  22,    0.45) /* DamageVariance */
     , (1046071,  29,       1) /* WeaponDefense */
     , (1046071,  62,       1) /* WeaponOffense */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046071,   1, 'Atlan Mace') /* Name */
     , (1046071,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046071,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046071,   1, 0x02000723) /* Setup */
     , (1046071,   3, 0x20000014) /* SoundTable */
     , (1046071,   6, 0x04000BEF) /* PaletteBase */
     , (1046071,   7, 0x100001A6) /* ClothingBase */
     , (1046071,   8, 0x06001C4B) /* Icon */
     , (1046071,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046071,  52, 0x060011CB) /* IconUnderlay */;

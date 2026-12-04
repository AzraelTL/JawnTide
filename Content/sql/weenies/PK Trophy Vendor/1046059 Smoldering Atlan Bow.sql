DELETE FROM `weenie` WHERE `class_Id` = 1046059;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (1046059, 'ace1046059-smolderingatlanbowtailor', 3, '2026-12-04 00:00:00') /* MissileLauncher */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (1046059,   1,        256) /* ItemType - MissileWeapon */
     , (1046059,   3,         14) /* PaletteTemplate - Red */
     , (1046059,   5,          1) /* EncumbranceVal */
     , (1046059,   9,    4194304) /* ValidLocations - MissileWeapon */
     , (1046059,  16,          1) /* ItemUseable - No */
     , (1046059,  18,          1) /* UiEffects - Magical */
     , (1046059,  19,         20) /* Value */
     , (1046059,  44,          0) /* Damage */
     , (1046059,  45,         16) /* DamageType - Fire */
     , (1046059,  46,         16) /* DefaultCombatStyle - Bow */
     , (1046059,  48,         47) /* WeaponSkill - MissileWeapons */
     , (1046059,  49,         45) /* WeaponTime */
     , (1046059,  50,          1) /* AmmoType - Arrow */
     , (1046059,  51,          2) /* CombatUse - Missile */
     , (1046059,  52,          2) /* ParentLocation - LeftHand */
     , (1046059,  53,          3) /* PlacementPosition - LeftHand */
     , (1046059,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (1046059, 151,          2) /* HookType - Wall */
     , (1046059, 158,          7) /* WieldRequirements - Level */
     , (1046059, 159,          1) /* WieldSkillType */
     , (1046059, 160,        999) /* WieldDifficulty */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (1046059,  11, True ) /* IgnoreCollisions */
     , (1046059,  13, True ) /* Ethereal */
     , (1046059,  14, True ) /* GravityStatus */
     , (1046059,  19, True ) /* Attackable */
     , (1046059,  22, True ) /* Inscribable */
     , (1046059,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (1046059,  12,       0) /* Shade */
     , (1046059,  29,       1) /* WeaponDefense */
     , (1046059,  39,     1.1) /* DefaultScale */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (1046059,   1, 'Smoldering Atlan Bow') /* Name */
     , (1046059,  15, 'A copy for tailoring only. It cannot be wielded.') /* ShortDesc */
     , (1046059,  16, 'A weapon of Atlan''s design.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (1046059,   1, 0x02000CFF) /* Setup */
     , (1046059,   3, 0x20000014) /* SoundTable */
     , (1046059,   6, 0x04000BEF) /* PaletteBase */
     , (1046059,   7, 0x1000083A) /* ClothingBase */
     , (1046059,   8, 0x060025F8) /* Icon */
     , (1046059,  22, 0x3400002B) /* PhysicsEffectTable */
     , (1046059,  52, 0x060011CB) /* IconUnderlay */;

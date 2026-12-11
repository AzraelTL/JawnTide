DELETE FROM `weenie` WHERE `class_Id` = 520331;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (520331, 'hivemindsstinger', 1, '2026-12-11 00:00:00') /* Generic */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (520331,   1,        128) /* ItemType - Misc */
     , (520331,   5,         10) /* EncumbranceVal */
     , (520331,   8,         10) /* Mass */
     , (520331,  16,          1) /* ItemUseable - No */
     , (520331,  18,         2048) /* UiEffects - Piercing */
     , (520331,  19,          0) /* Value */
     , (520331,  33,         -1) /* Bonded - Slippery */
     , (520331,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (520331,  22, True ) /* Inscribable */
     , (520331,  23, True ) /* DestroyOnSell */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (520331,  39,     0.33) /* DefaultScale */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (520331,   1, 'Hivemind''s Stinger') /* Name */
     , (520331,  16, 'A stinger as long as a sword, torn from the heart of Hivemind, the Swarm Sovereign. It still twitches.') /* LongDesc */
     , (520331,  33, 'HivemindsStinger') /* Quest */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (520331,   1, 0x02000E74) /* Setup - the gift box the older world boss tokens use */
     , (520331,   3, 0x20000014) /* SoundTable */
     , (520331,   6, 0x04000BEF) /* PaletteBase */
     , (520331,   7, 0x10000178) /* ClothingBase */
     , (520331,   8, 0x06005F4D) /* Icon (Phyntos Stinger) */
     , (520331,  22, 0x3400002B) /* PhysicsEffectTable */;

DELETE FROM `weenie` WHERE `class_Id` = 491225;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (491225, 'ace491225-christmasgiftbox', 38, '2026-12-24 00:00:00') /* Gem */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (491225,   1,        128) /* ItemType - Misc */
     , (491225,   5,         50) /* EncumbranceVal */
     , (491225,  11,          1) /* MaxStackSize */
     , (491225,  12,          1) /* StackSize */
     , (491225,  13,         50) /* StackUnitEncumbrance */
     , (491225,  15,          0) /* StackUnitValue */
     , (491225,  16,          8) /* ItemUseable - Contained */
     , (491225,  19,          0) /* Value */
     , (491225,  33,          1) /* Bonded - Bonded */
     , (491225,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (491225,  94,         16) /* TargetType - Creature */
     , (491225, 114,          1) /* Attuned - Attuned */
     , (491225, 269,        500) /* UseCreateQuantity */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (491225,  69, False) /* IsSellable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (491225,  39,     0.5) /* DefaultScale */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (491225,   1, 'Christmas Gift Box') /* Name */
     , (491225,  14, 'Use this box to open your gift.') /* Use */
     , (491225,  16, 'Merry Christmas from JawnTide! This box holds 500 PK Trophies.') /* LongDesc */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (491225,   1, 0x0200011E) /* Setup */
     , (491225,   3, 0x20000014) /* SoundTable */
     , (491225,   8, 0x06006635) /* Icon */
     , (491225,  50, 0x06006910) /* IconOverlay */
     , (491225,  22, 0x3400002B) /* PhysicsEffectTable */
     , (491225,  38,    1000002) /* UseCreateItem - PK Trophy */;

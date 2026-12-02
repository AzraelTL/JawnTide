using ACE.Server.Network.Structure;

namespace ACE.Server.Network.GameAction.Actions
{
    public static class GameActionJump
    {
        [GameAction(GameActionType.Jump)]
        public static void Handle(ClientMessage message, Session session)
        {
            // the whole packet is the JumpPack (extent, velocity, position, sequences)
            var jumpPack = new JumpPack(message.Payload);

            session.Player.HandleActionJump(jumpPack);

            if (session.Player.IsPlayerMovingTo)
                session.Player.StopExistingMoveToChains();

            if (session.Player.IsPlayerMovingTo2)
                session.Player.StopExistingMoveToChains2();
        }
    }
}

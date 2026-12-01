using System.Linq;
using System.Text;

using ACE.Entity.Enum;
using ACE.Server.Managers;
using ACE.Server.Network;
using ACE.Server.Network.GameMessages.Messages;

namespace ACE.Server.Command.Handlers
{
    /// <summary>
    /// JawnTide: /who lists the online members of the player's own allegiance.
    /// </summary>
    public static class WhoCommands
    {
        [CommandHandler("who", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 0,
            "Lists the members of your allegiance who are online right now.", "/who")]
        public static void HandleWho(Session session, params string[] parameters)
        {
            var player = session.Player;

            var allegiance = AllegianceManager.GetAllegiance(player);
            if (allegiance?.Members == null || !allegiance.Members.ContainsKey(player.Guid))
            {
                session.Network.EnqueueSend(new GameMessageSystemChat("You are not in an allegiance.", ChatMessageType.Broadcast));
                return;
            }

            var online = allegiance.Members.Values
                .Select(node => new { Node = node, Player = PlayerManager.GetOnlinePlayer(node.PlayerGuid) })
                .Where(m => m.Player != null)
                // staff who are cloaked stay hidden, except from themselves
                .Where(m => m.Player == player || m.Player.CloakStatus != CloakStatus.On)
                .OrderByDescending(m => m.Node.Rank)
                .ThenBy(m => m.Player.Name)
                .ToList();

            var name = allegiance.AllegianceName;
            if (string.IsNullOrWhiteSpace(name))
                name = allegiance.Monarch?.Player?.Name ?? "your allegiance";

            var sb = new StringBuilder();
            sb.Append($"{name}: {online.Count} of {allegiance.TotalMembers} online");

            foreach (var m in online)
            {
                sb.Append($"\n  {m.Player.Name} - level {m.Player.Level ?? 1}, rank {m.Node.Rank}");
                if (m.Node.IsMonarch)
                    sb.Append(" (monarch)");
            }

            session.Network.EnqueueSend(new GameMessageSystemChat(sb.ToString(), ChatMessageType.Broadcast));
        }
    }
}

using System;
using System.IO;
using System.Numerics;
using System.Text;

using ACE.Entity;

namespace ACE.Server.Network.Structure
{
    public class JumpPack
    {
        public float Extent;    // jump power 0-1
        public Vector3 Velocity;

        /// <summary>
        /// Where the client was, and which way it faced, when it left the ground.
        /// The client sends this between the velocity and the sequences. Null if the packet did not carry one.
        /// </summary>
        public Position Position;

        public ushort InstanceSequence;
        public ushort ServerControlSequence;
        public ushort TeleportSequence;
        public ushort ForcePositionSequence;

        /// <summary>
        /// Size in bytes of a position (cell, origin, rotation) plus the 4 sequences that follow it
        /// </summary>
        private const int PositionAndSequencesLength = 32 + 8;

        public JumpPack() { }

        public JumpPack(BinaryReader reader)
        {
            Extent = reader.ReadSingle();
            Velocity = reader.ReadVector3();

            // JawnTide: the jump packet is extent, velocity, position, 4 sequences.
            // Read the position when the packet is long enough to hold one; a shorter packet is read the old way.
            var remaining = reader.BaseStream.Length - reader.BaseStream.Position;

            if (remaining >= PositionAndSequencesLength)
            {
                var position = new Position(reader);

                if (IsSane(position))
                    Position = position;
            }

            InstanceSequence = reader.ReadUInt16();
            ServerControlSequence = reader.ReadUInt16();
            TeleportSequence = reader.ReadUInt16();
            ForcePositionSequence = reader.ReadUInt16();
        }

        /// <summary>
        /// Rejects a position that can't be a real one (bad numbers, no cell, a rotation that isn't a rotation)
        /// </summary>
        private static bool IsSane(Position position)
        {
            if (position.Cell == 0 || (position.Cell & 0xFFFF) == 0)
                return false;

            if (!float.IsFinite(position.PositionX) || !float.IsFinite(position.PositionY) || !float.IsFinite(position.PositionZ))
                return false;

            if (Math.Abs(position.PositionX) > 100000.0f || Math.Abs(position.PositionY) > 100000.0f || Math.Abs(position.PositionZ) > 100000.0f)
                return false;

            var rotation = position.Rotation;

            if (!float.IsFinite(rotation.X) || !float.IsFinite(rotation.Y) || !float.IsFinite(rotation.Z) || !float.IsFinite(rotation.W))
                return false;

            var length = rotation.Length();

            return length > 0.9f && length < 1.1f;
        }

        public override string ToString()
        {
            var sb = new StringBuilder();

            sb.AppendLine("Extent: " + Extent);
            sb.AppendLine("Velocity: " + Velocity);
            sb.AppendLine("Position: " + (Position != null ? Position.ToLOCString() : "none"));
            sb.AppendLine("InstanceSequence: " + InstanceSequence);
            sb.AppendLine("ServerControlSequence: " + ServerControlSequence);
            sb.AppendLine("TeleportSequence: " + TeleportSequence);
            sb.AppendLine("ForcePositionSequence: " + ForcePositionSequence);

            return sb.ToString();
        }
    }
}

using System;
using System.Security.Cryptography;
using System.Text;

namespace CyberHub.Utilities
{
    public static class PasswordHelper
    {
        /// <summary>
        /// Hash a password using SHA256 (hexadecimal format)
        /// </summary>
        public static string HashPassword(string password)
        {
            using (var sha = SHA256.Create())
            {
                var hashedBytes = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                var sb = new StringBuilder(hashedBytes.Length * 2);
                foreach (var b in hashedBytes)
                {
                    sb.AppendFormat("{0:x2}", b);
                }
                return sb.ToString();
            }
        }

        /// <summary>
        /// Verify a password against a hash
        /// </summary>
        public static bool VerifyPassword(string password, string hash)
        {
            var hashOfInput = HashPassword(password);
            return hashOfInput.Equals(hash, StringComparison.OrdinalIgnoreCase);
        }
    }
}
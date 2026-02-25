using System;
using System.Web;

namespace CyberHub.Utilities
{
    public static class SessionManager
    {
        private const string UserIdKey = "UserId";
        private const string UsernameKey = "Username";
        private const string DisplayNameKey = "DisplayName";
        private const string RoleIdKey = "RoleId";
        private const string LoginTimeKey = "LoginTime";

        public static void SetUserSession(int userId, string username, string displayName, int roleId)
        {
            HttpContext.Current.Session[UserIdKey] = userId;
            HttpContext.Current.Session[UsernameKey] = username;
            HttpContext.Current.Session[DisplayNameKey] = displayName;
            HttpContext.Current.Session[RoleIdKey] = roleId;
            HttpContext.Current.Session[LoginTimeKey] = DateTime.Now;
        }

        public static int? GetUserId()
        {
            return (int?)HttpContext.Current.Session[UserIdKey];
        }

        public static string GetUsername()
        {
            return (string)HttpContext.Current.Session[UsernameKey];
        }

        public static string GetDisplayName()
        {
            return (string)HttpContext.Current.Session[DisplayNameKey];
        }

        public static int? GetRoleId()
        {
            return (int?)HttpContext.Current.Session[RoleIdKey];
        }

        public static DateTime? GetLoginTime()
        {
            return (DateTime?)HttpContext.Current.Session[LoginTimeKey];
        }

        public static bool IsUserLoggedIn()
        {
            return GetUserId().HasValue;
        }

        public static void ClearSession()
        {
            HttpContext.Current.Session.Clear();
        }
    }
}
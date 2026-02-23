using System;
using ContosoUniversity.Models;
using Newtonsoft.Json;
using Microsoft.Extensions.Logging;

namespace ContosoUniversity.Services
{
    // TODO: Replace with modern message queue (Azure Service Bus, RabbitMQ, etc.)
    // System.Messaging (MSMQ) is not supported in .NET Core
    // This is a temporary stub implementation
    public class NotificationService
    {
        private readonly ILogger<NotificationService> _logger;

        public NotificationService(ILogger<NotificationService> logger = null)
        {
            _logger = logger;
            // TODO: Initialize modern message queue client here
        }

        public void SendNotification(string entityType, string entityId, EntityOperation operation, string userName = null)
        {
            SendNotification(entityType, entityId, null, operation, userName);
        }

        public void SendNotification(string entityType, string entityId, string entityDisplayName, EntityOperation operation, string userName = null)
        {
            try
            {
                var notification = new Notification
                {
                    EntityType = entityType,
                    EntityId = entityId,
                    Operation = operation.ToString(),
                    Message = GenerateMessage(entityType, entityId, entityDisplayName, operation),
                    CreatedAt = DateTime.Now,
                    CreatedBy = userName ?? "System",
                    IsRead = false
                };

                var jsonMessage = JsonConvert.SerializeObject(notification);
                
                // TODO: Send to modern message queue instead of MSMQ
                // For now, just log the notification
                _logger?.LogInformation($"Notification: {jsonMessage}");
                System.Diagnostics.Debug.WriteLine($"Notification: {jsonMessage}");
            }
            catch (Exception ex)
            {
                // Log error but don't break the main operation
                _logger?.LogError($"Failed to send notification: {ex.Message}");
                System.Diagnostics.Debug.WriteLine($"Failed to send notification: {ex.Message}");
            }
        }

        public Notification ReceiveNotification()
        {
            // TODO: Receive from modern message queue instead of MSMQ
            // For now, return null
            return null;
        }

        public void MarkAsRead(int notificationId)
        {
            // TODO: Implement with database persistence
        }

        private string GenerateMessage(string entityType, string entityId, string entityDisplayName, EntityOperation operation)
        {
            var displayText = !string.IsNullOrWhiteSpace(entityDisplayName) 
                ? $"{entityType} '{entityDisplayName}'" 
                : $"{entityType} (ID: {entityId})";

            switch (operation)
            {
                case EntityOperation.CREATE:
                    return $"New {displayText} has been created";
                case EntityOperation.UPDATE:
                    return $"{displayText} has been updated";
                case EntityOperation.DELETE:
                    return $"{displayText} has been deleted";
                default:
                    return $"{displayText} operation: {operation}";
            }
        }

        public void Dispose()
        {
            // TODO: Dispose modern message queue client
        }
    }
}

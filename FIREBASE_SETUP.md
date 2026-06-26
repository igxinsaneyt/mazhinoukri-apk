# Firebase Configuration Guide

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Add project"
3. Enter project name: `Mazhinoukri Jobs`
4. Follow the setup wizard

## Step 2: Add Android App

1. In Firebase Console, click "Add app" > Android
2. Enter package name: `com.mazhinoukri.jobs`
3. Download `google-services.json`
4. Place it in `android/app/` directory

## Step 3: Enable Firebase Cloud Messaging (FCM)

1. In Firebase Console, go to Project Settings
2. Click on "Cloud Messaging" tab
3. Note your Server Key (for backend notifications)

## Step 4: Set up Firebase Admin SDK (Backend)

To send push notifications when you publish new WordPress posts:

### Option A: Using WordPress Plugin

1. Install "Firebase Push Notification" plugin in WordPress
2. Configure with your Firebase Server Key
3. Set up automatic notifications on new post publish

### Option B: Custom Backend Script

Create a PHP script to send notifications:

```php
<?php
// send_notification.php

function sendFirebaseNotification($postId) {
    $serverKey = 'YOUR_FIREBASE_SERVER_KEY';
    $fcmUrl = 'https://fcm.googleapis.com/fcm/send';
    
    $post = get_post($postId);
    
    $notification = [
        'title' => 'New Job Posted!',
        'body' => $post->post_title,
        'icon' => 'ic_launcher',
        'sound' => 'default'
    ];
    
    $data = [
        'post_id' => $postId,
        'click_action' => 'FLUTTER_NOTIFICATION_CLICK'
    ];
    
    $fields = [
        'to' => '/topics/all_users',
        'notification' => $notification,
        'data' => $data,
        'priority' => 'high'
    ];
    
    $headers = [
        'Authorization: key=' . $serverKey,
        'Content-Type: application/json'
    ];
    
    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $fcmUrl);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($fields));
    
    $result = curl_exec($ch);
    curl_close($ch);
    
    return $result;
}

// Hook into WordPress publish action
add_action('publish_post', 'sendFirebaseNotification', 10, 1);
?>
```

## Step 5: Update App Config

Edit `lib/config/app_config.dart`:

```dart
static const String fcmServerKey = 'YOUR_ACTUAL_SERVER_KEY';
```

## Step 6: Test Notifications

1. Run the app
2. Publish a new post on WordPress
3. Check if notification appears

## Topics

The app subscribes to `all_users` topic by default. You can add more topics:

```dart
NotificationService.subscribeToTopic('job_alerts');
NotificationService.subscribeToTopic('results');
```

## Troubleshooting

- Ensure `google-services.json` is in correct location
- Check Firebase Console for delivery reports
- Verify app package name matches Firebase configuration
- Test with Firebase Console > Cloud Messaging > Send test message

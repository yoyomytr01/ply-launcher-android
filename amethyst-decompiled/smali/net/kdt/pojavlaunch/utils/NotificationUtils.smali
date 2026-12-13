.class public Lnet/kdt/pojavlaunch/utils/NotificationUtils;
.super Ljava/lang/Object;
.source "NotificationUtils.java"


# static fields
.field public static final NOTIFICATION_ID_DOWNLOAD_LISTENER:I = 0x3

.field public static final NOTIFICATION_ID_GAME_SERVICE:I = 0x2

.field public static final NOTIFICATION_ID_GAME_START:I = 0x5

.field public static final NOTIFICATION_ID_PROGRESS_SERVICE:I = 0x1

.field public static final NOTIFICATION_ID_SHOW_ERROR:I = 0x4

.field public static final PENDINGINTENT_CODE_DOWNLOAD_SERVICE:I = 0x3

.field public static final PENDINGINTENT_CODE_GAME_START:I = 0x5

.field public static final PENDINGINTENT_CODE_KILL_GAME_SERVICE:I = 0x2

.field public static final PENDINGINTENT_CODE_KILL_PROGRESS_SERVICE:I = 0x1

.field public static final PENDINGINTENT_CODE_SHOW_ERROR:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static sendBasicNotification(Landroid/content/Context;IILandroid/content/Intent;II)V
    .locals 3

    .line 30
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    const/high16 v0, 0x4000000

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 29
    :goto_0
    invoke-static {p0, p4, p3, v0}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p4

    .line 32
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 33
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    const v2, 0x7f100172

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v2, -0x1

    if-eq p1, v2, :cond_1

    .line 34
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    :cond_1
    if-eq p2, v2, :cond_2

    .line 35
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    :cond_2
    if-eqz p3, :cond_3

    .line 36
    invoke-virtual {v1, p4}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    :cond_3
    const p0, 0x7f0800a0

    .line 37
    invoke-virtual {v1, p0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    .line 39
    invoke-virtual {v1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    invoke-virtual {v0, p5, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

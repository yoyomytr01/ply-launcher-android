.class public Lnet/kdt/pojavlaunch/services/ProgressService;
.super Landroid/app/Service;
.source "ProgressService.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;


# instance fields
.field private mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

.field private notificationManagerCompat:Landroidx/core/app/NotificationManagerCompat;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method public static startService(Landroid/content/Context;)V
    .locals 2

    .line 36
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/services/ProgressService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 37
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onUpdateTaskCount$0$net-kdt-pojavlaunch-services-ProgressService(I)V
    .locals 4

    .line 0
    if-lez p1, :cond_0

    .line 96
    iget-object v0, p0, Lnet/kdt/pojavlaunch/services/ProgressService;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const p1, 0x7f1001d3

    invoke-virtual {p0, p1, v2}, Lnet/kdt/pojavlaunch/services/ProgressService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 97
    iget-object p1, p0, Lnet/kdt/pojavlaunch/services/ProgressService;->notificationManagerCompat:Landroidx/core/app/NotificationManagerCompat;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/services/ProgressService;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V

    goto :goto_0

    .line 99
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/ProgressService;->stopSelf()V

    :goto_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 4

    .line 44
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/ProgressService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->buildNotificationChannel(Landroid/content/Context;)V

    .line 45
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/ProgressService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/services/ProgressService;->notificationManagerCompat:Landroidx/core/app/NotificationManagerCompat;

    .line 46
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/ProgressService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lnet/kdt/pojavlaunch/services/ProgressService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 47
    const-string v1, "kill"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 49
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v1, v3, :cond_0

    const/high16 v1, 0x4000000

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 48
    :goto_0
    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 50
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    const-string v2, "channel_id"

    invoke-direct {v1, p0, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x7f1000dd

    .line 51
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/services/ProgressService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    const v2, 0x7f10017c

    .line 52
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/services/ProgressService;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x1080038

    invoke-virtual {v1, v3, v2, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const v1, 0x7f0800a0

    .line 53
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->setNotificationSilent()Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/services/ProgressService;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 89
    invoke-static {p0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->removeTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    const/4 p2, 0x2

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    .line 61
    const-string v0, "kill"

    invoke-virtual {p1, v0, p3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 62
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/ProgressService;->stopSelf()V

    .line 63
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    return p2

    .line 67
    :cond_0
    const-string p1, "ProgressService"

    const-string v0, "Started!"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    iget-object p1, p0, Lnet/kdt/pojavlaunch/services/ProgressService;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->getTaskCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    aput-object v0, v2, p3

    const v0, 0x7f1001d3

    invoke-virtual {p0, v0, v2}, Lnet/kdt/pojavlaunch/services/ProgressService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 69
    iget-object p1, p0, Lnet/kdt/pojavlaunch/services/ProgressService;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {p1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 70
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_1

    const/4 v0, -0x1

    .line 71
    invoke-static {p0, v1, p1, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Lnet/kdt/pojavlaunch/services/ProgressService;ILandroid/app/Notification;I)V

    goto :goto_0

    .line 73
    :cond_1
    invoke-virtual {p0, v1, p1}, Lnet/kdt/pojavlaunch/services/ProgressService;->startForeground(ILandroid/app/Notification;)V

    .line 75
    :goto_0
    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->getTaskCount()I

    move-result p1

    if-ge p1, v1, :cond_2

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/ProgressService;->stopSelf()V

    goto :goto_1

    .line 76
    :cond_2
    invoke-static {p0, p3}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->addTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;Z)V

    :goto_1
    return p2
.end method

.method public onUpdateTaskCount(I)V
    .locals 2

    .line 94
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v1, Lnet/kdt/pojavlaunch/services/ProgressService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/services/ProgressService$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/services/ProgressService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

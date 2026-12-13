.class public Lnet/kdt/pojavlaunch/services/GameService;
.super Landroid/app/Service;
.source "GameService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;
    }
.end annotation


# static fields
.field private static final sGameService:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mLocalBinder:Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lnet/kdt/pojavlaunch/services/GameService;->sGameService:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 25
    new-instance v0, Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/services/GameService;->mLocalBinder:Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 74
    iget-object p1, p0, Lnet/kdt/pojavlaunch/services/GameService;->mLocalBinder:Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;

    return-object p1
.end method

.method public onCreate()V
    .locals 1

    .line 29
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/GameService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->buildNotificationChannel(Landroid/content/Context;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .line 34
    const-string p2, "kill"

    const/4 p3, 0x0

    const/4 v0, 0x2

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 35
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/GameService;->stopSelf()V

    .line 36
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    return v0

    .line 39
    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/GameService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lnet/kdt/pojavlaunch/services/GameService;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    .line 40
    invoke-virtual {p1, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 42
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/high16 v2, 0x4000000

    if-lt p2, v1, :cond_1

    const/high16 p2, 0x4000000

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    .line 41
    :goto_0
    invoke-static {p0, v0, p1, p2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 43
    new-instance p2, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/MainActivity;

    invoke-direct {p2, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000

    .line 44
    invoke-virtual {p2, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p2

    .line 43
    invoke-static {p0, p3, p2, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    .line 47
    new-instance p3, Landroidx/core/app/NotificationCompat$Builder;

    const-string v1, "channel_id"

    invoke-direct {p3, p0, v1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v1, 0x7f1000dd

    .line 48
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/services/GameService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p3

    const v1, 0x7f100178

    .line 49
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/services/GameService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p3

    .line 50
    invoke-virtual {p3, p2}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p2

    const p3, 0x7f10017c

    .line 51
    invoke-virtual {p0, p3}, Lnet/kdt/pojavlaunch/services/GameService;->getString(I)Ljava/lang/String;

    move-result-object p3

    const v1, 0x1080038

    invoke-virtual {p2, v1, p3, p1}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    const p2, 0x7f0800a0

    .line 52
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 53
    invoke-virtual {p1}, Landroidx/core/app/NotificationCompat$Builder;->setNotificationSilent()Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 55
    invoke-virtual {p1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 56
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1d

    if-lt p2, p3, :cond_2

    const/4 p2, -0x1

    .line 57
    invoke-static {p0, v0, p1, p2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Lnet/kdt/pojavlaunch/services/GameService;ILandroid/app/Notification;I)V

    goto :goto_1

    .line 59
    :cond_2
    invoke-virtual {p0, v0, p1}, Lnet/kdt/pojavlaunch/services/GameService;->startForeground(ILandroid/app/Notification;)V

    :goto_1
    return v0
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 0

    .line 67
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/services/GameService;->stopSelf()V

    .line 68
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

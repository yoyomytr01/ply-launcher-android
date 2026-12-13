.class Lnet/kdt/pojavlaunch/utils/MCOptionUtils$1;
.super Landroid/os/FileObserver;
.source "MCOptionUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->setupFileObserver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/io/File;I)V
    .locals 0

    .line 136
    invoke-direct {p0, p1, p2}, Landroid/os/FileObserver;-><init>(Ljava/io/File;I)V

    return-void
.end method


# virtual methods
.method public onEvent(ILjava/lang/String;)V
    .locals 0

    .line 139
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->load()V

    .line 140
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->notifyListeners()V

    return-void
.end method

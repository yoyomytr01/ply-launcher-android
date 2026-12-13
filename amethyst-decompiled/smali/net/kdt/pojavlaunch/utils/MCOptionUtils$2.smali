.class Lnet/kdt/pojavlaunch/utils/MCOptionUtils$2;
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
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 144
    invoke-direct {p0, p1, p2}, Landroid/os/FileObserver;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public onEvent(ILjava/lang/String;)V
    .locals 0

    .line 147
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->load()V

    .line 148
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->notifyListeners()V

    return-void
.end method

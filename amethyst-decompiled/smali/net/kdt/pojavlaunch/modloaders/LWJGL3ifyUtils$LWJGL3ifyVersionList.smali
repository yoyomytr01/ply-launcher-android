.class public Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;
.super Ljava/lang/Object;
.source "LWJGL3ifyUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LWJGL3ifyVersionList"
.end annotation


# instance fields
.field public final brokenVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;",
            ">;"
        }
    .end annotation
.end field

.field public final supportedVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;",
            ">;",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;",
            ">;)V"
        }
    .end annotation

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 270
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;->supportedVersions:Ljava/util/List;

    .line 271
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;->brokenVersions:Ljava/util/List;

    return-void
.end method

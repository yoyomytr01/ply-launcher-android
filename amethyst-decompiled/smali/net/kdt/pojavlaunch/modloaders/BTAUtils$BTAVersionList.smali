.class public Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;
.super Ljava/lang/Object;
.source "BTAUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/BTAUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BTAVersionList"
.end annotation


# instance fields
.field public final nightlyVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;",
            ">;"
        }
    .end annotation
.end field

.field public final testedVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;",
            ">;"
        }
    .end annotation
.end field

.field public final untestedVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;",
            ">;",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;",
            ">;",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;",
            ">;)V"
        }
    .end annotation

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->testedVersions:Ljava/util/List;

    .line 138
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->untestedVersions:Ljava/util/List;

    .line 139
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->nightlyVersions:Ljava/util/List;

    return-void
.end method

.class public Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;
.super Ljava/lang/Object;
.source "BTAUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/BTAUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BTAVersion"
.end annotation


# instance fields
.field public final downloadUrl:Ljava/lang/String;

.field public final iconUrl:Ljava/lang/String;

.field public final versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;->versionName:Ljava/lang/String;

    .line 127
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;->downloadUrl:Ljava/lang/String;

    .line 128
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;->iconUrl:Ljava/lang/String;

    return-void
.end method

.class public Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;
.super Ljava/lang/Object;
.source "GLInfoUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/utils/GLInfoUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GLInfo"
.end annotation


# instance fields
.field public final glesMajorVersion:I

.field public final renderer:Ljava/lang/String;

.field public final vendor:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->vendor:Ljava/lang/String;

    .line 155
    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->renderer:Ljava/lang/String;

    .line 156
    iput p3, p0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->glesMajorVersion:I

    return-void
.end method


# virtual methods
.method public isAdreno()Z
    .locals 2

    .line 164
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->renderer:Ljava/lang/String;

    const-string v1, "Adreno"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->vendor:Ljava/lang/String;

    const-string v1, "Qualcomm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

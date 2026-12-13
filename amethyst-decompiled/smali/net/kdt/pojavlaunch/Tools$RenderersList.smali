.class public Lnet/kdt/pojavlaunch/Tools$RenderersList;
.super Ljava/lang/Object;
.source "Tools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/Tools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RenderersList"
.end annotation


# instance fields
.field public final rendererDisplayNames:[Ljava/lang/String;

.field public final rendererIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1724
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1725
    iput-object p1, p0, Lnet/kdt/pojavlaunch/Tools$RenderersList;->rendererIds:Ljava/util/List;

    .line 1726
    iput-object p2, p0, Lnet/kdt/pojavlaunch/Tools$RenderersList;->rendererDisplayNames:[Ljava/lang/String;

    return-void
.end method

.class public Lnet/kdt/pojavlaunch/JAssets;
.super Ljava/lang/Object;
.source "JAssets.java"


# instance fields
.field public mapToResources:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "map_to_resources"
    .end annotation
.end field

.field public objects:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/kdt/pojavlaunch/JAssetInfo;",
            ">;"
        }
    .end annotation
.end field

.field public virtual:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

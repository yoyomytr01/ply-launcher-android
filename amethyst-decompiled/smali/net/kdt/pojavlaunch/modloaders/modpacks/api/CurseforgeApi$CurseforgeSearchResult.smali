.class Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;
.super Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
.source "CurseforgeApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CurseforgeSearchResult"
.end annotation


# instance fields
.field previousOffset:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 317
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;-><init>()V

    return-void
.end method

.class Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;
.super Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
.source "ModrinthApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ModrinthSearchResult"
.end annotation


# instance fields
.field previousOffset:I

.field final synthetic this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 207
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;-><init>()V

    return-void
.end method

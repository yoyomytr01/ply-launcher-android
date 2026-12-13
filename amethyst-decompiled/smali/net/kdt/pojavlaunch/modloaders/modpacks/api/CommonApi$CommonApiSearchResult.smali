.class Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;
.super Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
.source "CommonApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CommonApiSearchResult"
.end annotation


# instance fields
.field searchResults:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 235
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;-><init>()V

    .line 236
    invoke-static {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->access$100(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    move-result-object p1

    array-length p1, p1

    new-array p1, p1, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;->searchResults:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    return-void
.end method

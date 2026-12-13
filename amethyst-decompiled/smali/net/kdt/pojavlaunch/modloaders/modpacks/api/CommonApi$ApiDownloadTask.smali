.class Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;
.super Ljava/lang/Object;
.source "CommonApi.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ApiDownloadTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;",
        ">;"
    }
.end annotation


# instance fields
.field private final mModApi:I

.field private final mPreviousPageResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

.field private final mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;


# direct methods
.method private constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;ILnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 223
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    iput p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;->mModApi:I

    .line 225
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    .line 226
    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;->mPreviousPageResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    return-void
.end method

.method synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;ILnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$1;)V
    .locals 0

    .line 218
    invoke-direct {p0, p1, p2, p3, p4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;ILnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 218
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;->call()Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    move-result-object v0

    return-object v0
.end method

.method public call()Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
    .locals 3

    .line 231
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->access$100(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    move-result-object v0

    iget v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;->mModApi:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;->mPreviousPageResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    invoke-interface {v0, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    move-result-object v0

    return-object v0
.end method

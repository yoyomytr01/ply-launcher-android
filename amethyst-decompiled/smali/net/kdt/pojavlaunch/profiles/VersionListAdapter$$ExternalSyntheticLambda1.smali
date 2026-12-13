.class public final synthetic Lnet/kdt/pojavlaunch/profiles/VersionListAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/FilteredSubList$BasicPredicate;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    check-cast p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->lambda$new$1(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Z

    move-result p1

    return p1
.end method

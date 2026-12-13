.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;
.super Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;
.source "ModDetail.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;
    }
.end annotation


# instance fields
.field public dependencies:[[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

.field public mcVersionNames:[Ljava/lang/String;

.field public versionHashes:[Ljava/lang/String;

.field public versionIds:[Ljava/lang/String;

.field public versionNames:[Ljava/lang/String;

.field public versionUrls:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;)V
    .locals 7

    .line 18
    iget v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->apiSource:I

    iget-boolean v2, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->isModpack:Z

    iget-object v3, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->id:Ljava/lang/String;

    iget-object v4, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->title:Ljava/lang/String;

    iget-object v5, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->description:Ljava/lang/String;

    iget-object v6, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->imageUrl:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionNames:[Ljava/lang/String;

    .line 20
    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->mcVersionNames:[Ljava/lang/String;

    .line 21
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionIds:[Ljava/lang/String;

    .line 22
    iput-object p5, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionUrls:[Ljava/lang/String;

    .line 23
    iput-object p6, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionHashes:[Ljava/lang/String;

    .line 24
    iput-object p7, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->dependencies:[[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    const/4 p1, 0x0

    .line 27
    :goto_0
    array-length p3, p2

    if-ge p1, p3, :cond_1

    .line 28
    aget-object p3, p2, p1

    aget-object p5, p4, p1

    invoke-virtual {p3, p5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_0

    .line 29
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object p5, p2, p1

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, " - "

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p5, p4, p1

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    aput-object p3, p2, p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ModDetail{versionNames="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionNames:[Ljava/lang/String;

    .line 37
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mcVersionNames="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->mcVersionNames:[Ljava/lang/String;

    .line 38
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", versionIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionIds:[Ljava/lang/String;

    .line 39
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", versionUrls="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionUrls:[Ljava/lang/String;

    .line 40
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', title=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', description=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', imageUrl=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->imageUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', apiSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->apiSource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isModpack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->isModpack:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

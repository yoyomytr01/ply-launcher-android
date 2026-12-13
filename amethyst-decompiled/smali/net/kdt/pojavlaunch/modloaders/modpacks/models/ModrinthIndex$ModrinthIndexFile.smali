.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;
.super Ljava/lang/Object;
.source "ModrinthIndex.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ModrinthIndexFile"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile$ModrinthIndexFileHashes;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile$ModrinthIndexFileEnv;
    }
.end annotation


# instance fields
.field public downloads:[Ljava/lang/String;

.field public env:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile$ModrinthIndexFileEnv;

.field public fileSize:I

.field public hashes:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile$ModrinthIndexFileHashes;

.field public path:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ModrinthIndexFile{path=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', downloads="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;->downloads:[Ljava/lang/String;

    .line 41
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", fileSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;->fileSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hashes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;->hashes:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile$ModrinthIndexFileHashes;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;
.super Ljava/lang/Object;
.source "ModDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileInfo"
.end annotation


# instance fields
.field public final relativePath:Ljava/lang/String;

.field public final sha1:Ljava/lang/String;

.field public final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;->url:Ljava/lang/String;

    .line 173
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;->relativePath:Ljava/lang/String;

    .line 174
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;->sha1:Ljava/lang/String;

    return-void
.end method

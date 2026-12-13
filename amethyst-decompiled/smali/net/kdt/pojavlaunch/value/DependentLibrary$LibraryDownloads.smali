.class public Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;
.super Ljava/lang/Object;
.source "DependentLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/value/DependentLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LibraryDownloads"
.end annotation


# instance fields
.field public final artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    return-void
.end method

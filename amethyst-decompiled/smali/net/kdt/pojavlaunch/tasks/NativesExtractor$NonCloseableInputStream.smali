.class Lnet/kdt/pojavlaunch/tasks/NativesExtractor$NonCloseableInputStream;
.super Ljava/io/FilterInputStream;
.source "NativesExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/tasks/NativesExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NonCloseableInputStream"
.end annotation


# direct methods
.method protected constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 108
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    return-void
.end method

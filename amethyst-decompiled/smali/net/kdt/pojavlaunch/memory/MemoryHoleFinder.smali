.class public Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;
.super Ljava/lang/Object;
.source "MemoryHoleFinder.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/memory/SelfMapsParser$Callback;


# instance fields
.field private final mAddressingLimit:J

.field private mLargestHole:J

.field private mPreviousEnd:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 6
    iput-wide v0, p0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->mPreviousEnd:J

    const-wide/16 v0, -0x1

    .line 7
    iput-wide v0, p0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->mLargestHole:J

    .line 8
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->getAddressSpaceLimit()J

    move-result-wide v0

    iput-wide v0, p0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->mAddressingLimit:J

    return-void
.end method


# virtual methods
.method public getLargestHole()J
    .locals 2

    .line 20
    iget-wide v0, p0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->mLargestHole:J

    return-wide v0
.end method

.method public process(JJLjava/lang/String;)Z
    .locals 6

    .line 11
    iget-wide v0, p0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->mAddressingLimit:J

    cmp-long p5, p1, v0

    if-ltz p5, :cond_0

    move-wide p1, v0

    .line 12
    :cond_0
    iget-wide v2, p0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->mPreviousEnd:J

    sub-long v2, p1, v2

    .line 13
    iget-wide v4, p0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->mLargestHole:J

    cmp-long p5, v4, v2

    if-gez p5, :cond_1

    iput-wide v2, p0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->mLargestHole:J

    :cond_1
    cmp-long p5, p1, v0

    if-nez p5, :cond_2

    const/4 p1, 0x0

    return p1

    .line 15
    :cond_2
    iput-wide p3, p0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->mPreviousEnd:J

    const/4 p1, 0x1

    return p1
.end method

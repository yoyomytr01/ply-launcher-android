.class public Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;
.super Ljava/lang/Object;
.source "SpeedCalculator.java"


# instance fields
.field private mIndex:I

.field private mLastBytes:J

.field private mLastMillis:J

.field private final mPreviousInputs:[D

.field private mSum:D


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x40

    .line 14
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-array p1, p1, [D

    iput-object p1, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mPreviousInputs:[D

    return-void
.end method

.method private addToAverage(D)D
    .locals 6

    .line 22
    iget-wide v0, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mSum:D

    iget-object v2, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mPreviousInputs:[D

    iget v3, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mIndex:I

    aget-wide v4, v2, v3

    sub-double/2addr v0, v4

    add-double/2addr v0, p1

    .line 23
    iput-wide v0, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mSum:D

    .line 24
    aput-wide p1, v2, v3

    add-int/lit8 v3, v3, 0x1

    .line 25
    iput v3, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mIndex:I

    array-length p1, v2

    if-ne v3, p1, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mIndex:I

    .line 26
    :cond_0
    array-length p1, v2

    int-to-double p1, p1

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double v2, p1, v2

    add-double/2addr v0, v2

    div-double/2addr v0, p1

    return-wide v0
.end method


# virtual methods
.method public feed(J)D
    .locals 6

    .line 36
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 37
    iget-wide v2, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mLastBytes:J

    sub-long v2, p1, v2

    .line 38
    iget-wide v4, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mLastMillis:J

    sub-long v4, v0, v4

    .line 39
    iput-wide p1, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mLastBytes:J

    .line 40
    iput-wide v0, p0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->mLastMillis:J

    long-to-double p1, v2

    long-to-double v0, v4

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    div-double/2addr p1, v0

    .line 42
    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->addToAverage(D)D

    move-result-wide p1

    return-wide p1
.end method

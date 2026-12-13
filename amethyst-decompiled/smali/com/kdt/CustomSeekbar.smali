.class public Lcom/kdt/CustomSeekbar;
.super Landroid/widget/SeekBar;
.source "CustomSeekbar.java"


# instance fields
.field private mIncrement:I

.field private final mInternalListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mMin:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lcom/kdt/CustomSeekbar;->mMin:I

    const/4 p1, 0x1

    .line 20
    iput p1, p0, Lcom/kdt/CustomSeekbar;->mIncrement:I

    .line 23
    new-instance p1, Lcom/kdt/CustomSeekbar$1;

    invoke-direct {p1, p0}, Lcom/kdt/CustomSeekbar$1;-><init>(Lcom/kdt/CustomSeekbar;)V

    iput-object p1, p0, Lcom/kdt/CustomSeekbar;->mInternalListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    const/4 p1, 0x0

    .line 73
    invoke-virtual {p0, p1}, Lcom/kdt/CustomSeekbar;->setup(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lcom/kdt/CustomSeekbar;->mMin:I

    const/4 p1, 0x1

    .line 20
    iput p1, p0, Lcom/kdt/CustomSeekbar;->mIncrement:I

    .line 23
    new-instance p1, Lcom/kdt/CustomSeekbar$1;

    invoke-direct {p1, p0}, Lcom/kdt/CustomSeekbar$1;-><init>(Lcom/kdt/CustomSeekbar;)V

    iput-object p1, p0, Lcom/kdt/CustomSeekbar;->mInternalListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 78
    invoke-virtual {p0, p2}, Lcom/kdt/CustomSeekbar;->setup(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 82
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lcom/kdt/CustomSeekbar;->mMin:I

    const/4 p1, 0x1

    .line 20
    iput p1, p0, Lcom/kdt/CustomSeekbar;->mIncrement:I

    .line 23
    new-instance p1, Lcom/kdt/CustomSeekbar$1;

    invoke-direct {p1, p0}, Lcom/kdt/CustomSeekbar$1;-><init>(Lcom/kdt/CustomSeekbar;)V

    iput-object p1, p0, Lcom/kdt/CustomSeekbar;->mInternalListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 83
    invoke-virtual {p0, p2}, Lcom/kdt/CustomSeekbar;->setup(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/kdt/CustomSeekbar;)I
    .locals 0

    .line 18
    iget p0, p0, Lcom/kdt/CustomSeekbar;->mMin:I

    return p0
.end method

.method static synthetic access$100(Lcom/kdt/CustomSeekbar;I)I
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/kdt/CustomSeekbar;->applyIncrement(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/kdt/CustomSeekbar;)Landroid/widget/SeekBar$OnSeekBarChangeListener;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/kdt/CustomSeekbar;->mListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    return-object p0
.end method

.method private applyIncrement(I)I
    .locals 2

    .line 158
    iget v0, p0, Lcom/kdt/CustomSeekbar;->mIncrement:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    return p1

    .line 160
    :cond_0
    div-int/2addr p1, v0

    mul-int p1, p1, v0

    return p1
.end method


# virtual methods
.method public declared-synchronized getProgress()I
    .locals 2

    monitor-enter p0

    .line 107
    :try_start_0
    invoke-super {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    iget v1, p0, Lcom/kdt/CustomSeekbar;->mMin:I

    add-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/kdt/CustomSeekbar;->applyIncrement(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method synthetic lambda$setup$0$com-kdt-CustomSeekbar()V
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/kdt/CustomSeekbar;->mInternalListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-super {p0, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method synthetic lambda$setup$1$com-kdt-CustomSeekbar()V
    .locals 1

    .line 144
    invoke-super {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-super {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 145
    new-instance v0, Lcom/kdt/CustomSeekbar$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/kdt/CustomSeekbar$$ExternalSyntheticLambda1;-><init>(Lcom/kdt/CustomSeekbar;)V

    invoke-virtual {p0, v0}, Lcom/kdt/CustomSeekbar;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setIncrement(I)V
    .locals 0

    .line 87
    iput p1, p0, Lcom/kdt/CustomSeekbar;->mIncrement:I

    return-void
.end method

.method public declared-synchronized setMin(I)V
    .locals 2

    monitor-enter p0

    .line 112
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 113
    invoke-super {p0, v0}, Landroid/widget/SeekBar;->setMin(I)V

    .line 115
    :cond_0
    iput p1, p0, Lcom/kdt/CustomSeekbar;->mMin:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/kdt/CustomSeekbar;->mListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    return-void
.end method

.method public declared-synchronized setProgress(I)V
    .locals 1

    monitor-enter p0

    .line 97
    :try_start_0
    iget v0, p0, Lcom/kdt/CustomSeekbar;->mMin:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/kdt/CustomSeekbar;->applyIncrement(I)I

    move-result p1

    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public setProgress(IZ)V
    .locals 1

    .line 102
    iget v0, p0, Lcom/kdt/CustomSeekbar;->mMin:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/kdt/CustomSeekbar;->applyIncrement(I)I

    move-result p1

    invoke-super {p0, p1, p2}, Landroid/widget/SeekBar;->setProgress(IZ)V

    return-void
.end method

.method public setRange(II)V
    .locals 0

    .line 91
    iput p1, p0, Lcom/kdt/CustomSeekbar;->mMin:I

    sub-int/2addr p2, p1

    .line 92
    invoke-virtual {p0, p2}, Lcom/kdt/CustomSeekbar;->setMax(I)V

    return-void
.end method

.method public setup(Landroid/util/AttributeSet;)V
    .locals 5

    .line 130
    invoke-virtual {p0}, Lcom/kdt/CustomSeekbar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lnet/kdt/pojavlaunch/R$styleable;->CustomSeekbar:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x1

    .line 131
    :try_start_0
    invoke-virtual {p1, v0, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/kdt/CustomSeekbar;->setIncrement(I)V

    const/4 v1, 0x0

    .line 132
    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    .line 133
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v3, v4, :cond_0

    .line 134
    invoke-super {p0, v1}, Landroid/widget/SeekBar;->setMin(I)V

    .line 136
    :cond_0
    invoke-super {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v1

    invoke-virtual {p0, v2, v1}, Lcom/kdt/CustomSeekbar;->setRange(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    .line 137
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 141
    :cond_1
    invoke-super {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    if-nez p1, :cond_2

    .line 142
    invoke-super {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/2addr p1, v0

    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 143
    new-instance p1, Lcom/kdt/CustomSeekbar$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/kdt/CustomSeekbar$$ExternalSyntheticLambda0;-><init>(Lcom/kdt/CustomSeekbar;)V

    invoke-virtual {p0, p1}, Lcom/kdt/CustomSeekbar;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 148
    :cond_2
    iget-object p1, p0, Lcom/kdt/CustomSeekbar;->mInternalListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    :goto_0
    return-void

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_3

    .line 130
    :try_start_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v0
.end method

.class public Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;
.super Landroidx/preference/SeekBarPreference;
.source "CustomSeekBarPreference.java"


# instance fields
.field private final mIncrement:I

.field private mMin:I

.field private mSuffix:Ljava/lang/String;

.field private mTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x7f0401ff

    .line 45
    invoke-direct {p0, p1, p2, v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, p2, p3, v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    .line 32
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/preference/SeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 21
    const-string v0, ""

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mSuffix:Ljava/lang/String;

    .line 33
    sget-object v0, Lnet/kdt/pojavlaunch/R$styleable;->SeekBarPreference:[I

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x3

    const/4 p3, 0x0

    .line 35
    :try_start_0
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mMin:I

    const/4 p2, 0x4

    .line 36
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mIncrement:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 37
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_0
    return-void

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_1

    .line 33
    :try_start_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p2
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)I
    .locals 0

    .line 18
    iget p0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mMin:I

    return p0
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)Landroid/widget/TextView;
    .locals 0

    .line 18
    iget-object p0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->updateTextViewWithSuffix()V

    return-void
.end method

.method private updateTextViewWithSuffix()V
    .locals 5

    .line 127
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mSuffix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 128
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mSuffix:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const-string v1, "%s%s"

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroidx/preference/PreferenceViewHolder;)V
    .locals 2

    .line 62
    invoke-super {p0, p1}, Landroidx/preference/SeekBarPreference;->onBindViewHolder(Landroidx/preference/PreferenceViewHolder;)V

    const v0, 0x1020016

    .line 63
    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceViewHolder;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, -0x1

    .line 64
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const v0, 0x7f0a01d5

    .line 66
    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceViewHolder;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mTextView:Landroid/widget/TextView;

    const/4 v1, 0x2

    .line 67
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAlignment(I)V

    const v0, 0x7f0a01d4

    .line 68
    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceViewHolder;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    .line 70
    new-instance v0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;-><init>(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 99
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->updateTextViewWithSuffix()V

    return-void
.end method

.method public setMaxKeepIncrement(I)V
    .locals 0

    .line 121
    invoke-super {p0, p1}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 122
    iget p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mIncrement:I

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSeekBarIncrement(I)V

    return-void
.end method

.method public setMin(I)V
    .locals 1

    .line 55
    invoke-super {p0, p1}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 56
    iget v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mMin:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mMin:I

    :cond_0
    return-void
.end method

.method public setRange(II)V
    .locals 0

    .line 116
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setMin(I)V

    .line 117
    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setMaxKeepIncrement(I)V

    return-void
.end method

.method public setSuffix(Ljava/lang/String;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->mSuffix:Ljava/lang/String;

    return-void
.end method

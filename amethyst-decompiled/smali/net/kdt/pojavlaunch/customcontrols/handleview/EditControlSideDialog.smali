.class public Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;
.super Lcom/kdt/SideDialogView;
.source "EditControlSideDialog.java"


# instance fields
.field public internalChanges:Z

.field private mAbsoluteTrackingSwitch:Landroid/widget/Switch;

.field private mAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mAlphaPercentTextView:Landroid/widget/TextView;

.field private mAlphaSeekbar:Landroid/widget/SeekBar;

.field private mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

.field private mCornerRadiusPercentTextView:Landroid/widget/TextView;

.field private mCornerRadiusSeekbar:Landroid/widget/SeekBar;

.field private mCornerRadiusTextView:Landroid/widget/TextView;

.field private mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

.field private mDisplayInGameCheckbox:Landroid/widget/CheckBox;

.field private mDisplayInMenuCheckbox:Landroid/widget/CheckBox;

.field private mForwardLockSwitch:Landroid/widget/Switch;

.field private mHeightEditText:Landroid/widget/EditText;

.field private final mKeycodeSpinners:[Landroid/widget/Spinner;

.field private final mKeycodeTextviews:[Landroid/widget/TextView;

.field private final mLayoutChangedListener:Landroid/view/View$OnLayoutChangeListener;

.field private mMappingTextView:Landroid/widget/TextView;

.field private mNameEditText:Landroid/widget/EditText;

.field private mNameTextView:Landroid/widget/TextView;

.field private mOrientationSpinner:Landroid/widget/Spinner;

.field private mOrientationTextView:Landroid/widget/TextView;

.field private final mParent:Landroid/view/ViewGroup;

.field private mPassthroughSwitch:Landroid/widget/Switch;

.field private mSelectBackgroundColor:Landroid/widget/TextView;

.field private mSelectStrokeColor:Landroid/widget/TextView;

.field private mSizeTextview:Landroid/widget/TextView;

.field private mSizeXTextView:Landroid/widget/TextView;

.field private mSpecialArray:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mStrokePercentTextView:Landroid/widget/TextView;

.field private mStrokeWidthSeekbar:Landroid/widget/SeekBar;

.field private mSwipeableSwitch:Landroid/widget/Switch;

.field private mToggleSwitch:Landroid/widget/Switch;

.field private mVisibilityTextView:Landroid/widget/TextView;

.field private mWidthEditText:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0d0023

    .line 83
    invoke-direct {p0, p1, p2, v0}, Lcom/kdt/SideDialogView;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;I)V

    const/4 p1, 0x4

    .line 41
    new-array v0, p1, [Landroid/widget/Spinner;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    .line 43
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mLayoutChangedListener:Landroid/view/View$OnLayoutChangeListener;

    .line 66
    new-array p1, p1, [Landroid/widget/TextView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeTextviews:[Landroid/widget/TextView;

    .line 84
    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mParent:Landroid/view/ViewGroup;

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)Landroid/widget/EditText;
    .locals 0

    .line 39
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mWidthEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;Ljava/lang/String;)F
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->safeParseFloat(Ljava/lang/String;)F

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)Landroid/widget/EditText;
    .locals 0

    .line 39
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mHeightEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method private bindLayout()V
    .locals 7

    .line 294
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00e3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mNameEditText:Landroid/widget/EditText;

    .line 295
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00ea

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mWidthEditText:Landroid/widget/EditText;

    .line 296
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00eb

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mHeightEditText:Landroid/widget/EditText;

    .line 297
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a007f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mToggleSwitch:Landroid/widget/Switch;

    .line 298
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a007d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mPassthroughSwitch:Landroid/widget/Switch;

    .line 299
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a007e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSwipeableSwitch:Landroid/widget/Switch;

    .line 300
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a0077

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mForwardLockSwitch:Landroid/widget/Switch;

    .line 301
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a0076

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAbsoluteTrackingSwitch:Landroid/widget/Switch;

    .line 302
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v2, 0x7f0a00db

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 303
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v3, 0x7f0a00dc

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 304
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v4, 0x7f0a00dd

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    .line 305
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v5, 0x7f0a00de

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    const/4 v5, 0x3

    aput-object v1, v0, v5

    .line 306
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeTextviews:[Landroid/widget/TextView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v6, 0x7f0a015c

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    aput-object v1, v0, v2

    .line 307
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeTextviews:[Landroid/widget/TextView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v2, 0x7f0a015d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    aput-object v1, v0, v3

    .line 308
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeTextviews:[Landroid/widget/TextView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v2, 0x7f0a015e

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    aput-object v1, v0, v4

    .line 309
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeTextviews:[Landroid/widget/TextView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v2, 0x7f0a015f

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    aput-object v1, v0, v5

    .line 310
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00e5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationSpinner:Landroid/widget/Spinner;

    .line 311
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00ef

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mStrokeWidthSeekbar:Landroid/widget/SeekBar;

    .line 312
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00d0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusSeekbar:Landroid/widget/SeekBar;

    .line 313
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00cd

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAlphaSeekbar:Landroid/widget/SeekBar;

    .line 314
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00cc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSelectBackgroundColor:Landroid/widget/TextView;

    .line 315
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00ee

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSelectStrokeColor:Landroid/widget/TextView;

    .line 316
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00f1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mStrokePercentTextView:Landroid/widget/TextView;

    .line 317
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00cf

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAlphaPercentTextView:Landroid/widget/TextView;

    .line 318
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00d2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusPercentTextView:Landroid/widget/TextView;

    .line 319
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a023b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDisplayInGameCheckbox:Landroid/widget/CheckBox;

    .line 320
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a023c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDisplayInMenuCheckbox:Landroid/widget/CheckBox;

    .line 323
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00df

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mMappingTextView:Landroid/widget/TextView;

    .line 324
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00e6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationTextView:Landroid/widget/TextView;

    .line 325
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00e4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mNameTextView:Landroid/widget/TextView;

    .line 326
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00d1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusTextView:Landroid/widget/TextView;

    .line 327
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a023d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mVisibilityTextView:Landroid/widget/TextView;

    .line 328
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00ec

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSizeTextview:Landroid/widget/TextView;

    .line 329
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00ed

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSizeXTextView:Landroid/widget/TextView;

    return-void
.end method

.method private buildColorSelector()V
    .locals 4

    .line 101
    new-instance v0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mParent:Landroid/view/ViewGroup;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    return-void
.end method

.method private loadAdapter()V
    .locals 6

    .line 265
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0d003a

    invoke-direct {v0, v1, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAdapter:Landroid/widget/ArrayAdapter;

    .line 266
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->buildSpecialButtonArray()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSpecialArray:Ljava/util/List;

    .line 268
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v1, v0}, Landroid/widget/ArrayAdapter;->addAll(Ljava/util/Collection;)V

    .line 269
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAdapter:Landroid/widget/ArrayAdapter;

    invoke-static {}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->generateKeyName()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 270
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAdapter:Landroid/widget/ArrayAdapter;

    const v1, 0x109000f

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 272
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v0, v3

    .line 273
    iget-object v5, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 277
    :cond_0
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x1090008

    invoke-direct {v0, v2, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 278
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->getOrientations()[Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 279
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 281
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationSpinner:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method private safeParseFloat(Ljava/lang/String;)F
    .locals 1

    .line 481
    :try_start_0
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 483
    const-string v0, "EditControlPopup"

    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 p1, -0x40800000    # -1.0f

    :goto_0
    return p1
.end method

.method private setDefaultVisibilitySetting()V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 285
    :goto_0
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 286
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDialogContent:Landroid/view/View;

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 288
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    array-length v2, v1

    :goto_1
    if-ge v0, v2, :cond_1

    aget-object v3, v1, v0

    const/4 v4, 0x4

    .line 289
    invoke-virtual {v3, v4}, Landroid/widget/Spinner;->setVisibility(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static setPercentageText(Landroid/widget/TextView;I)V
    .locals 3

    .line 147
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const p1, 0x7f100183

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setupRealTimeListeners()V
    .locals 3

    .line 338
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mNameEditText:Landroid/widget/EditText;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 347
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mWidthEditText:Landroid/widget/EditText;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda20;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 361
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mHeightEditText:Landroid/widget/EditText;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 375
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSwipeableSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 379
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mToggleSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 383
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mPassthroughSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 387
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mForwardLockSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 393
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAbsoluteTrackingSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 400
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAlphaSeekbar:Landroid/widget/SeekBar;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 407
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mStrokeWidthSeekbar:Landroid/widget/SeekBar;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda8;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 414
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusSeekbar:Landroid/widget/SeekBar;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda11;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const/4 v0, 0x0

    .line 422
    :goto_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 424
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeTextviews:[Landroid/widget/TextView;

    aget-object v1, v1, v0

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda13;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 426
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    aget-object v1, v1, v0

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda14;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;I)V

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 439
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationSpinner:Landroid/widget/Spinner;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda15;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 449
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDisplayInGameCheckbox:Landroid/widget/CheckBox;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda16;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 454
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDisplayInMenuCheckbox:Landroid/widget/CheckBox;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda17;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 459
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSelectStrokeColor:Landroid/widget/TextView;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda18;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 468
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSelectBackgroundColor:Landroid/widget/TextView;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda19;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public adaptPanelPosition()V
    .locals 3

    .line 137
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDisplaying:Z

    if-eqz v0, :cond_1

    .line 138
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getX()F

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    div-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 139
    :goto_0
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->appear(Z)V

    .line 140
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->isDisplaying()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 141
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda12;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;Z)V

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public appearColor(ZI)V
    .locals 2

    .line 108
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    const/4 p2, -0x1

    :cond_0
    invoke-virtual {v0, p1, p2}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->show(ZI)V

    return-void
.end method

.method public disappearColor()V
    .locals 2

    .line 115
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->disappear(Z)V

    return-void
.end method

.method public disappearLayer()Z
    .locals 2

    .line 124
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->isDisplaying()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->disappearColor()V

    return v1

    .line 128
    :cond_0
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->disappear(Z)V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$adaptPanelPosition$0$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Z)V
    .locals 1

    .line 141
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->bgColor:I

    invoke-virtual {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->appearColor(ZI)V

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$1$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/text/Editable;)V
    .locals 2

    .line 339
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz v0, :cond_0

    return-void

    .line 341
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->name:Ljava/lang/String;

    .line 344
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Z)V

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$10$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 408
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 409
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mStrokeWidthSeekbar:Landroid/widget/SeekBar;

    invoke-virtual {p3}, Landroid/widget/SeekBar;->getProgress()I

    move-result p3

    int-to-float p3, p3

    const/high16 v0, 0x41200000    # 10.0f

    div-float/2addr p3, v0

    iput p3, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    .line 410
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setBackground()V

    .line 411
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mStrokePercentTextView:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->setPercentageText(Landroid/widget/TextView;I)V

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$11$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 415
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 416
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusSeekbar:Landroid/widget/SeekBar;

    invoke-virtual {p3}, Landroid/widget/SeekBar;->getProgress()I

    move-result p3

    int-to-float p3, p3

    iput p3, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->cornerRadius:F

    .line 417
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setBackground()V

    .line 418
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusPercentTextView:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->setPercentageText(Landroid/widget/TextView;I)V

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$12$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(ILandroid/view/View;)V
    .locals 0

    .line 424
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    aget-object p1, p2, p1

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$13$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(ILandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 429
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSpecialArray:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p4, p2, :cond_0

    .line 430
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p2

    iget-object p2, p2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    aget-object p3, p3, p1

    invoke-virtual {p3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p3

    iget-object p4, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSpecialArray:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    sub-int/2addr p3, p4

    aput p3, p2, p1

    goto :goto_0

    .line 432
    :cond_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p2

    iget-object p2, p2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    aget-object p3, p3, p1

    invoke-virtual {p3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p3

    iget-object p4, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSpecialArray:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    sub-int/2addr p3, p4

    invoke-static {p3}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getValueByIndex(I)S

    move-result p3

    aput p3, p2, p1

    .line 434
    :goto_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeTextviews:[Landroid/widget/TextView;

    aget-object p2, p2, p1

    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    aget-object p1, p3, p1

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$14$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 443
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    instance-of p2, p1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    if-eqz p2, :cond_0

    .line 444
    check-cast p1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationSpinner:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    invoke-static {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->intToOrientation(I)Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    move-result-object p2

    iput-object p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    .line 445
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    check-cast p1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->syncButtons()V

    :cond_0
    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$15$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 450
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 451
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInGame:Z

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$16$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 455
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 456
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInMenu:Z

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$17$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(I)V
    .locals 1

    .line 462
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iput p1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeColor:I

    .line 463
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setBackground()V

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$18$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/view/View;)V
    .locals 1

    .line 460
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->setAlphaEnabled(Z)V

    .line 461
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda10;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->setColorSelectionListener(Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;)V

    .line 465
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->isAtRight()Z

    move-result p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeColor:I

    invoke-virtual {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->appearColor(ZI)V

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$19$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(I)V
    .locals 1

    .line 471
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iput p1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->bgColor:I

    .line 472
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setBackground()V

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$2$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/text/Editable;)V
    .locals 1

    .line 348
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz v0, :cond_0

    return-void

    .line 350
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->safeParseFloat(Ljava/lang/String;)F

    move-result p1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_2

    .line 352
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setWidth(F)V

    .line 353
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    instance-of v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    if-eqz v0, :cond_1

    .line 355
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setHeight(F)V

    .line 357
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->updateProperties()V

    :cond_2
    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$20$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/view/View;)V
    .locals 1

    .line 469
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->setAlphaEnabled(Z)V

    .line 470
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda9;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->setColorSelectionListener(Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;)V

    .line 474
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->isAtRight()Z

    move-result p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->bgColor:I

    invoke-virtual {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->appearColor(ZI)V

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$3$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/text/Editable;)V
    .locals 1

    .line 362
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz v0, :cond_0

    return-void

    .line 364
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->safeParseFloat(Ljava/lang/String;)F

    move-result p1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_2

    .line 366
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setHeight(F)V

    .line 367
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    instance-of v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    if-eqz v0, :cond_1

    .line 369
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setWidth(F)V

    .line 371
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->updateProperties()V

    :cond_2
    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$4$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 376
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 377
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isSwipeable:Z

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$5$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 380
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 381
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$6$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 384
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 385
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->passThruEnabled:Z

    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$7$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 388
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 389
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    instance-of p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    if-eqz p1, :cond_1

    .line 390
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->forwardLock:Z

    :cond_1
    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$8$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 394
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 395
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    instance-of p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    if-eqz p1, :cond_1

    .line 396
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->absolute:Z

    :cond_1
    return-void
.end method

.method synthetic lambda$setupRealTimeListeners$9$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 401
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 402
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAlphaSeekbar:Landroid/widget/SeekBar;

    invoke-virtual {p3}, Landroid/widget/SeekBar;->getProgress()I

    move-result p3

    int-to-float p3, p3

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p3, v0

    iput p3, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    .line 403
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p1

    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAlphaSeekbar:Landroid/widget/SeekBar;

    invoke-virtual {p3}, Landroid/widget/SeekBar;->getProgress()I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p3, v0

    invoke-virtual {p1, p3}, Landroid/view/View;->setAlpha(F)V

    .line 404
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAlphaPercentTextView:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->setPercentageText(Landroid/widget/TextView;I)V

    return-void
.end method

.method public loadJoystickValues(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V
    .locals 5

    .line 217
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->loadValues(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 219
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mMappingTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 220
    :goto_0
    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    array-length v4, v3

    if-ge v2, v4, :cond_0

    .line 221
    aget-object v3, v3, v2

    invoke-virtual {v3, v1}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 222
    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeTextviews:[Landroid/widget/TextView;

    aget-object v3, v3, v2

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 225
    :cond_0
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mNameTextView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 226
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mNameEditText:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 228
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusTextView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 229
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusSeekbar:Landroid/widget/SeekBar;

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 230
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusPercentTextView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 232
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSwipeableSwitch:Landroid/widget/Switch;

    invoke-virtual {v2, v1}, Landroid/widget/Switch;->setVisibility(I)V

    .line 233
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mPassthroughSwitch:Landroid/widget/Switch;

    invoke-virtual {v2, v1}, Landroid/widget/Switch;->setVisibility(I)V

    .line 234
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mToggleSwitch:Landroid/widget/Switch;

    invoke-virtual {v2, v1}, Landroid/widget/Switch;->setVisibility(I)V

    .line 236
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mForwardLockSwitch:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setVisibility(I)V

    .line 237
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mForwardLockSwitch:Landroid/widget/Switch;

    iget-boolean v2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->forwardLock:Z

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 239
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAbsoluteTrackingSwitch:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setVisibility(I)V

    .line 240
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAbsoluteTrackingSwitch:Landroid/widget/Switch;

    iget-boolean p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->absolute:Z

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setChecked(Z)V

    return-void
.end method

.method public loadSubButtonValues(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;)V
    .locals 1

    .line 247
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->loadValues(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 250
    sget-object p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const/16 v0, 0x8

    if-eq p2, p1, :cond_0

    .line 251
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSizeTextview:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 252
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSizeXTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 253
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mWidthEditText:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 254
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mHeightEditText:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 258
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mVisibilityTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 259
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDisplayInMenuCheckbox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 260
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDisplayInGameCheckbox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setVisibility(I)V

    return-void
.end method

.method public loadValues(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 4

    .line 156
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->setDefaultVisibilitySetting()V

    .line 157
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 158
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationSpinner:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 159
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mForwardLockSwitch:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setVisibility(I)V

    .line 160
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAbsoluteTrackingSwitch:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setVisibility(I)V

    .line 162
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mNameEditText:Landroid/widget/EditText;

    iget-object v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 163
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mWidthEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 164
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mHeightEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 166
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAlphaSeekbar:Landroid/widget/SeekBar;

    iget v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 167
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mStrokeWidthSeekbar:Landroid/widget/SeekBar;

    iget v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    float-to-int v1, v1

    mul-int/lit8 v1, v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 168
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusSeekbar:Landroid/widget/SeekBar;

    iget v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->cornerRadius:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 170
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mAlphaPercentTextView:Landroid/widget/TextView;

    iget v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->setPercentageText(Landroid/widget/TextView;I)V

    .line 171
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mStrokePercentTextView:Landroid/widget/TextView;

    iget v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    float-to-int v1, v1

    mul-int/lit8 v1, v1, 0xa

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->setPercentageText(Landroid/widget/TextView;I)V

    .line 172
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCornerRadiusPercentTextView:Landroid/widget/TextView;

    iget v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->cornerRadius:F

    float-to-int v1, v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->setPercentageText(Landroid/widget/TextView;I)V

    .line 174
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mToggleSwitch:Landroid/widget/Switch;

    iget-boolean v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 175
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mPassthroughSwitch:Landroid/widget/Switch;

    iget-boolean v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->passThruEnabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 176
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSwipeableSwitch:Landroid/widget/Switch;

    iget-boolean v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isSwipeable:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 178
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDisplayInGameCheckbox:Landroid/widget/CheckBox;

    iget-boolean v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInGame:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 179
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mDisplayInMenuCheckbox:Landroid/widget/CheckBox;

    iget-boolean v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInMenu:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    const/4 v0, 0x0

    .line 181
    :goto_0
    iget-object v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 182
    iget-object v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    aget v1, v1, v0

    if-gez v1, :cond_0

    .line 183
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    aget-object v1, v1, v0

    iget-object v2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    aget v2, v2, v0

    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSpecialArray:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_1

    .line 185
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    aget-object v1, v1, v0

    iget-object v2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    aget v2, v2, v0

    invoke-static {v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getIndexByValue(I)I

    move-result v2

    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSpecialArray:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public loadValues(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V
    .locals 4

    .line 194
    iget-object v0, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->loadValues(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 196
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationSpinner:Landroid/widget/Spinner;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    .line 197
    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientationToInt(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;)I

    move-result p1

    .line 196
    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 199
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mMappingTextView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 p1, 0x0

    const/4 v1, 0x0

    .line 200
    :goto_0
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeSpinners:[Landroid/widget/Spinner;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 201
    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 202
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mKeycodeTextviews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 205
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationTextView:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 206
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mOrientationSpinner:Landroid/widget/Spinner;

    invoke-virtual {v1, p1}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 208
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mSwipeableSwitch:Landroid/widget/Switch;

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setVisibility(I)V

    .line 209
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mPassthroughSwitch:Landroid/widget/Switch;

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setVisibility(I)V

    .line 210
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mToggleSwitch:Landroid/widget/Switch;

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setVisibility(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 97
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mColorSelector:Lnet/kdt/pojavlaunch/colorselector/ColorSelector;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->disappear(Z)V

    return-void
.end method

.method protected onInflate()V
    .locals 0

    .line 89
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->bindLayout()V

    .line 90
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->buildColorSelector()V

    .line 91
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->loadAdapter()V

    .line 92
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->setupRealTimeListeners()V

    return-void
.end method

.method public setCurrentlyEditedButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 2

    .line 489
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    if-eqz v0, :cond_0

    .line 490
    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mLayoutChangedListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 491
    :cond_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mCurrentlyEditedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 492
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->mLayoutChangedListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

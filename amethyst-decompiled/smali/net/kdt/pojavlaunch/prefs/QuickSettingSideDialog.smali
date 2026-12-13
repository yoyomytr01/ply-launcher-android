.class public abstract Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;
.super Lcom/kdt/SideDialogView;
.source "QuickSettingSideDialog.java"


# instance fields
.field private mEditor:Landroid/content/SharedPreferences$Editor;

.field private mGestureDelayBar:Lcom/kdt/CustomSeekbar;

.field private mGestureDelayDisplayText:Landroid/widget/TextView;

.field private mGestureDelayText:Landroid/widget/TextView;

.field private mGestureSwitch:Landroid/widget/Switch;

.field private mGyroSensitivityBar:Lcom/kdt/CustomSeekbar;

.field private mGyroSensitivityDisplayText:Landroid/widget/TextView;

.field private mGyroSensitivityText:Landroid/widget/TextView;

.field private mGyroSwitch:Landroid/widget/Switch;

.field private mGyroXSwitch:Landroid/widget/Switch;

.field private mGyroYSwitch:Landroid/widget/Switch;

.field private mKeyboardPanningSwitch:Landroid/widget/Switch;

.field private mMouseGrabSwitch:Landroid/widget/Switch;

.field private mMouseSpeedBar:Lcom/kdt/CustomSeekbar;

.field private mMouseSpeedText:Landroid/widget/TextView;

.field private mOriginalGestureDelay:I

.field private mOriginalGestureDisabled:Z

.field private mOriginalGyroEnabled:Z

.field private mOriginalGyroSensitivity:F

.field private mOriginalGyroXEnabled:Z

.field private mOriginalGyroYEnabled:Z

.field private mOriginalKeyboardPanning:Z

.field private mOriginalMouseGrab:Z

.field private mOriginalMouseSpeed:F

.field private mOriginalResolution:F

.field private mResolutionBar:Lcom/kdt/CustomSeekbar;

.field private mResolutionText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f0d0029

    .line 45
    invoke-direct {p0, p1, p2, v0}, Lcom/kdt/SideDialogView;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;I)V

    const p1, 0x7f1001d6

    .line 46
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setTitle(I)V

    .line 47
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setupCancelButton()V

    return-void
.end method

.method private bindLayout()V
    .locals 2

    .line 66
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a0079

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSwitch:Landroid/widget/Switch;

    .line 67
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a007a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroXSwitch:Landroid/widget/Switch;

    .line 68
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a007b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroYSwitch:Landroid/widget/Switch;

    .line 69
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a0078

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureSwitch:Landroid/widget/Switch;

    .line 70
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a004a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseGrabSwitch:Landroid/widget/Switch;

    .line 71
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a007c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mKeyboardPanningSwitch:Landroid/widget/Switch;

    .line 73
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00d6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/CustomSeekbar;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityBar:Lcom/kdt/CustomSeekbar;

    .line 74
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00e0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/CustomSeekbar;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseSpeedBar:Lcom/kdt/CustomSeekbar;

    .line 75
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00d3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/CustomSeekbar;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayBar:Lcom/kdt/CustomSeekbar;

    .line 76
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00e7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/CustomSeekbar;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mResolutionBar:Lcom/kdt/CustomSeekbar;

    .line 78
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00d8

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityText:Landroid/widget/TextView;

    .line 79
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00d7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityDisplayText:Landroid/widget/TextView;

    .line 80
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00e2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseSpeedText:Landroid/widget/TextView;

    .line 81
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00d5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayText:Landroid/widget/TextView;

    .line 82
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00d4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayDisplayText:Landroid/widget/TextView;

    .line 83
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a00e9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mResolutionText:Landroid/widget/TextView;

    return-void
.end method

.method private removeListeners()V
    .locals 2

    .line 224
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSwitch:Landroid/widget/Switch;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 225
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroXSwitch:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 226
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroYSwitch:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 227
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureSwitch:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 228
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseGrabSwitch:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 229
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mKeyboardPanningSwitch:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 231
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 232
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseSpeedBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 233
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 234
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mResolutionBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private static setSeekText(Landroid/widget/TextView;II)V
    .locals 3

    .line 191
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static setSeekTextMillisecond(Landroid/widget/TextView;I)V
    .locals 1

    const v0, 0x7f100144

    .line 183
    invoke-static {p0, v0, p1}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekText(Landroid/widget/TextView;II)V

    return-void
.end method

.method private static setSeekTextPercent(Landroid/widget/TextView;I)V
    .locals 1

    const v0, 0x7f100183

    .line 187
    invoke-static {p0, v0, p1}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekText(Landroid/widget/TextView;II)V

    return-void
.end method

.method private setupCancelButton()V
    .locals 2

    .line 238
    new-instance v0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    const/high16 v1, 0x1040000

    invoke-virtual {p0, v1, v0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setStartButtonListener(ILandroid/view/View$OnClickListener;)V

    .line 239
    new-instance v0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    const v1, 0x104000a

    invoke-virtual {p0, v1, v0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setEndButtonListener(ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setupListeners()V
    .locals 3

    .line 87
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 89
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroEnabled:Z

    .line 90
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_X:Z

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroXEnabled:Z

    .line 91
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_Y:Z

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroYEnabled:Z

    .line 92
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGestureDisabled:Z

    .line 93
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalMouseGrab:Z

    .line 94
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_KEYBOARD_PANNING:Z

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalKeyboardPanning:Z

    .line 96
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SENSITIVITY:F

    iput v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroSensitivity:F

    .line 97
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESPEED:F

    iput v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalMouseSpeed:F

    .line 98
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_LONGPRESS_TRIGGER:I

    iput v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGestureDelay:I

    .line 99
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    iput v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalResolution:F

    .line 101
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSwitch:Landroid/widget/Switch;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroEnabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 102
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroXSwitch:Landroid/widget/Switch;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroXEnabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 103
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroYSwitch:Landroid/widget/Switch;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroYEnabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 104
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureSwitch:Landroid/widget/Switch;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGestureDisabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 105
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseGrabSwitch:Landroid/widget/Switch;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalMouseGrab:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 106
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mKeyboardPanningSwitch:Landroid/widget/Switch;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalKeyboardPanning:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 108
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 115
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroXSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 121
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroYSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 127
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 133
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseGrabSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 138
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mKeyboardPanningSwitch:Landroid/widget/Switch;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda8;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 143
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityBar:Lcom/kdt/CustomSeekbar;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda9;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 148
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityBar:Lcom/kdt/CustomSeekbar;

    iget v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroSensitivity:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setProgress(I)V

    .line 149
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityText:Landroid/widget/TextView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v1}, Lcom/kdt/CustomSeekbar;->getProgress()I

    move-result v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekTextPercent(Landroid/widget/TextView;I)V

    .line 151
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseSpeedBar:Lcom/kdt/CustomSeekbar;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda10;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 156
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseSpeedBar:Lcom/kdt/CustomSeekbar;

    iget v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalMouseSpeed:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setProgress(I)V

    .line 157
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseSpeedText:Landroid/widget/TextView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseSpeedBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v1}, Lcom/kdt/CustomSeekbar;->getProgress()I

    move-result v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekTextPercent(Landroid/widget/TextView;I)V

    .line 159
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayBar:Lcom/kdt/CustomSeekbar;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda11;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 164
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayBar:Lcom/kdt/CustomSeekbar;

    iget v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGestureDelay:I

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setProgress(I)V

    .line 165
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayText:Landroid/widget/TextView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v1}, Lcom/kdt/CustomSeekbar;->getProgress()I

    move-result v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekTextMillisecond(Landroid/widget/TextView;I)V

    .line 167
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mResolutionBar:Lcom/kdt/CustomSeekbar;

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda12;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 173
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mResolutionBar:Lcom/kdt/CustomSeekbar;

    iget v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalResolution:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setProgress(I)V

    .line 174
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mResolutionText:Landroid/widget/TextView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mResolutionBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v1}, Lcom/kdt/CustomSeekbar;->getProgress()I

    move-result v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekTextPercent(Landroid/widget/TextView;I)V

    .line 177
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->updateMouseGrabVisibility()V

    .line 178
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroEnabled:Z

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->updateGyroVisibility(Z)V

    .line 179
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGestureDisabled:Z

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->updateGestureVisibility(Z)V

    return-void
.end method

.method private updateGestureVisibility(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 218
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v0, p1}, Lcom/kdt/CustomSeekbar;->setVisibility(I)V

    .line 219
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 220
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayDisplayText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private updateGyroCompatibility()V
    .locals 2

    .line 209
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mDialogContent:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->deviceSupportsGyro(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 211
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSwitch:Landroid/widget/Switch;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setVisibility(I)V

    const/4 v0, 0x0

    .line 212
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->updateGestureVisibility(Z)V

    :cond_0
    return-void
.end method

.method private updateGyroVisibility(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 200
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroXSwitch:Landroid/widget/Switch;

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setVisibility(I)V

    .line 201
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroYSwitch:Landroid/widget/Switch;

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setVisibility(I)V

    .line 203
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityBar:Lcom/kdt/CustomSeekbar;

    invoke-virtual {v0, p1}, Lcom/kdt/CustomSeekbar;->setVisibility(I)V

    .line 204
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 205
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityDisplayText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private updateMouseGrabVisibility()V
    .locals 2

    .line 195
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseGrabSwitch:Landroid/widget/Switch;

    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->isPointerDeviceConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 248
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->isDisplaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroEnabled:Z

    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    .line 250
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroXEnabled:Z

    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_X:Z

    .line 251
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroYEnabled:Z

    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_Y:Z

    .line 252
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGestureDisabled:Z

    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    .line 253
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalMouseGrab:Z

    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    .line 254
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalKeyboardPanning:Z

    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_KEYBOARD_PANNING:Z

    .line 256
    iget v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGyroSensitivity:F

    sput v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SENSITIVITY:F

    .line 257
    iget v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalMouseSpeed:F

    sput v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESPEED:F

    .line 258
    iget v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalGestureDelay:I

    sput v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_LONGPRESS_TRIGGER:I

    .line 259
    iget v0, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mOriginalResolution:F

    sput v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    .line 261
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->onGyroStateChanged()V

    .line 262
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->onResolutionChanged()V

    :cond_0
    const/4 v0, 0x1

    .line 265
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->disappear(Z)V

    return-void
.end method

.method synthetic lambda$onInflate$0$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog()V
    .locals 0

    .line 54
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setupListeners()V

    .line 55
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->updateGyroCompatibility()V

    return-void
.end method

.method synthetic lambda$setupCancelButton$11$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/view/View;)V
    .locals 0

    .line 238
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->cancel()V

    return-void
.end method

.method synthetic lambda$setupCancelButton$12$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/view/View;)V
    .locals 0

    .line 240
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x1

    .line 241
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->disappear(Z)V

    return-void
.end method

.method synthetic lambda$setupListeners$1$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 109
    sput-boolean p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    .line 110
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->onGyroStateChanged()V

    .line 111
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->updateGyroVisibility(Z)V

    .line 112
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string v0, "enableGyro"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method synthetic lambda$setupListeners$10$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 0
    int-to-float p1, p2

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr p1, p3

    .line 168
    sput p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    .line 169
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string p3, "resolutionRatio"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 170
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mResolutionText:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekTextPercent(Landroid/widget/TextView;I)V

    .line 171
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->onResolutionChanged()V

    return-void
.end method

.method synthetic lambda$setupListeners$2$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 116
    sput-boolean p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_X:Z

    .line 117
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->onGyroStateChanged()V

    .line 118
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string v0, "gyroInvertX"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method synthetic lambda$setupListeners$3$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 122
    sput-boolean p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_Y:Z

    .line 123
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->onGyroStateChanged()V

    .line 124
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string v0, "gyroInvertY"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method synthetic lambda$setupListeners$4$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 128
    sput-boolean p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    .line 129
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->updateGestureVisibility(Z)V

    .line 130
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string v0, "disableGestures"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method synthetic lambda$setupListeners$5$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 134
    sput-boolean p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    .line 135
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string v0, "always_grab_mouse"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method synthetic lambda$setupListeners$6$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 139
    sput-boolean p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_KEYBOARD_PANNING:Z

    .line 140
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string v0, "keyboardPanning"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method synthetic lambda$setupListeners$7$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 0
    int-to-float p1, p2

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr p1, p3

    .line 144
    sput p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SENSITIVITY:F

    .line 145
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string p3, "gyroSensitivity"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 146
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGyroSensitivityText:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekTextPercent(Landroid/widget/TextView;I)V

    return-void
.end method

.method synthetic lambda$setupListeners$8$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 0
    int-to-float p1, p2

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr p1, p3

    .line 152
    sput p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESPEED:F

    .line 153
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string p3, "mousespeed"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 154
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mMouseSpeedText:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekTextPercent(Landroid/widget/TextView;I)V

    return-void
.end method

.method synthetic lambda$setupListeners$9$net-kdt-pojavlaunch-prefs-QuickSettingSideDialog(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 160
    sput p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_LONGPRESS_TRIGGER:I

    .line 161
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mEditor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo p3, "timeLongPressTrigger"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 162
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->mGestureDelayText:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->setSeekTextMillisecond(Landroid/widget/TextView;I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 61
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->removeListeners()V

    return-void
.end method

.method public abstract onGyroStateChanged()V
.end method

.method protected onInflate()V
    .locals 1

    .line 52
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->bindLayout()V

    .line 53
    new-instance v0, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public abstract onResolutionChanged()V
.end method

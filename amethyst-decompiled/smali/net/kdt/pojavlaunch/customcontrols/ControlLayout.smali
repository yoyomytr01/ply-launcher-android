.class public Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;
.super Landroid/widget/FrameLayout;
.source "ControlLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;
    }
.end annotation


# instance fields
.field public mActionRow:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

.field private mButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;",
            ">;"
        }
    .end annotation
.end field

.field private mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

.field private mControlVisible:Z

.field private mGameSurface:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

.field private mHandleView:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

.field private mIsModified:Z

.field protected mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

.field public mLayoutFileName:Ljava/lang/String;

.field private mMenuListener:Lnet/kdt/pojavlaunch/customcontrols/ControlButtonMenuListener;

.field private mModifiable:Z

.field final mapTable:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/view/View;",
            "Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 63
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 48
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mGameSurface:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    .line 54
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlVisible:Z

    .line 56
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    .line 59
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mActionRow:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    .line 347
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mapTable:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 48
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mGameSurface:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    const/4 p2, 0x0

    .line 52
    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    .line 54
    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlVisible:Z

    .line 56
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    .line 59
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mActionRow:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    .line 347
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mapTable:Ljava/util/HashMap;

    return-void
.end method

.method private addControlView(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 1

    .line 137
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 139
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    if-nez p1, :cond_0

    .line 140
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iget p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setAlpha(F)V

    const/4 p1, 0x0

    .line 141
    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setFocusable(Z)V

    .line 142
    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setFocusableInTouchMode(Z)V

    .line 144
    :cond_0
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addView(Landroid/view/View;)V

    const/4 p1, 0x1

    .line 146
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setModified(Z)V

    return-void
.end method

.method private addDrawerView(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;
    .locals 3

    .line 161
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    const/4 v1, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    :cond_0
    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V

    .line 163
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    if-nez p1, :cond_1

    .line 164
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iget p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->setAlpha(F)V

    const/4 p1, 0x0

    .line 165
    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->setFocusable(Z)V

    .line 166
    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->setFocusableInTouchMode(Z)V

    .line 168
    :cond_1
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addView(Landroid/view/View;)V

    .line 170
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getDrawerData()Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 171
    invoke-direct {p0, v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addSubView(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    goto :goto_0

    .line 174
    :cond_2
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setModified(Z)V

    return-object v0
.end method

.method private addDrawerView()V
    .locals 1

    const/4 v0, 0x0

    .line 156
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addDrawerView(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    return-void
.end method

.method private addJoystickView(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V
    .locals 1

    .line 210
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V

    .line 212
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    if-nez p1, :cond_0

    .line 213
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    iget p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setAlpha(F)V

    const/4 p1, 0x0

    .line 214
    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setFocusable(Z)V

    .line 215
    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setFocusableInTouchMode(Z)V

    .line 217
    :cond_0
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addSubView(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 2

    .line 186
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-direct {v0, p0, p2, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;)V

    .line 188
    iget-boolean p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    const/4 v1, 0x1

    if-nez p2, :cond_0

    .line 189
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p2

    iget p2, p2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    invoke-virtual {v0, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setAlpha(F)V

    const/4 p2, 0x0

    .line 190
    invoke-virtual {v0, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setFocusable(Z)V

    .line 191
    invoke-virtual {v0, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setFocusableInTouchMode(Z)V

    goto :goto_0

    .line 193
    :cond_0
    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setVisible(Z)V

    .line 196
    :goto_0
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addView(Landroid/view/View;)V

    .line 197
    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->addButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;)V

    .line 200
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setModified(Z)V

    return-void
.end method

.method static synthetic lambda$openExitDialog$2(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 593
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;->exitEditor()V

    return-void
.end method

.method static synthetic lambda$openExitDialog$3(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method

.method private removeAllButtons()V
    .locals 2

    .line 223
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getButtonChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 224
    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->removeView(Landroid/view/View;)V

    goto :goto_0

    .line 227
    :cond_0
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method


# virtual methods
.method public adaptPanelPosition()V
    .locals 1

    .line 343
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->adaptPanelPosition()V

    :cond_0
    return-void
.end method

.method public addControlButton(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 1

    .line 132
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addControlView(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    return-void
.end method

.method public addDrawer(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V
    .locals 1

    .line 151
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addDrawerView()V

    return-void
.end method

.method public addJoystickButton(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V
    .locals 1

    .line 205
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mJoystickDataList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addJoystickView(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V

    return-void
.end method

.method public addSubButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 1

    .line 181
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getDrawerData()Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 182
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getDrawerData()Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    move-result-object p2

    iget-object p2, p2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getDrawerData()Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addSubView(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    return-void
.end method

.method public areControlVisible()Z
    .locals 1

    .line 599
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlVisible:Z

    return v0
.end method

.method public askToExit(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V
    .locals 1

    .line 469
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mIsModified:Z

    if-eqz v0, :cond_0

    .line 470
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openSaveDialog(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    goto :goto_0

    .line 472
    :cond_0
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openExitDialog(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    :goto_0
    return-void
.end method

.method public editControlButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 5

    .line 314
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    if-nez v0, :cond_0

    .line 317
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    .line 318
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 322
    iput-boolean v1, v0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    .line 323
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->setCurrentlyEditedButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    .line 325
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getX()F

    move-result v2

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    div-float/2addr v3, v4

    const/4 v4, 0x0

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->appear(Z)V

    .line 326
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-interface {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->loadEditValues(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V

    .line 328
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    iput-boolean v4, v0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    .line 330
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->disappearColor()V

    .line 332
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mHandleView:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    if-nez v0, :cond_2

    .line 333
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mHandleView:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    .line 334
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addView(Landroid/view/View;)V

    .line 336
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mHandleView:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setControlButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public getButtonChildren()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;",
            ">;"
        }
    .end annotation

    .line 281
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mButtons:Ljava/util/List;

    if-nez v0, :cond_2

    .line 282
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mButtons:Ljava/util/List;

    const/4 v0, 0x0

    .line 283
    :goto_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 284
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 285
    instance-of v2, v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    if-eqz v2, :cond_1

    .line 286
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mButtons:Ljava/util/List;

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 290
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mButtons:Ljava/util/List;

    return-object v0
.end method

.method public getGameSurface()Lnet/kdt/pojavlaunch/MinecraftGLSurface;
    .locals 1

    .line 462
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mGameSurface:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    if-nez v0, :cond_0

    const v0, 0x7f0a0158

    .line 463
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mGameSurface:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    .line 465
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mGameSurface:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    return-object v0
.end method

.method public getLayout()Lnet/kdt/pojavlaunch/customcontrols/CustomControls;
    .locals 1

    .line 247
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    return-object v0
.end method

.method public getLayoutScale()F
    .locals 1

    .line 243
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    iget v0, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->scaledAt:F

    return v0
.end method

.method public getModifiable()Z
    .locals 1

    .line 273
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    return v0
.end method

.method public hasMenuButton()Z
    .locals 6

    .line 444
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getButtonChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 445
    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    array-length v3, v1

    :goto_0
    if-ge v2, v3, :cond_0

    aget v4, v1, v2

    const/16 v5, -0x9

    if-ne v4, v5, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method synthetic lambda$editControlButton$0$net-kdt-pojavlaunch-customcontrols-ControlLayout(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 0

    .line 318
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->editControlButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method synthetic lambda$openSaveDialog$1$net-kdt-pojavlaunch-customcontrols-ControlLayout(Landroidx/appcompat/app/AlertDialog;Landroid/widget/EditText;Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    const/4 p4, -0x1

    .line 531
    invoke-virtual {p1, p4}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p4

    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Landroidx/appcompat/app/AlertDialog;Landroid/widget/EditText;Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    .line 532
    invoke-virtual {p4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz p3, :cond_0

    const/4 p4, -0x3

    .line 533
    invoke-virtual {p1, p4}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p4

    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;

    invoke-direct {v0, p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Landroidx/appcompat/app/AlertDialog;Landroid/widget/EditText;Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    .line 534
    invoke-virtual {p4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public loadLayout(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/google/gson/JsonSyntaxException;
        }
    .end annotation

    .line 72
    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->loadAndConvertIfNecessary(Ljava/lang/String;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 74
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->loadLayout(Lnet/kdt/pojavlaunch/customcontrols/CustomControls;)V

    .line 75
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->updateLoadedFileName(Ljava/lang/String;)V

    return-void

    .line 79
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported control layout version"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public loadLayout(Lnet/kdt/pojavlaunch/customcontrols/CustomControls;)V
    .locals 4

    if-eqz p1, :cond_0

    .line 85
    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/LayoutSanitizer;->sanitizeLayout(Lnet/kdt/pojavlaunch/customcontrols/CustomControls;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 87
    :goto_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mActionRow:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    if-nez v1, :cond_1

    .line 88
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mActionRow:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    .line 89
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addView(Landroid/view/View;)V

    .line 92
    :cond_1
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->removeAllButtons()V

    .line 93
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 94
    iput-object v2, v1, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    .line 95
    iput-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    .line 98
    :cond_2
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 99
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mapTable:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    if-nez p1, :cond_3

    return-void

    .line 104
    :cond_3
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    .line 108
    iget-object v1, p1, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mJoystickDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    .line 109
    invoke-direct {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addJoystickView(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V

    goto :goto_1

    .line 113
    :cond_4
    iget-object v1, p1, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 114
    invoke-direct {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addControlView(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    goto :goto_2

    .line 118
    :cond_5
    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    .line 119
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addDrawerView(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    move-result-object v1

    .line 120
    iget-boolean v3, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    if-eqz v3, :cond_6

    const/4 v3, 0x1

    iput-boolean v3, v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->areButtonsVisible:Z

    goto :goto_3

    .line 123
    :cond_7
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTONSIZE:F

    iput v1, p1, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->scaledAt:F

    .line 125
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setModified(Z)V

    .line 126
    iput-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mButtons:Ljava/util/List;

    .line 127
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getButtonChildren()Ljava/util/List;

    return-void
.end method

.method public notifyAppMenu()V
    .locals 1

    .line 457
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mMenuListener:Lnet/kdt/pojavlaunch/customcontrols/ControlButtonMenuListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlButtonMenuListener;->onClickedMenu()V

    :cond_0
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 7

    .line 351
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mapTable:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 354
    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 358
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_7

    .line 359
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v4, 0x3

    if-eq v1, v4, :cond_7

    .line 360
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v4, 0x6

    if-ne v1, v4, :cond_0

    goto/16 :goto_1

    .line 366
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v4, 0x2

    if-eq v1, v4, :cond_1

    return-void

    :cond_1
    if-eqz v0, :cond_2

    .line 371
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "last control button check"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getX()F

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getY()F

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 372
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getX()F

    move-result v4

    cmpl-float v1, v1, v4

    if-lez v1, :cond_2

    .line 373
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getX()F

    move-result v4

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    cmpg-float v1, v1, v4

    if-gez v1, :cond_2

    .line 374
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getY()F

    move-result v4

    cmpl-float v1, v1, v4

    if-lez v1, :cond_2

    .line 375
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getY()F

    move-result v4

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    cmpg-float v1, v1, v4

    if-gez v1, :cond_2

    return-void

    :cond_2
    if-eqz v0, :cond_3

    .line 381
    invoke-interface {v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->sendKeyPresses(Z)V

    .line 382
    :cond_3
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mapTable:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getButtonChildren()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 386
    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v4

    iget-boolean v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isSwipeable:Z

    if-nez v4, :cond_5

    goto :goto_0

    .line 388
    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getX()F

    move-result v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_4

    .line 389
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getX()F

    move-result v5

    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    cmpg-float v4, v4, v5

    if-gez v4, :cond_4

    .line 390
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getY()F

    move-result v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_4

    .line 391
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getY()F

    move-result v5

    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    cmpg-float v4, v4, v5

    if-gez v4, :cond_4

    .line 394
    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 395
    invoke-interface {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->sendKeyPresses(Z)V

    .line 396
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mapTable:Ljava/util/HashMap;

    invoke-virtual {p2, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    return-void

    :cond_7
    :goto_1
    if-eqz v0, :cond_8

    .line 361
    invoke-interface {v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->sendKeyPresses(Z)V

    .line 362
    :cond_8
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mapTable:Ljava/util/HashMap;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 407
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_1

    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    if-nez p1, :cond_2

    :cond_1
    return v1

    .line 410
    :cond_2
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 413
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    move-result p1

    if-nez p1, :cond_3

    .line 414
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->disappearLayer()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 415
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mActionRow:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setFollowedButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    .line 416
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mHandleView:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->hide()V

    :cond_3
    return v1
.end method

.method public onViewRemoved(Landroid/view/View;)V
    .locals 1

    .line 302
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onViewRemoved(Landroid/view/View;)V

    .line 303
    instance-of p1, p1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    if-eqz p1, :cond_0

    .line 304
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->disappearColor()V

    .line 305
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->disappear(Z)V

    :cond_0
    return-void
.end method

.method public openExitDialog(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V
    .locals 2

    .line 590
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100080

    .line 591
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f10007f

    .line 592
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 593
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    const p1, 0x7f1000cf

    invoke-virtual {v0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 594
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda1;-><init>()V

    const v1, 0x7f1000c3

    invoke-virtual {v0, v1, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 595
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public openLoadDialog()V
    .locals 4

    .line 540
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1000c1

    .line 541
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 542
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 544
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    .line 545
    new-instance v1, Lcom/kdt/pickafile/FileListView;

    const-string v2, "json"

    invoke-direct {v1, v0, v2}, Lcom/kdt/pickafile/FileListView;-><init>(Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)V

    .line 546
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-ge v2, v3, :cond_0

    new-instance v2, Ljava/io/File;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/kdt/pickafile/FileListView;->listFileAt(Ljava/io/File;)V

    goto :goto_0

    .line 547
    :cond_0
    new-instance v2, Ljava/io/File;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/kdt/pickafile/FileListView;->lockPathAt(Ljava/io/File;)V

    .line 548
    :goto_0
    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$1;

    invoke-direct {v2, p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Lcom/kdt/pickafile/FileListView;->setFileSelectedListener(Lcom/kdt/pickafile/FileSelectedListener;)V

    .line 560
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 561
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public openSaveDialog(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V
    .locals 4

    .line 518
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 519
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 520
    invoke-virtual {v1}, Landroid/widget/EditText;->setSingleLine()V

    .line 521
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayoutFileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 523
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f1000c9

    .line 524
    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 525
    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    const v0, 0x104000a

    const/4 v3, 0x0

    .line 526
    invoke-virtual {v2, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    const/high16 v0, 0x1040000

    .line 527
    invoke-virtual {v2, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    if-eqz p1, :cond_0

    const v0, 0x7f1000ca

    .line 528
    invoke-virtual {v2, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 529
    :cond_0
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    .line 530
    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0, v1, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Landroidx/appcompat/app/AlertDialog;Landroid/widget/EditText;Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 536
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public openSetDefaultDialog()V
    .locals 4

    .line 565
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100086

    .line 566
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 567
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 569
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    .line 570
    new-instance v1, Lcom/kdt/pickafile/FileListView;

    const-string v2, "json"

    invoke-direct {v1, v0, v2}, Lcom/kdt/pickafile/FileListView;-><init>(Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)V

    .line 571
    new-instance v2, Ljava/io/File;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/kdt/pickafile/FileListView;->lockPathAt(Ljava/io/File;)V

    .line 572
    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$2;

    invoke-direct {v2, p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$2;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Lcom/kdt/pickafile/FileListView;->setFileSelectedListener(Lcom/kdt/pickafile/FileSelectedListener;)V

    .line 585
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 586
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public refreshControlButtonPositions()V
    .locals 3

    .line 294
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getButtonChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 295
    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v2

    iget-object v2, v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-interface {v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setDynamicX(Ljava/lang/String;)V

    .line 296
    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v2

    iget-object v2, v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-interface {v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setDynamicY(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeEditWindow()V
    .locals 3

    .line 423
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 426
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 427
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    if-eqz v0, :cond_0

    .line 428
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->disappearColor()V

    .line 429
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlDialog:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->disappear(Z)V

    .line 432
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mActionRow:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setFollowedButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    .line 433
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mHandleView:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->hide()V

    :cond_2
    return-void
.end method

.method public save(Ljava/lang/String;)V
    .locals 2

    .line 438
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->save(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 439
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to save the layout at:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ControlLayout"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public saveLayout(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 233
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayout:Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->save(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 234
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setModified(Z)V

    return-void
.end method

.method public saveToDirectory(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 484
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->saveLayout(Ljava/lang/String;)V

    return-object p1
.end method

.method public setControlVisible(Z)V
    .locals 3

    .line 251
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    if-eqz v0, :cond_0

    return-void

    .line 253
    :cond_0
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlVisible:Z

    .line 254
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getButtonChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 255
    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v2

    iget-boolean v2, v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInGame:Z

    if-eqz v2, :cond_1

    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v2

    iget-boolean v2, v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInMenu:Z

    if-eqz v2, :cond_3

    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    if-eqz p1, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    invoke-interface {v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setVisible(Z)V

    goto :goto_0

    :cond_4
    return-void
.end method

.method public setMenuListener(Lnet/kdt/pojavlaunch/customcontrols/ControlButtonMenuListener;)V
    .locals 0

    .line 453
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mMenuListener:Lnet/kdt/pojavlaunch/customcontrols/ControlButtonMenuListener;

    return-void
.end method

.method public setModifiable(Z)V
    .locals 2

    if-nez p1, :cond_0

    .line 260
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    if-eqz v0, :cond_0

    .line 261
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->removeEditWindow()V

    .line 263
    :cond_0
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mModifiable:Z

    if-eqz p1, :cond_1

    .line 266
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getButtonChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    const/4 v1, 0x1

    .line 267
    invoke-interface {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setVisible(Z)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setModified(Z)V
    .locals 0

    .line 277
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mIsModified:Z

    return-void
.end method

.method public toggleControlVisible()V
    .locals 1

    .line 238
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlVisible:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mControlVisible:Z

    .line 239
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setControlVisible(Z)V

    return-void
.end method

.method public updateLoadedFileName(Ljava/lang/String;)V
    .locals 2

    .line 477
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    const-string v1, "."

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 478
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 479
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayoutFileName:Ljava/lang/String;

    return-void
.end method

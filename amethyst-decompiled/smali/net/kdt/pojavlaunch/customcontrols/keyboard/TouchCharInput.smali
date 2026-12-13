.class public Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;
.super Landroidx/appcompat/widget/AppCompatEditText;
.source "TouchCharInput.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;
    }
.end annotation


# static fields
.field public static final TEXT_FILLER:Ljava/lang/String; = "                              "


# instance fields
.field private mCharacterSender:Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

.field private mIsDoingInternalChanges:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x7f0400e9

    .line 30
    invoke-direct {p0, p1, p2, v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 38
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->mIsDoingInternalChanges:Z

    .line 34
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->setup()V

    return-void
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->mIsDoingInternalChanges:Z

    return p0
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;
    .locals 0

    .line 24
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->mCharacterSender:Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    return-object p0
.end method

.method private sendEnter()V
    .locals 1

    .line 120
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->mCharacterSender:Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;->sendEnter()V

    .line 121
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->clear()V

    return-void
.end method

.method private setup()V
    .locals 2

    .line 133
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;-><init>(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$1;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 134
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 140
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->clear()V

    .line 141
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->disable()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    const/4 v0, 0x1

    .line 82
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->mIsDoingInternalChanges:Z

    .line 85
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    .line 86
    invoke-interface {v0}, Landroid/text/Editable;->clear()V

    .line 88
    const-string v1, "                              "

    invoke-interface {v0, v1}, Landroid/text/Editable;->append(Ljava/lang/CharSequence;)Landroid/text/Editable;

    const/16 v1, 0x1e

    .line 89
    invoke-static {v0, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    const/4 v0, 0x0

    .line 90
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->mIsDoingInternalChanges:Z

    return-void
.end method

.method public disable()V
    .locals 1

    .line 110
    invoke-static {}, Lorg/libsdl/app/SDLActivity;->isUsingSDLTextEdit()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/libsdl/app/SDLActivity;->disableSDLEditKeyboard()V

    .line 111
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->clear()V

    const/16 v0, 0x8

    .line 112
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->setVisibility(I)V

    .line 113
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->clearFocus()V

    const/4 v0, 0x0

    .line 114
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->setEnabled(Z)V

    return-void
.end method

.method public enable()V
    .locals 2

    .line 95
    invoke-static {}, Lorg/libsdl/app/SDLActivity;->isUsingSDLTextEdit()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    invoke-static {}, Lorg/libsdl/app/SDLActivity;->enableSDLEditKeyboard()V

    return-void

    .line 100
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x1

    .line 101
    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 102
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->setEnabled(Z)V

    .line 103
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->setFocusable(Z)V

    const/4 v0, 0x0

    .line 104
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->setVisibility(I)V

    .line 105
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->requestFocus()Z

    return-void
.end method

.method synthetic lambda$setup$0$net-kdt-pojavlaunch-customcontrols-keyboard-TouchCharInput(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 135
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->sendEnter()V

    .line 136
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->clear()V

    .line 137
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->disable()V

    const/4 p1, 0x0

    return p1
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 57
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 58
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->disable()V

    .line 60
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatEditText;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 47
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatEditText;->onWindowFocusChanged(Z)V

    .line 48
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->disable()V

    return-void
.end method

.method public setCharacterSender(Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->mCharacterSender:Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    return-void
.end method

.method public switchKeyboardState()V
    .locals 1

    .line 68
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->clear()V

    .line 70
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->disable()V

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->enable()V

    :goto_0
    return-void
.end method

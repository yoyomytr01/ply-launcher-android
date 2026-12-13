.class Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;
.super Ljava/lang/Object;
.source "TouchCharInput.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InputTextWatcher"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;


# direct methods
.method private constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 143
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;->this$0:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$1;)V
    .locals 0

    .line 143
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;-><init>(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 171
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;->this$0:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->access$100(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 174
    :cond_0
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_1

    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;->this$0:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->clear()V

    :cond_1
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 3

    .line 156
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;->this$0:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->access$100(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 157
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;->this$0:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->access$200(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p3, :cond_1

    .line 159
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;->this$0:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-static {v2}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->access$200(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    move-result-object v2

    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;->sendBackspace()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-ge v0, p4, :cond_2

    .line 163
    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput$InputTextWatcher;->this$0:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-static {p3}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->access$200(Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;)Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    move-result-object p3

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-interface {p3, v1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;->sendChar(C)V

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

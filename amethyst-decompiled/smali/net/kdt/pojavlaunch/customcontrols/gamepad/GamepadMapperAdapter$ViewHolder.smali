.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "GamepadMapperAdapter.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewHolder"
.end annotation


# static fields
.field private static final COLOR_ACTIVE_BUTTON:I = 0x2000ff00


# instance fields
.field private mAttachedButton:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

.field private mAttachedPosition:I

.field private final mButtonIcon:Landroid/widget/ImageView;

.field private final mContext:Landroid/content/Context;

.field private final mExpandedView:Landroid/view/View;

.field private final mExpansionIndicator:Landroid/widget/ImageView;

.field private final mKeySpinners:[Landroid/widget/Spinner;

.field private final mKeycodeLabel:Landroid/widget/TextView;

.field private mKeycodes:[S

.field private final mToggleableSwitch:Landroidx/appcompat/widget/SwitchCompat;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;Landroid/view/View;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 169
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    .line 170
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const/4 v0, -0x1

    .line 165
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mAttachedPosition:I

    .line 171
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mContext:Landroid/content/Context;

    const v0, 0x7f0a0095

    .line 172
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mButtonIcon:Landroid/widget/ImageView;

    const v0, 0x7f0a0098

    .line 173
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mExpandedView:Landroid/view/View;

    const v0, 0x7f0a0097

    .line 174
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mExpansionIndicator:Landroid/widget/ImageView;

    const v0, 0x7f0a009d

    .line 175
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeycodeLabel:Landroid/widget/TextView;

    const v0, 0x7f0a00a0

    .line 176
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/SwitchCompat;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mToggleableSwitch:Landroidx/appcompat/widget/SwitchCompat;

    .line 177
    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/SwitchCompat;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f0a0096

    .line 178
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 179
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x4

    .line 180
    new-array v0, v0, [Landroid/widget/Spinner;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeySpinners:[Landroid/widget/Spinner;

    const v1, 0x7f0a0099

    .line 181
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0x7f0a009a

    .line 182
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const v1, 0x7f0a009b

    .line 183
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    const/4 v3, 0x2

    aput-object v1, v0, v3

    const v1, 0x7f0a009c

    .line 184
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    const/4 v1, 0x3

    aput-object p2, v0, v1

    .line 185
    array-length p2, v0

    :goto_0
    if-ge v2, p2, :cond_0

    aget-object v1, v0, v2

    .line 186
    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$300(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)Landroid/widget/ArrayAdapter;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 187
    invoke-virtual {v1, p0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;I)V
    .locals 0

    .line 156
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->attach(I)V

    return-void
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;)V
    .locals 0

    .line 156
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->detach()V

    return-void
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;Z)V
    .locals 0

    .line 156
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->setPressed(Z)V

    return-void
.end method

.method private attach(I)V
    .locals 5

    .line 191
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$400(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    move-result-object v0

    aget-object v0, v0, p1

    .line 192
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mExpandedView:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 193
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mButtonIcon:Landroid/widget/ImageView;

    iget v3, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->iconResourceId:I

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 194
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mContext:Landroid/content/Context;

    iget v3, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->localeResourceId:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 195
    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mButtonIcon:Landroid/widget/ImageView;

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 196
    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->changeViewHolder(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;)V

    .line 198
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$500(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    move-result-object v0

    aget-object v0, v0, p1

    .line 200
    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mAttachedButton:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 202
    instance-of v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 203
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mToggleableSwitch:Landroidx/appcompat/widget/SwitchCompat;

    move-object v2, v0

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-boolean v2, v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->isToggleable:Z

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 204
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mToggleableSwitch:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/SwitchCompat;->setVisibility(I)V

    goto :goto_0

    .line 206
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mToggleableSwitch:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/SwitchCompat;->setVisibility(I)V

    .line 209
    :goto_0
    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeycodes:[S

    const/4 v0, 0x0

    .line 214
    :goto_1
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeycodes:[S

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 215
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeySpinners:[Landroid/widget/Spinner;

    aget-object v1, v1, v0

    const/4 v2, 0x1

    .line 216
    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 217
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeycodes:[S

    aget-short v2, v2, v0

    if-gez v2, :cond_1

    .line 219
    iget-object v4, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-static {v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$600(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)I

    move-result v4

    goto :goto_2

    .line 220
    :cond_1
    invoke-static {v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getIndexByValue(I)I

    move-result v2

    iget-object v4, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-static {v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$600(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)I

    move-result v4

    :goto_2
    add-int/2addr v2, v4

    .line 221
    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 224
    :cond_2
    :goto_3
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeySpinners:[Landroid/widget/Spinner;

    array-length v2, v1

    if-ge v0, v2, :cond_3

    .line 225
    aget-object v1, v1, v0

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setEnabled(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 227
    :cond_3
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->updateKeycodeLabel()V

    .line 229
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mAttachedPosition:I

    return-void
.end method

.method private detach()V
    .locals 2

    .line 232
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$400(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    move-result-object v0

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mAttachedPosition:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->changeViewHolder(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;)V

    const/4 v0, -0x1

    .line 233
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mAttachedPosition:I

    .line 234
    iput-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mAttachedButton:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    return-void
.end method

.method private setPressed(Z)V
    .locals 1

    .line 237
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p1, :cond_0

    const p1, 0x2000ff00

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private updateKeycodeLabel()V
    .locals 9

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 243
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$600(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)I

    move-result v1

    add-int/lit8 v1, v1, -0x6

    .line 244
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeySpinners:[Landroid/widget/Spinner;

    array-length v3, v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v3, :cond_2

    aget-object v7, v2, v6

    .line 245
    invoke-virtual {v7}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v8

    if-ne v8, v1, :cond_0

    goto :goto_2

    :cond_0
    if-nez v4, :cond_1

    .line 246
    const-string v8, " + "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 248
    :goto_1
    invoke-virtual {v7}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 250
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-static {v2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$300(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)Landroid/widget/ArrayAdapter;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    :cond_3
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeycodeLabel:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 297
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mAttachedButton:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    instance-of v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    if-nez v1, :cond_0

    return-void

    .line 298
    :cond_0
    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iput-boolean p2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->isToggleable:Z

    .line 300
    :try_start_0
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->save()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 302
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 282
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mExpandedView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eqz p1, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 286
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mExpansionIndicator:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setRotation(F)V

    .line 287
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mExpandedView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 290
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mExpansionIndicator:Landroid/widget/ImageView;

    const/high16 v1, 0x43340000    # 180.0f

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 291
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mExpandedView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 256
    iget p2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mAttachedPosition:I

    const/4 p4, -0x1

    if-ne p2, p4, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x0

    .line 258
    :goto_0
    iget-object p5, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeySpinners:[Landroid/widget/Spinner;

    array-length v0, p5

    if-ge p2, v0, :cond_1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeycodes:[S

    array-length v0, v0

    if-ge p2, v0, :cond_1

    .line 259
    aget-object p5, p5, p2

    invoke-virtual {p1, p5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, -0x1

    :cond_2
    if-ne p2, p4, :cond_3

    return-void

    .line 264
    :cond_3
    iget-object p4, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-static {p4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$600(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)I

    move-result p4

    sub-int p4, p3, p4

    .line 265
    iget-object p5, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-static {p5}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->access$600(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)I

    move-result p5

    if-gt p3, p5, :cond_4

    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeycodes:[S

    int-to-short p4, p4

    aput-short p4, p3, p2

    goto :goto_1

    .line 266
    :cond_4
    iget-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->mKeycodes:[S

    invoke-static {p4}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getValueByIndex(I)S

    move-result p4

    aput-short p4, p3, p2

    .line 267
    :goto_1
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->updateKeycodeLabel()V

    .line 269
    :try_start_0
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->save()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p2

    .line 271
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

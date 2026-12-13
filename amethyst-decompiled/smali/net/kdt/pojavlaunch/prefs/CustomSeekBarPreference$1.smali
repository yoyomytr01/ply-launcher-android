.class Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;
.super Ljava/lang/Object;
.source "CustomSeekBarPreference.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->onBindViewHolder(Landroidx/preference/PreferenceViewHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 70
    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 74
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->access$000(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)I

    move-result p1

    add-int/2addr p2, p1

    .line 75
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->getSeekBarIncrement()I

    move-result p1

    div-int/2addr p2, p1

    .line 76
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->getSeekBarIncrement()I

    move-result p1

    mul-int p2, p2, p1

    .line 77
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->access$000(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)I

    move-result p1

    sub-int/2addr p2, p1

    .line 79
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->access$100(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p3, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-static {p3}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->access$000(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)I

    move-result p3

    add-int/2addr p2, p3

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->access$200(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 89
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->access$000(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)I

    move-result v0

    add-int/2addr p1, v0

    .line 90
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->getSeekBarIncrement()I

    move-result v0

    div-int/2addr p1, v0

    .line 91
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->getSeekBarIncrement()I

    move-result v0

    mul-int p1, p1, v0

    .line 92
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->access$000(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)I

    move-result v0

    sub-int/2addr p1, v0

    .line 94
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->access$000(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)I

    move-result v1

    add-int/2addr p1, v1

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 95
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->access$200(Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;)V

    return-void
.end method

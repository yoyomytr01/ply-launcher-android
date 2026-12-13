.class public Lnet/kdt/pojavlaunch/CustomControlsActivity;
.super Lnet/kdt/pojavlaunch/BaseActivity;
.source "CustomControlsActivity.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;


# instance fields
.field private mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

.field private mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private mDrawerNavigationView:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public exitEditor()V
    .locals 0

    .line 86
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onBackPressed()V

    return-void
.end method

.method synthetic lambda$onCreate$0$net-kdt-pojavlaunch-CustomControlsActivity(Landroid/view/View;)V
    .locals 1

    .line 39
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mDrawerNavigationView:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$onCreate$1$net-kdt-pojavlaunch-CustomControlsActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 0
    packed-switch p3, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    const p1, 0x7f1001e6

    .line 53
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/CustomControlsActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iget-object p3, p2, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayoutFileName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->saveToDirectory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/provider/DocumentsContract;->buildDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 55
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 56
    const-string p3, "android.intent.action.SEND"

    invoke-virtual {p2, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 57
    const-string p3, "android.intent.extra.STREAM"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 58
    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 59
    const-string p1, "application/json"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 60
    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/CustomControlsActivity;->startActivity(Landroid/content/Intent;)V

    .line 62
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mLayoutFileName:Ljava/lang/String;

    invoke-static {p2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 63
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/CustomControlsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 65
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 50
    :pswitch_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openSetDefaultDialog()V

    goto :goto_0

    .line 49
    :pswitch_2
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openSaveDialog(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    goto :goto_0

    .line 48
    :pswitch_3
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openLoadDialog()V

    goto :goto_0

    .line 47
    :pswitch_4
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    new-instance p2, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    invoke-direct {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;-><init>()V

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addJoystickButton(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V

    goto :goto_0

    .line 46
    :pswitch_5
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    new-instance p2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    invoke-direct {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;-><init>()V

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addDrawer(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V

    goto :goto_0

    .line 45
    :pswitch_6
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    new-instance p2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const-string p3, "New"

    invoke-direct {p2, p3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addControlButton(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 69
    :goto_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {p1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 1

    .line 81
    iget-object v0, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->askToExit(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 30
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d001d

    .line 32
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/CustomControlsActivity;->setContentView(I)V

    const p1, 0x7f0a00ac

    .line 34
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/CustomControlsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    const p1, 0x7f0a00ad

    .line 35
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/CustomControlsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const p1, 0x7f0a00ae

    .line 36
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/CustomControlsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mDrawerNavigationView:Landroid/widget/ListView;

    const p1, 0x7f0a00c7

    .line 37
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/CustomControlsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 39
    new-instance v0, Lnet/kdt/pojavlaunch/CustomControlsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/CustomControlsActivity$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/CustomControlsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->setDrawerLockMode(I)V

    .line 42
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mDrawerNavigationView:Landroid/widget/ListView;

    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/CustomControlsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f030003

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    const v3, 0x1090003

    invoke-direct {v1, p0, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 43
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mDrawerNavigationView:Landroid/widget/ListView;

    new-instance v1, Lnet/kdt/pojavlaunch/CustomControlsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/CustomControlsActivity$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/CustomControlsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 71
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setModifiable(Z)V

    .line 73
    :try_start_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/CustomControlsActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULTCTRL_PATH:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->loadLayout(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 75
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

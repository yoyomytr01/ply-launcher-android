.class public Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment;
.super Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;
.source "NeoForgeInstallFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment<",
        "Ljava/util/List<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# static fields
.field private static final NEOFORGE_METADATA_URL:Ljava/lang/String; = "https://maven.neoforged.net/releases/net/neoforged/neoforge/maven-metadata.xml"

.field public static final TAG:Ljava/lang/String; = "NeoForgeInstallFragment"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    const-string v0, "NeoForgeInstallFragment"

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static downloadNeoForgeVersions()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 70
    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v1

    .line 71
    invoke-virtual {v1}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v1
    :try_end_0
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_0} :catch_2

    .line 79
    :try_start_1
    const-string v2, "https://maven.neoforged.net/releases/net/neoforged/neoforge/maven-metadata.xml"

    const-string v3, "neoforge_versions"

    new-instance v4, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1}, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment$$ExternalSyntheticLambda0;-><init>(Ljavax/xml/parsers/SAXParser;)V

    invoke-static {v2, v3, v4}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadStringCached(Ljava/lang/String;Ljava/lang/String;Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;
    :try_end_1
    .catch Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 91
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0

    :catch_2
    move-exception v1

    goto :goto_1

    :catch_3
    move-exception v1

    .line 73
    :goto_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method static synthetic lambda$downloadNeoForgeVersions$0(Ljavax/xml/parsers/SAXParser;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;
        }
    .end annotation

    .line 81
    :try_start_0
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;-><init>()V

    .line 82
    new-instance v1, Lorg/xml/sax/InputSource;

    new-instance v2, Ljava/io/StringReader;

    invoke-direct {v2, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    invoke-virtual {p0, v1, v0}, Ljavax/xml/parsers/SAXParser;->parse(Lorg/xml/sax/InputSource;Lorg/xml/sax/helpers/DefaultHandler;)V

    .line 83
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;->getVersions()Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 87
    :goto_0
    new-instance p1, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;-><init>(Ljava/lang/Exception;)V

    throw p1
.end method


# virtual methods
.method public bridge synthetic createAdapter(Ljava/lang/Object;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 38
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment;->createAdapter(Ljava/util/List;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;

    move-result-object p1

    return-object p1
.end method

.method public createAdapter(Ljava/util/List;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/view/LayoutInflater;",
            ")",
            "Landroid/widget/ExpandableListAdapter;"
        }
    .end annotation

    .line 99
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeVersionListAdapter;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/NeoForgeVersionListAdapter;-><init>(Ljava/util/List;Landroid/view/LayoutInflater;)V

    return-object v0
.end method

.method public createDownloadTask(Ljava/lang/Object;Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)Ljava/lang/Runnable;
    .locals 1

    .line 104
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;

    check-cast p1, Ljava/lang/String;

    invoke-direct {v0, p2, p1}, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Ljava/lang/String;)V

    return-object v0
.end method

.method public getNoDataMsg()I
    .locals 1

    const v0, 0x7f100164

    return v0
.end method

.method public getTitleText()I
    .locals 1

    const v0, 0x7f100166

    return v0
.end method

.method public bridge synthetic loadVersionList()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment;->loadVersionList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public loadVersionList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 64
    invoke-static {}, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment;->downloadNeoForgeVersions()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 49
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->onAttach(Landroid/content/Context;)V

    return-void
.end method

.method public onDownloadFinished(Landroid/content/Context;Ljava/io/File;)V
    .locals 3

    .line 109
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 110
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-jar "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " --install-client"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "javaArgs"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string v1, "openLogOutput"

    const/4 v2, 0x1

    .line 112
    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 113
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

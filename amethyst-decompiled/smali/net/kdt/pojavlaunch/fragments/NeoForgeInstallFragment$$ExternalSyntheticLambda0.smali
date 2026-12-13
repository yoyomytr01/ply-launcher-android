.class public final synthetic Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;


# instance fields
.field public final synthetic f$0:Ljavax/xml/parsers/SAXParser;


# direct methods
.method public synthetic constructor <init>(Ljavax/xml/parsers/SAXParser;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment$$ExternalSyntheticLambda0;->f$0:Ljavax/xml/parsers/SAXParser;

    return-void
.end method


# virtual methods
.method public final process(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment$$ExternalSyntheticLambda0;->f$0:Ljavax/xml/parsers/SAXParser;

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment;->lambda$downloadNeoForgeVersions$0(Ljavax/xml/parsers/SAXParser;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

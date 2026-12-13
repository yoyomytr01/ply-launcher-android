.class public Lcom/ipaulpro/afilechooser/FileListAdapter;
.super Landroid/widget/BaseAdapter;
.source "FileListAdapter.java"


# static fields
.field private static final ICON_FILE:I = 0x7f08007a

.field private static final ICON_FOLDER:I = 0x7f08007c


# instance fields
.field private mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mData:Ljava/util/List;

    .line 45
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public add(Ljava/io/File;)V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    invoke-virtual {p0}, Lcom/ipaulpro/afilechooser/FileListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public clear()V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 65
    invoke-virtual {p0}, Lcom/ipaulpro/afilechooser/FileListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/io/File;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 35
    invoke-virtual {p0, p1}, Lcom/ipaulpro/afilechooser/FileListAdapter;->getItem(I)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getListItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mData:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 103
    iget-object p2, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x1090003

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 105
    :cond_0
    move-object p3, p2

    check-cast p3, Landroid/widget/TextView;

    .line 108
    invoke-virtual {p0, p1}, Lcom/ipaulpro/afilechooser/FileListAdapter;->getItem(I)Ljava/io/File;

    move-result-object p1

    .line 111
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1

    const p1, 0x7f08007c

    goto :goto_0

    :cond_1
    const p1, 0x7f08007a

    .line 115
    :goto_0
    invoke-virtual {p3, p1, v0, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    const/16 p1, 0x14

    .line 116
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    return-object p2
.end method

.method public insert(Ljava/io/File;I)V
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 60
    invoke-virtual {p0}, Lcom/ipaulpro/afilechooser/FileListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public remove(Ljava/io/File;)V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 55
    invoke-virtual {p0}, Lcom/ipaulpro/afilechooser/FileListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setListItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 94
    iput-object p1, p0, Lcom/ipaulpro/afilechooser/FileListAdapter;->mData:Ljava/util/List;

    .line 95
    invoke-virtual {p0}, Lcom/ipaulpro/afilechooser/FileListAdapter;->notifyDataSetChanged()V

    return-void
.end method

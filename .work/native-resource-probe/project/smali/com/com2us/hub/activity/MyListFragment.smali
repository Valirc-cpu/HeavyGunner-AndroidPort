.class public Lcom/com2us/hub/activity/MyListFragment;
.super Landroid/support/v4/app/ListFragment;

# interfaces
.implements Landroid/support/v4/app/LoaderManager$LoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/MyListFragment$a;,
        Lcom/com2us/hub/activity/MyListFragment$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v4/app/ListFragment;",
        "Landroid/support/v4/app/LoaderManager$LoaderCallbacks",
        "<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "FragmentTabs"

.field private static final a:[Ljava/lang/String;

.field private static final b:[Ljava/lang/String;

.field private static final c:I = 0x3e8


# instance fields
.field private a:I

.field private a:Landroid/view/LayoutInflater;

.field private a:Lcom/com2us/hub/activity/MyListFragment$a;

.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private b:I

.field private b:Ljava/lang/String;

.field private final d:I

.field private final e:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Lorem"

    aput-object v1, v0, v3

    const-string v1, "ipsum"

    aput-object v1, v0, v4

    const-string v1, "dolor"

    aput-object v1, v0, v5

    const-string v1, "sit"

    aput-object v1, v0, v6

    const-string v1, "amet"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "consectetur"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "adipiscing"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "elit"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Fusce"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "pharetra"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "luctus"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "sodales"

    aput-object v2, v0, v1

    sput-object v0, Lcom/com2us/hub/activity/MyListFragment;->a:[Ljava/lang/String;

    const/16 v0, 0xf

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "I"

    aput-object v1, v0, v3

    const-string v1, "II"

    aput-object v1, v0, v4

    const-string v1, "III"

    aput-object v1, v0, v5

    const-string v1, "IV"

    aput-object v1, v0, v6

    const-string v1, "V"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "VI"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "VII"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "VIII"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "IX"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "X"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "XI"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "XII"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "XIII"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "XIV"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "XV"

    aput-object v2, v0, v1

    sput-object v0, Lcom/com2us/hub/activity/MyListFragment;->b:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/support/v4/app/ListFragment;-><init>()V

    sget v0, Lcom/com2us/hub/R$color;->HubDarkGray:I

    iput v0, p0, Lcom/com2us/hub/activity/MyListFragment;->d:I

    sget v0, Lcom/com2us/hub/R$color;->HubDarkGray:I

    iput v0, p0, Lcom/com2us/hub/activity/MyListFragment;->e:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Landroid/support/v4/app/ListFragment;-><init>()V

    sget v0, Lcom/com2us/hub/R$color;->HubDarkGray:I

    iput v0, p0, Lcom/com2us/hub/activity/MyListFragment;->d:I

    sget v0, Lcom/com2us/hub/R$color;->HubDarkGray:I

    iput v0, p0, Lcom/com2us/hub/activity/MyListFragment;->e:I

    iput-object p1, p0, Lcom/com2us/hub/activity/MyListFragment;->b:Ljava/lang/String;

    const-string v0, "home"

    iget-object v1, p0, Lcom/com2us/hub/activity/MyListFragment;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/com2us/hub/activity/MyListFragment;->a:[Ljava/lang/String;

    array-length v0, v0

    :goto_0
    iput v0, p0, Lcom/com2us/hub/activity/MyListFragment;->a:I

    const-string v0, "FragmentTabs"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Constructor: tag="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/MyListFragment;->b:[Ljava/lang/String;

    array-length v0, v0

    goto :goto_0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/MyListFragment;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/MyListFragment;->d:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/MyListFragment;)Landroid/view/LayoutInflater;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment;->a:Landroid/view/LayoutInflater;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/MyListFragment;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/MyListFragment;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/MyListFragment;->e:I

    return v0
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/support/v4/app/ListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/MyListFragment;->setRetainInstance(Z)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/MyListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/MyListFragment;->a:Landroid/view/LayoutInflater;

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment;->a:Lcom/com2us/hub/activity/MyListFragment$a;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/MyListFragment;->a:Ljava/util/ArrayList;

    new-instance v0, Lcom/com2us/hub/activity/MyListFragment$a;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/MyListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/MyListFragment;->a:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/MyListFragment$a;-><init>(Lcom/com2us/hub/activity/MyListFragment;Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/MyListFragment;->a:Lcom/com2us/hub/activity/MyListFragment$a;

    :cond_0
    invoke-virtual {p0}, Lcom/com2us/hub/activity/MyListFragment;->getListView()Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/MyListFragment;->a:Lcom/com2us/hub/activity/MyListFragment$a;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/MyListFragment;->getLoaderManager()Landroid/support/v4/app/LoaderManager;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/support/v4/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    return-void
.end method

.method public onCreateLoader(ILandroid/os/Bundle;)Landroid/support/v4/content/Loader;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/com2us/hub/activity/ih;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/MyListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/activity/ih;-><init>(Lcom/com2us/hub/activity/MyListFragment;Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/support/v4/content/AsyncTaskLoader;->forceLoad()V

    return-object v0
.end method

.method public bridge synthetic onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Landroid/support/v4/content/Loader;

    check-cast p2, Ljava/lang/Void;

    invoke-virtual {p0, p1, p2}, Lcom/com2us/hub/activity/MyListFragment;->onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Void;)V

    return-void
.end method

.method public onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Void;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/lang/Void;",
            ">;",
            "Ljava/lang/Void;",
            ")V"
        }
    .end annotation

    iget-object v1, p0, Lcom/com2us/hub/activity/MyListFragment;->a:Ljava/util/ArrayList;

    const-string v0, "home"

    iget-object v2, p0, Lcom/com2us/hub/activity/MyListFragment;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/com2us/hub/activity/MyListFragment;->a:[Ljava/lang/String;

    iget v2, p0, Lcom/com2us/hub/activity/MyListFragment;->b:I

    aget-object v0, v0, v2

    :goto_0
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment;->a:Lcom/com2us/hub/activity/MyListFragment$a;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MyListFragment$a;->notifyDataSetChanged()V

    iget v0, p0, Lcom/com2us/hub/activity/MyListFragment;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/MyListFragment;->b:I

    iget v0, p0, Lcom/com2us/hub/activity/MyListFragment;->b:I

    iget v1, p0, Lcom/com2us/hub/activity/MyListFragment;->a:I

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/MyListFragment;->getLoaderManager()Landroid/support/v4/app/LoaderManager;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/support/v4/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    const-string v0, "FragmentTabs"

    const-string v1, "onLoadFinished(): loading next..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/MyListFragment;->b:[Ljava/lang/String;

    iget v2, p0, Lcom/com2us/hub/activity/MyListFragment;->b:I

    aget-object v0, v0, v2

    goto :goto_0

    :cond_1
    const-string v0, "FragmentTabs"

    const-string v1, "onLoadFinished(): done loading!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public onLoaderReset(Landroid/support/v4/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

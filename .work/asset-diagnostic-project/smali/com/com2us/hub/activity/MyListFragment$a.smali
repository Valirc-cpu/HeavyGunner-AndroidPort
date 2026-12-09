.class Lcom/com2us/hub/activity/MyListFragment$a;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/MyListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/MyListFragment;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/MyListFragment;Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/com2us/hub/activity/MyListFragment$a;->a:Lcom/com2us/hub/activity/MyListFragment;

    sget v0, Lcom/com2us/hub/R$layout;->list_item:I

    sget v1, Lcom/com2us/hub/R$id;->text:I

    invoke-direct {p0, p2, v0, v1, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;IILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$a;->a:Lcom/com2us/hub/activity/MyListFragment;

    invoke-static {v0}, Lcom/com2us/hub/activity/MyListFragment;->a(Lcom/com2us/hub/activity/MyListFragment;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/com2us/hub/R$layout;->list_item:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/com2us/hub/activity/MyListFragment$b;

    iget-object v1, p0, Lcom/com2us/hub/activity/MyListFragment$a;->a:Lcom/com2us/hub/activity/MyListFragment;

    invoke-direct {v0, v1, p2}, Lcom/com2us/hub/activity/MyListFragment$b;-><init>(Lcom/com2us/hub/activity/MyListFragment;Landroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v1, v0

    :goto_0
    invoke-virtual {v1}, Lcom/com2us/hub/activity/MyListFragment$b;->a()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/MyListFragment$a;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Lcom/com2us/hub/activity/MyListFragment$b;->a()Landroid/view/View;

    move-result-object v1

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$a;->a:Lcom/com2us/hub/activity/MyListFragment;

    invoke-static {v0}, Lcom/com2us/hub/activity/MyListFragment;->a(Lcom/com2us/hub/activity/MyListFragment;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "home"

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$a;->a:Lcom/com2us/hub/activity/MyListFragment;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MyListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/MyListFragment$a;->a:Lcom/com2us/hub/activity/MyListFragment;

    invoke-static {v2}, Lcom/com2us/hub/activity/MyListFragment;->a(Lcom/com2us/hub/activity/MyListFragment;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    :goto_1
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    return-object p2

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MyListFragment$b;

    move-object v1, v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$a;->a:Lcom/com2us/hub/activity/MyListFragment;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MyListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/MyListFragment$a;->a:Lcom/com2us/hub/activity/MyListFragment;

    invoke-static {v2}, Lcom/com2us/hub/activity/MyListFragment;->b(Lcom/com2us/hub/activity/MyListFragment;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    goto :goto_1
.end method

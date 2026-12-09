.class Lcom/com2us/hub/activity/MyListFragment$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/MyListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field private final a:Landroid/view/View;

.field private a:Landroid/widget/TextView;

.field final synthetic a:Lcom/com2us/hub/activity/MyListFragment;

.field private b:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/MyListFragment;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/MyListFragment$b;->a:Lcom/com2us/hub/activity/MyListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/com2us/hub/activity/MyListFragment$b;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public a()Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$b;->b:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$b;->a:Landroid/view/View;

    sget v1, Lcom/com2us/hub/R$id;->bar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$b;->b:Landroid/view/View;

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$b;->b:Landroid/view/View;

    return-object v0
.end method

.method public a()Landroid/widget/TextView;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$b;->a:Landroid/widget/TextView;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$b;->a:Landroid/view/View;

    sget v1, Lcom/com2us/hub/R$id;->text:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$b;->a:Landroid/widget/TextView;

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/MyListFragment$b;->a:Landroid/widget/TextView;

    return-object v0
.end method

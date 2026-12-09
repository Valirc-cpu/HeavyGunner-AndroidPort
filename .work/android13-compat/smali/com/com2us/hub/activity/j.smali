.class Lcom/com2us/hub/activity/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/i;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/i;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/j;->a:Lcom/com2us/hub/activity/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/j;->a:Lcom/com2us/hub/activity/i;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 12

    const/4 v9, 0x0

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSAuth;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;-><init>()V

    invoke-virtual {v0}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;->getPublicAvatarList()Ljava/util/HashMap;

    move-result-object v10

    iget-object v0, p0, Lcom/com2us/hub/activity/j;->a:Lcom/com2us/hub/activity/i;

    invoke-static {v0}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/k;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/k;-><init>(Lcom/com2us/hub/activity/j;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->runOnUiThread(Ljava/lang/Runnable;)V

    const-string v0, "keys"

    invoke-virtual {v10, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "keys"

    invoke-virtual {v10, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/util/ArrayList;

    move v8, v9

    :goto_0
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v8, v0, :cond_1

    :cond_0
    :goto_1
    return-void

    :cond_1
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/j;->a:Lcom/com2us/hub/activity/i;

    invoke-static {v0}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "R.layout.hub_item_pubavatar_cell"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    const-string v0, "R.id.subject"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const-string v0, "R.id.grid"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/GridView;

    iget-object v0, p0, Lcom/com2us/hub/activity/j;->a:Lcom/com2us/hub/activity/i;

    invoke-static {v0}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    move v0, v9

    :goto_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/j;->a:Lcom/com2us/hub/activity/i;

    invoke-static {v0}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v11

    new-instance v0, Lcom/com2us/hub/activity/l;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/com2us/hub/activity/l;-><init>(Lcom/com2us/hub/activity/j;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Landroid/widget/GridView;)V

    invoke-virtual {v11, v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->runOnUiThread(Ljava/lang/Runnable;)V

    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    const-string v0, "errorcode"

    invoke-virtual {v10, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "errormsg"

    invoke-virtual {v10, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/j;->a:Lcom/com2us/hub/activity/i;

    invoke-static {v0}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->finish()V

    goto/16 :goto_1
.end method

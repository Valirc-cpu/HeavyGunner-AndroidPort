.class Lcom/com2us/hub/activity/eW;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field final synthetic a:Lcom/com2us/hub/activity/eV;

.field private final synthetic a:Lcom/com2us/hub/api/resource/User;

.field private final synthetic a:Ljava/util/ArrayList;

.field private final synthetic b:I

.field private final synthetic b:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/eV;Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/com2us/hub/api/resource/User;II)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    iput-object p2, p0, Lcom/com2us/hub/activity/eW;->a:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/com2us/hub/activity/eW;->b:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/api/resource/User;

    iput p5, p0, Lcom/com2us/hub/activity/eW;->a:I

    iput p6, p0, Lcom/com2us/hub/activity/eW;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v1, 0x0

    const/4 v5, 0x3

    move v2, v1

    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_0

    :goto_1
    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, p0, Lcom/com2us/hub/activity/eW;->a:I

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_2
    iget v0, p0, Lcom/com2us/hub/activity/eW;->b:I

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_3
    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->notifyDataSetChanged()V

    :goto_4
    return-void

    :cond_0
    const-string v3, "mj"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v0, "games load "

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/GameItem;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/GameItem;->gamename:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    iget-object v3, v0, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/GameItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_0

    :cond_1
    const-string v2, "mj"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v0, "friends load "

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v0

    iget-object v2, v0, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_1

    :cond_2
    iget v0, p0, Lcom/com2us/hub/activity/eW;->a:I

    if-gt v0, v5, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto/16 :goto_2

    :catch_0
    move-exception v0

    goto/16 :goto_4

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto/16 :goto_2

    :cond_4
    iget v0, p0, Lcom/com2us/hub/activity/eW;->b:I

    if-gt v0, v5, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto/16 :goto_3

    :cond_5
    iget-object v0, p0, Lcom/com2us/hub/activity/eW;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3
.end method

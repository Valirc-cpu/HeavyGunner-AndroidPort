.class Lcom/com2us/hub/activity/ce;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field final synthetic a:Lcom/com2us/hub/activity/cc;

.field private final synthetic a:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/cc;Ljava/util/ArrayList;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ce;->a:Lcom/com2us/hub/activity/cc;

    iput-object p2, p0, Lcom/com2us/hub/activity/ce;->a:Ljava/util/ArrayList;

    iput p3, p0, Lcom/com2us/hub/activity/ce;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ce;->a:Lcom/com2us/hub/activity/cc;

    invoke-static {v0}, Lcom/com2us/hub/activity/cc;->a(Lcom/com2us/hub/activity/cc;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    iget-object v1, v0, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/ce;->a:Ljava/util/ArrayList;

    iget v2, p0, Lcom/com2us/hub/activity/ce;->a:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/GameItem;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

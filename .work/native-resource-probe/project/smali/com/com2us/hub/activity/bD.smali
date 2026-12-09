.class Lcom/com2us/hub/activity/bD;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/bA;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bA;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bD;->a:Lcom/com2us/hub/activity/bA;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bD;->a:Lcom/com2us/hub/activity/bA;

    invoke-static {v0}, Lcom/com2us/hub/activity/bA;->a(Lcom/com2us/hub/activity/bA;)Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/bD;->a:Lcom/com2us/hub/activity/bA;

    invoke-static {v0}, Lcom/com2us/hub/activity/bA;->a(Lcom/com2us/hub/activity/bA;)Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

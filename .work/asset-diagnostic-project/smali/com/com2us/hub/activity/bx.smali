.class Lcom/com2us/hub/activity/bx;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bx;->a:Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bx;->a:Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)Lcom/com2us/hub/activity/FriendListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

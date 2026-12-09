.class Lcom/com2us/hub/activity/eQ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/eO;

.field private final synthetic a:Lcom/com2us/hub/api/resource/User;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/eO;Lcom/com2us/hub/api/resource/User;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eQ;->a:Lcom/com2us/hub/activity/eO;

    iput-object p2, p0, Lcom/com2us/hub/activity/eQ;->a:Lcom/com2us/hub/api/resource/User;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/eQ;->a:Lcom/com2us/hub/activity/eO;

    invoke-static {v0}, Lcom/com2us/hub/activity/eO;->a(Lcom/com2us/hub/activity/eO;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/com2us/hub/activity/eQ;->a:Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

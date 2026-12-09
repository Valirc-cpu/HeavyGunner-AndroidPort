.class public Lcom/com2us/hub/api/async/AsyncFriendRequestAction;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field private a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;

.field private final a:Ljava/lang/String;

.field private final b:Ljava/lang/String;

.field private final c:Ljava/lang/String;

.field private final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "accept"

    iput-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a:Ljava/lang/String;

    const-string v0, "cancel"

    iput-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->b:Ljava/lang/String;

    const-string v0, "deny"

    iput-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->c:Ljava/lang/String;

    const-string v0, "remove"

    iput-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->d:Ljava/lang/String;

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;

    return-object v0
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/api/async/j;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/com2us/hub/api/async/j;-><init>(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

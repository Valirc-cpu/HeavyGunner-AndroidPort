.class public Lcom/com2us/hub/api/async/AsyncFriendList;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field private a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendList;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncFriendList;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncFriendList;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendList;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendList;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendList;->a:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendList;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendList;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendList;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendList;

    return-object v0
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;IILcom/com2us/hub/rosemary/RosemaryType$FriendType;)V
    .locals 7

    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lcom/com2us/hub/api/async/g;

    move-object v1, p0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/com2us/hub/api/async/g;-><init>(Lcom/com2us/hub/api/async/AsyncFriendList;Ljava/lang/String;IILcom/com2us/hub/rosemary/RosemaryType$FriendType;)V

    invoke-direct {v6, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    return-void
.end method

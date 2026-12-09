.class public Lcom/com2us/hub/api/async/AsyncFriendSearch;
.super Ljava/lang/Object;


# instance fields
.field a:Landroid/content/Context;

.field a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncFriendSearch;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncFriendSearch;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;

    return-void
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/api/async/m;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/com2us/hub/api/async/m;-><init>(Lcom/com2us/hub/api/async/AsyncFriendSearch;Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

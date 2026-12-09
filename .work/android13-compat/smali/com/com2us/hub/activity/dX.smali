.class Lcom/com2us/hub/activity/dX;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfo;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dX;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/dX;)Lcom/com2us/hub/activity/ActivityMyInfo;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/dX;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    return-object v0
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/dX;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    new-instance v1, Lcom/com2us/hub/activity/dZ;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/dZ;-><init>(Lcom/com2us/hub/activity/dX;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfo;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/User;Ljava/util/ArrayList;ILjava/util/ArrayList;I)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/com2us/hub/api/resource/User;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;I",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/GameItem;",
            ">;I)V"
        }
    .end annotation

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {}, Lcom/com2us/hub/activity/ActivityMyInfo;->a()I

    move-result v1

    mul-int v5, v0, v1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {}, Lcom/com2us/hub/activity/ActivityMyInfo;->a()I

    move-result v1

    mul-int v6, v0, v1

    iget-object v9, p0, Lcom/com2us/hub/activity/dX;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    new-instance v0, Lcom/com2us/hub/activity/dY;

    move-object v1, p0

    move-object v2, p4

    move-object v3, p2

    move-object v4, p1

    move v7, p5

    move v8, p3

    invoke-direct/range {v0 .. v8}, Lcom/com2us/hub/activity/dY;-><init>(Lcom/com2us/hub/activity/dX;Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/com2us/hub/api/resource/User;IIII)V

    invoke-virtual {v9, v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

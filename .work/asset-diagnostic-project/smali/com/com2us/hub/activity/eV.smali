.class Lcom/com2us/hub/activity/eV;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfoEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eV;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/eV;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    return-object v0
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/eV;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v1, Lcom/com2us/hub/activity/eX;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eX;-><init>(Lcom/com2us/hub/activity/eV;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/User;Ljava/util/ArrayList;ILjava/util/ArrayList;I)V
    .locals 8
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

    iget-object v7, p0, Lcom/com2us/hub/activity/eV;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v0, Lcom/com2us/hub/activity/eW;

    move-object v1, p0

    move-object v2, p4

    move-object v3, p2

    move-object v4, p1

    move v5, p5

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/com2us/hub/activity/eW;-><init>(Lcom/com2us/hub/activity/eV;Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/com2us/hub/api/resource/User;II)V

    invoke-virtual {v7, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

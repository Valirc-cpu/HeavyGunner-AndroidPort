.class Lcom/com2us/hub/activity/dZ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/dX;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/dX;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dZ;->a:Lcom/com2us/hub/activity/dX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/com2us/hub/activity/dZ;->a:Lcom/com2us/hub/activity/dX;

    invoke-static {v0}, Lcom/com2us/hub/activity/dX;->a(Lcom/com2us/hub/activity/dX;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->a(Lcom/com2us/hub/activity/ActivityMyInfo;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dZ;->a:Lcom/com2us/hub/activity/dX;

    invoke-static {v0}, Lcom/com2us/hub/activity/dX;->a(Lcom/com2us/hub/activity/dX;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->b(Lcom/com2us/hub/activity/ActivityMyInfo;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    return-void
.end method

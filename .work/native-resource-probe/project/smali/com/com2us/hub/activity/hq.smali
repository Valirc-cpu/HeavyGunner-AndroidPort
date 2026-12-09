.class Lcom/com2us/hub/activity/hq;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:J


# direct methods
.method constructor <init>(JI)V
    .locals 0

    iput-wide p1, p0, Lcom/com2us/hub/activity/hq;->a:J

    iput p3, p0, Lcom/com2us/hub/activity/hq;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/com2us/hub/activity/HubConstant;->a()Lcom/com2us/hub/api/resource/GameDataManager;

    move-result-object v0

    iget-wide v1, p0, Lcom/com2us/hub/activity/hq;->a:J

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/api/resource/GameDataManager;->checkGameDataExist(J)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/com2us/hub/activity/hq;->a:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    :goto_0
    return-void

    :cond_0
    iget v0, p0, Lcom/com2us/hub/activity/hq;->a:I

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    goto :goto_0
.end method

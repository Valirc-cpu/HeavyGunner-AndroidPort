.class Lcom/com2us/hub/activity/hr;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:J

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic a:Z

.field private final synthetic a:[B


# direct methods
.method constructor <init>(JZLjava/lang/String;[BI)V
    .locals 0

    iput-wide p1, p0, Lcom/com2us/hub/activity/hr;->a:J

    iput-boolean p3, p0, Lcom/com2us/hub/activity/hr;->a:Z

    iput-object p4, p0, Lcom/com2us/hub/activity/hr;->a:Ljava/lang/String;

    iput-object p5, p0, Lcom/com2us/hub/activity/hr;->a:[B

    iput p6, p0, Lcom/com2us/hub/activity/hr;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    invoke-static {}, Lcom/com2us/hub/activity/HubConstant;->a()Lcom/com2us/hub/api/resource/GameDataManager;

    move-result-object v0

    iget-wide v1, p0, Lcom/com2us/hub/activity/hr;->a:J

    iget-boolean v3, p0, Lcom/com2us/hub/activity/hr;->a:Z

    iget-object v4, p0, Lcom/com2us/hub/activity/hr;->a:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/hub/activity/hr;->a:[B

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/api/resource/GameDataManager;->uploadGameData(JZLjava/lang/String;[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/com2us/hub/activity/hr;->a:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    :goto_0
    return-void

    :cond_0
    iget v0, p0, Lcom/com2us/hub/activity/hr;->a:I

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    goto :goto_0
.end method

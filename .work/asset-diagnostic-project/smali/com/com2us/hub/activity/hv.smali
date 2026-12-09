.class Lcom/com2us/hub/activity/hv;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLastLoginInfo;


# instance fields
.field private final synthetic a:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/hv;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget v0, p0, Lcom/com2us/hub/activity/hv;->a:I

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    return-void
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/User;)V
    .locals 2

    invoke-static {}, Lcom/com2us/hub/activity/HubConstant;->a()Lcom/com2us/hub/activity/ie;

    move-result-object v0

    iget-object v1, p1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    iput-object v1, v0, Lcom/com2us/hub/activity/ie;->a:Ljava/lang/String;

    invoke-static {}, Lcom/com2us/hub/activity/HubConstant;->a()Lcom/com2us/hub/activity/ie;

    move-result-object v0

    iget-object v1, p1, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    iput-object v1, v0, Lcom/com2us/hub/activity/ie;->b:Ljava/lang/String;

    iget v0, p0, Lcom/com2us/hub/activity/hv;->a:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    return-void
.end method

.class Lcom/com2us/hub/activity/B;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/A;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/A;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/B;->a:Lcom/com2us/hub/activity/A;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/B;->a:Lcom/com2us/hub/activity/A;

    invoke-static {v1}, Lcom/com2us/hub/activity/A;->a(Lcom/com2us/hub/activity/A;)Lcom/com2us/hub/activity/ActivityDirectMessage;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityDirectMessage;->a(Lcom/com2us/hub/activity/ActivityDirectMessage;)Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.class Lcom/com2us/hub/activity/C;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/A;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/A;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/C;->a:Lcom/com2us/hub/activity/A;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/C;->a:Lcom/com2us/hub/activity/A;

    invoke-static {v0}, Lcom/com2us/hub/activity/A;->a(Lcom/com2us/hub/activity/A;)Lcom/com2us/hub/activity/ActivityDirectMessage;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityDirectMessage;->a(Lcom/com2us/hub/activity/ActivityDirectMessage;)Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

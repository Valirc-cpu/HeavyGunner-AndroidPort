.class Lcom/com2us/hub/activity/im;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/TabController;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/TabController;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/im;->a:Lcom/com2us/hub/activity/TabController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/im;->a:Lcom/com2us/hub/activity/TabController;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/TabController;->setRequestedOrientation(I)V

    return-void
.end method

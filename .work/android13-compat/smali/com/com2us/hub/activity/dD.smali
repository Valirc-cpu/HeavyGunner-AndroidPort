.class Lcom/com2us/hub/activity/dD;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityLogin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityLogin;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dD;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/dD;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityLogin;->a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

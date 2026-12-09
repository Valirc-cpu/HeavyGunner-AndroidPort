.class Lcom/com2us/hub/activity/dE;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityLogin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityLogin;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dE;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/dE;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityLogin;->a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/EditText;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/dE;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityLogin;->a(Lcom/com2us/hub/activity/ActivityLogin;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

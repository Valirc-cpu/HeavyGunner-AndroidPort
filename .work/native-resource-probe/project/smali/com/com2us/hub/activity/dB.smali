.class Lcom/com2us/hub/activity/dB;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityLogin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityLogin;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dB;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/dB;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityLogin;->a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

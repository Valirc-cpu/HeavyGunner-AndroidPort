.class final Lcom/com2us/hub/facebook/LoginButton$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/facebook/Facebook$DialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/facebook/LoginButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/facebook/LoginButton;


# direct methods
.method private constructor <init>(Lcom/com2us/hub/facebook/LoginButton;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/facebook/LoginButton$b;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/facebook/LoginButton$b;-><init>(Lcom/com2us/hub/facebook/LoginButton;)V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 1

    const-string v0, "Action Canceled"

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionEvents;->onLoginError(Ljava/lang/String;)V

    return-void
.end method

.method public onComplete(Landroid/os/Bundle;)V
    .locals 0

    invoke-static {}, Lcom/com2us/hub/facebook/SessionEvents;->onLoginSuccess()V

    return-void
.end method

.method public onError(Lcom/com2us/hub/facebook/DialogError;)V
    .locals 1

    invoke-virtual {p1}, Lcom/com2us/hub/facebook/DialogError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionEvents;->onLoginError(Ljava/lang/String;)V

    return-void
.end method

.method public onFacebookError(Lcom/com2us/hub/facebook/FacebookError;)V
    .locals 1

    invoke-virtual {p1}, Lcom/com2us/hub/facebook/FacebookError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionEvents;->onLoginError(Ljava/lang/String;)V

    return-void
.end method

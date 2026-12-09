.class public abstract Lcom/com2us/hub/facebook/BaseDialogListener;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/facebook/Facebook$DialogListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    return-void
.end method

.method public onError(Lcom/com2us/hub/facebook/DialogError;)V
    .locals 0

    invoke-virtual {p1}, Lcom/com2us/hub/facebook/DialogError;->printStackTrace()V

    return-void
.end method

.method public onFacebookError(Lcom/com2us/hub/facebook/FacebookError;)V
    .locals 0

    invoke-virtual {p1}, Lcom/com2us/hub/facebook/FacebookError;->printStackTrace()V

    return-void
.end method

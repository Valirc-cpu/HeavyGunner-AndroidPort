.class Lcom/com2us/hub/activity/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityAccountEditComment;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityAccountEditComment;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/d;->a:Lcom/com2us/hub/activity/ActivityAccountEditComment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/d;->a:Lcom/com2us/hub/activity/ActivityAccountEditComment;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditComment;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lcom/com2us/hub/activity/d;->a:Lcom/com2us/hub/activity/ActivityAccountEditComment;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityAccountEditComment;->b:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "/50"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/d;->a:Lcom/com2us/hub/activity/ActivityAccountEditComment;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditComment;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isFocusable()Z

    return-void
.end method

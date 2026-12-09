.class Lcom/com2us/module/push/NotificationRegister$1;
.super Ljava/lang/Object;
.source "NotificationRegister.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/push/NotificationRegister;->setToast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$context:Landroid/content/Context;

.field private final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$intent:Landroid/content/Intent;

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .prologue
    .line 83
    iget-object v5, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    iget-object v6, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$intent:Landroid/content/Intent;

    invoke-virtual {v6}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v6

    const-string v7, "msg"

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    invoke-static {v5, v6, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    .line 85
    .local v3, "toast":Landroid/widget/Toast;
    iget-object v5, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    const-string v6, "push_toast"

    const-string v7, "layout"

    iget-object v8, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v6, v7, v8}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_0

    .line 86
    iget-object v5, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    iget-object v6, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    const-string v7, "push_toast"

    const-string v8, "layout"

    iget-object v9, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v7, v8, v9}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 88
    .local v4, "view":Landroid/view/View;
    iget-object v5, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    const-string v6, "pushtoast_title"

    const-string v7, "id"

    iget-object v8, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v6, v7, v8}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 89
    .local v2, "title":Landroid/widget/TextView;
    iget-object v5, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$intent:Landroid/content/Intent;

    invoke-virtual {v5}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "title"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object v5, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    const-string v6, "pushtoast_icon"

    const-string v7, "id"

    iget-object v8, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v6, v7, v8}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 93
    .local v0, "icon":Landroid/widget/ImageView;
    iget-object v5, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$intent:Landroid/content/Intent;

    const-string v6, "iconResID"

    iget-object v7, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v7

    iget v7, v7, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 95
    iget-object v5, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    const-string v6, "pushtoast_msg"

    const-string v7, "id"

    iget-object v8, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v6, v7, v8}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 96
    .local v1, "msg":Landroid/widget/TextView;
    iget-object v5, p0, Lcom/com2us/module/push/NotificationRegister$1;->val$intent:Landroid/content/Intent;

    invoke-virtual {v5}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "msg"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    invoke-virtual {v3, v4}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 100
    .end local v0    # "icon":Landroid/widget/ImageView;
    .end local v1    # "msg":Landroid/widget/TextView;
    .end local v2    # "title":Landroid/widget/TextView;
    .end local v4    # "view":Landroid/view/View;
    :cond_0
    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 101
    return-void
.end method

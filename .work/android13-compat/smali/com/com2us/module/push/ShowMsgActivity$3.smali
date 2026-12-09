.class Lcom/com2us/module/push/ShowMsgActivity$3;
.super Ljava/lang/Object;
.source "ShowMsgActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/push/ShowMsgActivity;->createDialog(Landroid/content/Context;Landroid/content/Intent;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/push/ShowMsgActivity;

.field private final synthetic val$context:Landroid/content/Context;

.field private final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/com2us/module/push/ShowMsgActivity;Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    iput-object p2, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$intent:Landroid/content/Intent;

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 13
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    const/4 v12, 0x3

    const/4 v11, 0x0

    .line 136
    iget-object v8, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$context:Landroid/content/Context;

    const-string v9, "notification"

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/NotificationManager;

    .line 138
    .local v6, "nm":Landroid/app/NotificationManager;
    invoke-virtual {v6}, Landroid/app/NotificationManager;->cancelAll()V

    .line 140
    iget-object v8, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$intent:Landroid/content/Intent;

    invoke-virtual {v8}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v8

    const-string v9, "bulk_id"

    invoke-virtual {v8, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_0

    const-string v8, ""

    iget-object v9, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$intent:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    const-string v10, "bulk_id"

    invoke-virtual {v9, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 141
    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Lcom/com2us/module/push/ShowMsgActivity$3$1;

    iget-object v10, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$intent:Landroid/content/Intent;

    invoke-direct {v9, p0, v10}, Lcom/com2us/module/push/ShowMsgActivity$3$1;-><init>(Lcom/com2us/module/push/ShowMsgActivity$3;Landroid/content/Intent;)V

    invoke-direct {v8, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 146
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    .line 149
    :cond_0
    iget-object v8, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$context:Landroid/content/Context;

    iget-object v9, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$intent:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    const-string v10, "noticeID"

    invoke-virtual {v9, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/com2us/module/push/PushConfig;->saveReceivedPush(Landroid/content/Context;Ljava/lang/String;)V

    .line 151
    iget-object v8, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$intent:Landroid/content/Intent;

    invoke-virtual {v8}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v8

    const-string v9, "active"

    invoke-virtual {v8, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 152
    .local v0, "active":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 155
    invoke-virtual {v0, v11, v12}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v8

    const-string v9, "web"

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 157
    const/4 v8, 0x4

    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 158
    new-instance v5, Landroid/content/Intent;

    const-string v8, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-direct {v5, v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 159
    .local v5, "marketIntent":Landroid/content/Intent;
    const/high16 v8, 0x10000000

    invoke-virtual {v5, v8}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 160
    :try_start_0
    iget-object v8, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    invoke-virtual {v8, v5}, Lcom/com2us/module/push/ShowMsgActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 175
    .end local v5    # "marketIntent":Landroid/content/Intent;
    :cond_1
    :goto_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 176
    iget-object v8, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    invoke-virtual {v8}, Lcom/com2us/module/push/ShowMsgActivity;->finish()V

    .line 177
    return-void

    .line 161
    .restart local v5    # "marketIntent":Landroid/content/Intent;
    :catch_0
    move-exception v4

    .local v4, "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 164
    .end local v4    # "e":Ljava/lang/Exception;
    .end local v5    # "marketIntent":Landroid/content/Intent;
    :cond_2
    invoke-virtual {v0, v11, v12}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v8

    const-string v9, "app"

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 165
    iget-object v8, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$intent:Landroid/content/Intent;

    invoke-virtual {v8}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v8

    const-string v9, "packageName"

    invoke-virtual {v8, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 166
    .local v7, "packageName":Ljava/lang/String;
    iget-object v8, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->val$intent:Landroid/content/Intent;

    invoke-virtual {v8}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v8

    const-string v9, "className"

    invoke-virtual {v8, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 167
    .local v2, "className":Ljava/lang/String;
    new-instance v3, Landroid/content/ComponentName;

    invoke-direct {v3, v7, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    .local v3, "compName":Landroid/content/ComponentName;
    new-instance v1, Landroid/content/Intent;

    const-string v8, "android.intent.action.MAIN"

    invoke-direct {v1, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 169
    .local v1, "appIntent":Landroid/content/Intent;
    const-string v8, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v8}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 170
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 171
    iget-object v8, p0, Lcom/com2us/module/push/ShowMsgActivity$3;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    invoke-virtual {v8, v1}, Lcom/com2us/module/push/ShowMsgActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0
.end method

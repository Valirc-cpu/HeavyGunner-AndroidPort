.class Lcom/com2us/module/push/ShowMsgActivity$pushDialog;
.super Landroid/app/Dialog;
.source "ShowMsgActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/push/ShowMsgActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "pushDialog"
.end annotation


# instance fields
.field dialogContext:Landroid/content/Context;

.field dialogIntent:Landroid/content/Intent;

.field final synthetic this$0:Lcom/com2us/module/push/ShowMsgActivity;


# direct methods
.method public constructor <init>(Lcom/com2us/module/push/ShowMsgActivity;Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    .line 216
    iput-object p1, p0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    .line 217
    invoke-direct {p0, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 218
    iput-object p2, p0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogContext:Landroid/content/Context;

    .line 219
    iput-object p3, p0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    .line 220
    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 16
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 224
    invoke-super/range {p0 .. p1}, Landroid/app/Dialog;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 226
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogContext:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogContext:Landroid/content/Context;

    const-string v12, "pushdialog_root"

    const-string v13, "id"

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    const-string v15, "packageName"

    invoke-virtual {v14, v15}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v11, v12, v13, v14}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->findViewById(I)Landroid/view/View;

    move-result-object v11

    move-object/from16 v0, p1

    invoke-static {v9, v10, v11, v0}, Lcom/com2us/module/push/ShowMsgActivity;->access$0(Lcom/com2us/module/push/ShowMsgActivity;Landroid/content/Context;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 228
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogContext:Landroid/content/Context;

    const-string v10, "notification"

    invoke-virtual {v9, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/NotificationManager;

    .line 229
    .local v7, "nm":Landroid/app/NotificationManager;
    const/4 v9, 0x0

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    invoke-virtual {v10}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v10

    const-string v11, "noticeID"

    invoke-virtual {v10, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v7, v9, v10}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    .line 231
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    const-string v10, "bulk_id"

    invoke-virtual {v9, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_0

    const-string v9, ""

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    invoke-virtual {v10}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v10

    const-string v11, "bulk_id"

    invoke-virtual {v10, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_0

    .line 232
    new-instance v9, Ljava/lang/Thread;

    new-instance v10, Lcom/com2us/module/push/ShowMsgActivity$pushDialog$1;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Lcom/com2us/module/push/ShowMsgActivity$pushDialog$1;-><init>(Lcom/com2us/module/push/ShowMsgActivity$pushDialog;)V

    invoke-direct {v9, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 237
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    .line 240
    :cond_0
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogContext:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    invoke-virtual {v10}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v10

    const-string v11, "noticeID"

    invoke-virtual {v10, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/com2us/module/push/PushConfig;->saveReceivedPush(Landroid/content/Context;Ljava/lang/String;)V

    .line 242
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    const-string v10, "active"

    invoke-virtual {v9, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 243
    .local v1, "active":Ljava/lang/String;
    if-eqz v1, :cond_1

    .line 246
    const/4 v9, 0x0

    const/4 v10, 0x3

    invoke-virtual {v1, v9, v10}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v9

    const-string v10, "web"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 248
    const/4 v9, 0x4

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 249
    new-instance v6, Landroid/content/Intent;

    const-string v9, "android.intent.action.VIEW"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    invoke-direct {v6, v9, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 250
    .local v6, "marketIntent":Landroid/content/Intent;
    const/high16 v9, 0x10000000

    invoke-virtual {v6, v9}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 251
    :try_start_0
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    invoke-virtual {v9, v6}, Lcom/com2us/module/push/ShowMsgActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 266
    .end local v6    # "marketIntent":Landroid/content/Intent;
    :cond_1
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dismiss()V

    .line 267
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    invoke-virtual {v9}, Lcom/com2us/module/push/ShowMsgActivity;->finish()V

    .line 274
    .end local v1    # "active":Ljava/lang/String;
    .end local v7    # "nm":Landroid/app/NotificationManager;
    :goto_1
    const/4 v9, 0x1

    return v9

    .line 252
    .restart local v1    # "active":Ljava/lang/String;
    .restart local v6    # "marketIntent":Landroid/content/Intent;
    .restart local v7    # "nm":Landroid/app/NotificationManager;
    :catch_0
    move-exception v5

    .local v5, "e":Ljava/lang/Exception;
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 255
    .end local v5    # "e":Ljava/lang/Exception;
    .end local v6    # "marketIntent":Landroid/content/Intent;
    :cond_2
    const/4 v9, 0x0

    const/4 v10, 0x3

    invoke-virtual {v1, v9, v10}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v9

    const-string v10, "app"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 256
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    const-string v10, "packageName"

    invoke-virtual {v9, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 257
    .local v8, "packageName":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dialogIntent:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    const-string v10, "className"

    invoke-virtual {v9, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 258
    .local v3, "className":Ljava/lang/String;
    new-instance v4, Landroid/content/ComponentName;

    invoke-direct {v4, v8, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    .local v4, "compName":Landroid/content/ComponentName;
    new-instance v2, Landroid/content/Intent;

    const-string v9, "android.intent.action.MAIN"

    invoke-direct {v2, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 260
    .local v2, "appIntent":Landroid/content/Intent;
    const-string v9, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v9}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 261
    invoke-virtual {v2, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 262
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    invoke-virtual {v9, v2}, Lcom/com2us/module/push/ShowMsgActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 271
    .end local v1    # "active":Ljava/lang/String;
    .end local v2    # "appIntent":Landroid/content/Intent;
    .end local v3    # "className":Ljava/lang/String;
    .end local v4    # "compName":Landroid/content/ComponentName;
    .end local v7    # "nm":Landroid/app/NotificationManager;
    .end local v8    # "packageName":Ljava/lang/String;
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->dismiss()V

    .line 272
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;->this$0:Lcom/com2us/module/push/ShowMsgActivity;

    invoke-virtual {v9}, Lcom/com2us/module/push/ShowMsgActivity;->finish()V

    goto :goto_1
.end method

.class public Lcom/com2us/module/push/ShowMsgActivity;
.super Landroid/app/Activity;
.source "ShowMsgActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/module/push/ShowMsgActivity$pushDialog;
    }
.end annotation


# static fields
.field private static final REQUEST_TURN_ON_SCREEN:I = 0x1


# instance fields
.field private pushDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 28
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/module/push/ShowMsgActivity;->pushDialog:Landroid/app/Dialog;

    .line 24
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/module/push/ShowMsgActivity;Landroid/content/Context;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .prologue
    .line 279
    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/module/push/ShowMsgActivity;->isOutOfBounds(Landroid/content/Context;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1(Lcom/com2us/module/push/ShowMsgActivity;)Landroid/app/Dialog;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/com2us/module/push/ShowMsgActivity;->pushDialog:Landroid/app/Dialog;

    return-object v0
.end method

.method private createDialog(Landroid/content/Context;Landroid/content/Intent;)Landroid/app/Dialog;
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v8, 0x1

    .line 108
    const-string v5, "push_dialog"

    const-string v6, "layout"

    const-string v7, "packageName"

    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v5, v6, v7}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_0

    .line 109
    new-instance v1, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;

    invoke-direct {v1, p0, p1, p2}, Lcom/com2us/module/push/ShowMsgActivity$pushDialog;-><init>(Lcom/com2us/module/push/ShowMsgActivity;Landroid/content/Context;Landroid/content/Intent;)V

    .line 110
    .local v1, "dialog":Landroid/app/Dialog;
    invoke-virtual {v1, v8}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 111
    const-string v5, "push_dialog"

    const-string v6, "layout"

    const-string v7, "packageName"

    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v5, v6, v7}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->setContentView(I)V

    .line 113
    const-string v5, "pushdialog_title"

    const-string v6, "id"

    const-string v7, "packageName"

    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v5, v6, v7}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 114
    .local v4, "title":Landroid/widget/TextView;
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "title"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    const-string v5, "pushdialog_icon"

    const-string v6, "id"

    const-string v7, "packageName"

    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v5, v6, v7}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 118
    .local v2, "icon":Landroid/widget/ImageView;
    const-string v5, "iconResID"

    invoke-virtual {p0}, Lcom/com2us/module/push/ShowMsgActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {p2, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 120
    const-string v5, "pushdialog_msg"

    const-string v6, "id"

    const-string v7, "packageName"

    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v5, v6, v7}, Lcom/com2us/module/push/PushConfig;->ResourceID(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 121
    .local v3, "msg":Landroid/widget/TextView;
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "msg"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    .end local v2    # "icon":Landroid/widget/ImageView;
    .end local v3    # "msg":Landroid/widget/TextView;
    .end local v4    # "title":Landroid/widget/TextView;
    :goto_0
    invoke-virtual {v1, v8}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 198
    new-instance v5, Lcom/com2us/module/push/ShowMsgActivity$6;

    invoke-direct {v5, p0}, Lcom/com2us/module/push/ShowMsgActivity$6;-><init>(Lcom/com2us/module/push/ShowMsgActivity;)V

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 207
    return-object v1

    .line 124
    .end local v1    # "dialog":Landroid/app/Dialog;
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 126
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    const-string v5, "iconResID"

    invoke-virtual {p0}, Lcom/com2us/module/push/ShowMsgActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {p2, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 127
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "title"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 128
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "msg"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 129
    invoke-virtual {v0, v8}, Landroid/app/AlertDialog$Builder;->setInverseBackgroundForced(Z)Landroid/app/AlertDialog$Builder;

    .line 130
    invoke-virtual {v0, v8}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 131
    const-string v5, "Show"

    new-instance v6, Lcom/com2us/module/push/ShowMsgActivity$3;

    invoke-direct {v6, p0, p1, p2}, Lcom/com2us/module/push/ShowMsgActivity$3;-><init>(Lcom/com2us/module/push/ShowMsgActivity;Landroid/content/Context;Landroid/content/Intent;)V

    invoke-virtual {v0, v5, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 179
    const-string v5, "Close"

    new-instance v6, Lcom/com2us/module/push/ShowMsgActivity$4;

    invoke-direct {v6, p0}, Lcom/com2us/module/push/ShowMsgActivity$4;-><init>(Lcom/com2us/module/push/ShowMsgActivity;)V

    invoke-virtual {v0, v5, v6}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 186
    new-instance v5, Lcom/com2us/module/push/ShowMsgActivity$5;

    invoke-direct {v5, p0}, Lcom/com2us/module/push/ShowMsgActivity$5;-><init>(Lcom/com2us/module/push/ShowMsgActivity;)V

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 195
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .restart local v1    # "dialog":Landroid/app/Dialog;
    goto :goto_0
.end method

.method private isOutOfBounds(Landroid/content/Context;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 280
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v1, v3

    .line 281
    .local v1, "x":I
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v2, v3

    .line 282
    .local v2, "y":I
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledWindowTouchSlop()I

    move-result v0

    .line 283
    .local v0, "slop":I
    neg-int v3, v0

    if-lt v1, v3, :cond_0

    neg-int v3, v0

    if-lt v2, v3, :cond_0

    .line 284
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v3

    add-int/2addr v3, v0

    if-gt v1, v3, :cond_0

    .line 285
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v3, v0

    if-gt v2, v3, :cond_0

    const/4 v3, 0x0

    :goto_0
    return v3

    :cond_0
    const/4 v3, 0x1

    .line 283
    goto :goto_0
.end method

.method private setDialog(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 79
    iget-object v1, p0, Lcom/com2us/module/push/ShowMsgActivity;->pushDialog:Landroid/app/Dialog;

    if-eqz v1, :cond_0

    .line 81
    :try_start_0
    iget-object v1, p0, Lcom/com2us/module/push/ShowMsgActivity;->pushDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 82
    new-instance v1, Lcom/com2us/module/push/ShowMsgActivity$1;

    invoke-direct {v1, p0}, Lcom/com2us/module/push/ShowMsgActivity$1;-><init>(Lcom/com2us/module/push/ShowMsgActivity;)V

    invoke-virtual {p0, v1}, Lcom/com2us/module/push/ShowMsgActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    :cond_0
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/com2us/module/push/ShowMsgActivity;->createDialog(Landroid/content/Context;Landroid/content/Intent;)Landroid/app/Dialog;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/module/push/ShowMsgActivity;->pushDialog:Landroid/app/Dialog;

    .line 96
    new-instance v1, Lcom/com2us/module/push/ShowMsgActivity$2;

    invoke-direct {v1, p0}, Lcom/com2us/module/push/ShowMsgActivity$2;-><init>(Lcom/com2us/module/push/ShowMsgActivity;)V

    invoke-virtual {p0, v1}, Lcom/com2us/module/push/ShowMsgActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 102
    return-void

    .line 89
    :catch_0
    move-exception v0

    .line 90
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 62
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 64
    const-string v0, "onActivityResult-------"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 66
    packed-switch p1, :pswitch_data_0

    .line 74
    :goto_0
    return-void

    .line 68
    :pswitch_0
    const-string v0, "REQUEST_TURN_ON_SCREEN finish"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    goto :goto_0

    .line 66
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/high16 v2, 0x20000

    .line 32
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 34
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/com2us/module/push/ShowMsgActivity;->requestWindowFeature(I)Z

    .line 36
    invoke-virtual {p0}, Lcom/com2us/module/push/ShowMsgActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x680000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 43
    invoke-virtual {p0}, Lcom/com2us/module/push/ShowMsgActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 45
    invoke-virtual {p0}, Lcom/com2us/module/push/ShowMsgActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "bScreenLock"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/com2us/module/push/PushWakeLock;->acquireCpuWakeLock(Landroid/content/Context;)Z

    .line 46
    :cond_0
    invoke-virtual {p0}, Lcom/com2us/module/push/ShowMsgActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, p0, v0}, Lcom/com2us/module/push/ShowMsgActivity;->setDialog(Landroid/content/Context;Landroid/content/Intent;)V

    .line 48
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 54
    const-string v0, "onNewIntent-------"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 55
    invoke-virtual {p0, p1}, Lcom/com2us/module/push/ShowMsgActivity;->setIntent(Landroid/content/Intent;)V

    .line 56
    invoke-direct {p0, p0, p1}, Lcom/com2us/module/push/ShowMsgActivity;->setDialog(Landroid/content/Context;Landroid/content/Intent;)V

    .line 57
    return-void
.end method

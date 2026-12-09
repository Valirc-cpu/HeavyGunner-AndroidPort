.class Lcom/com2us/wrapper/WrapperProtection$2;
.super Ljava/lang/Object;
.source "WrapperProtection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperProtection;->showDialogAndExit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperProtection;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperProtection;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperProtection$2;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperProtection$2;)Lcom/com2us/wrapper/WrapperProtection;
    .locals 1

    .prologue
    .line 192
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperProtection$2;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    .line 197
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperProtection$2;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperProtection;->access$3(Lcom/com2us/wrapper/WrapperProtection;)Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "alert_dialog_icon"

    const-string v6, "drawable"

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperProtection$2;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    invoke-static {v7}, Lcom/com2us/wrapper/WrapperProtection;->access$3(Lcom/com2us/wrapper/WrapperProtection;)Landroid/app/Activity;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 198
    .local v1, "iconIdentifier":I
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperProtection$2;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperProtection;->access$3(Lcom/com2us/wrapper/WrapperProtection;)Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "util_context"

    const-string v6, "string"

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperProtection$2;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    invoke-static {v7}, Lcom/com2us/wrapper/WrapperProtection;->access$3(Lcom/com2us/wrapper/WrapperProtection;)Landroid/app/Activity;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 200
    .local v2, "messageIdentifier":I
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/com2us/wrapper/WrapperProtection$2;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperProtection;->access$3(Lcom/com2us/wrapper/WrapperProtection;)Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 201
    .local v3, "resultDialogBuilder":Landroid/app/AlertDialog$Builder;
    const-string v4, "Memory Hack Application Detected"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 202
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 203
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 204
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 206
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperProtection$2;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/com2us/wrapper/WrapperProtection;->access$4(Lcom/com2us/wrapper/WrapperProtection;Landroid/app/AlertDialog;)V

    .line 207
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperProtection$2;->this$0:Lcom/com2us/wrapper/WrapperProtection;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperProtection;->access$5(Lcom/com2us/wrapper/WrapperProtection;)Landroid/app/AlertDialog;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 209
    new-instance v0, Ljava/lang/Thread;

    new-instance v4, Lcom/com2us/wrapper/WrapperProtection$2$1;

    invoke-direct {v4, p0}, Lcom/com2us/wrapper/WrapperProtection$2$1;-><init>(Lcom/com2us/wrapper/WrapperProtection$2;)V

    invoke-direct {v0, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 227
    .local v0, "exitThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 228
    return-void
.end method

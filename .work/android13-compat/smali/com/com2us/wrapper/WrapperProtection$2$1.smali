.class Lcom/com2us/wrapper/WrapperProtection$2$1;
.super Ljava/lang/Object;
.source "WrapperProtection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperProtection$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/WrapperProtection$2;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperProtection$2;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperProtection$2$1;->this$1:Lcom/com2us/wrapper/WrapperProtection$2;

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 216
    const-wide/16 v1, 0x1388

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 223
    :goto_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperProtection$2$1;->this$1:Lcom/com2us/wrapper/WrapperProtection$2;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperProtection$2;->access$0(Lcom/com2us/wrapper/WrapperProtection$2;)Lcom/com2us/wrapper/WrapperProtection;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperProtection;->access$5(Lcom/com2us/wrapper/WrapperProtection;)Landroid/app/AlertDialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 224
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 225
    return-void

    .line 218
    :catch_0
    move-exception v0

    .line 220
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.class Lcom/com2us/wrapper/module/Notice$1$1;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice$1;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/module/Notice$1;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$1$1;->this$1:Lcom/com2us/wrapper/module/Notice$1;

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 278
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$1$1;->this$1:Lcom/com2us/wrapper/module/Notice$1;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$1;->access$0(Lcom/com2us/wrapper/module/Notice$1;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$3(Lcom/com2us/wrapper/module/Notice;)V

    .line 279
    return-void
.end method

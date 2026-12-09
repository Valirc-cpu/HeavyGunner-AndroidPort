.class Lcom/com2us/wrapper/WrapperRenderer$3$1;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperRenderer$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/WrapperRenderer$3;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperRenderer$3;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$3$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$3;

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 193
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$3$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$3;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperRenderer$3;->access$0(Lcom/com2us/wrapper/WrapperRenderer$3;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperRenderer;->CheckQueueEvent()V

    .line 194
    return-void
.end method

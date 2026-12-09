.class Lcom/com2us/wrapper/WrapperJinterface$11;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperJinterface;->callNativeUserInput(III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperJinterface;

.field private final synthetic val$cb:I

.field private final synthetic val$handle:I

.field private final synthetic val$message:I


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperJinterface;III)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperJinterface$11;->this$0:Lcom/com2us/wrapper/WrapperJinterface;

    iput p2, p0, Lcom/com2us/wrapper/WrapperJinterface$11;->val$cb:I

    iput p3, p0, Lcom/com2us/wrapper/WrapperJinterface$11;->val$handle:I

    iput p4, p0, Lcom/com2us/wrapper/WrapperJinterface$11;->val$message:I

    .line 858
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 860
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->UpdateCurTime()V

    .line 861
    iget v0, p0, Lcom/com2us/wrapper/WrapperJinterface$11;->val$cb:I

    iget v1, p0, Lcom/com2us/wrapper/WrapperJinterface$11;->val$handle:I

    iget v2, p0, Lcom/com2us/wrapper/WrapperJinterface$11;->val$message:I

    invoke-static {v0, v1, v2}, Lcom/com2us/wrapper/WrapperJinterface;->access$6(III)V

    .line 862
    return-void
.end method

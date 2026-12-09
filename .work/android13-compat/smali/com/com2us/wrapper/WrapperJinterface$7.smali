.class Lcom/com2us/wrapper/WrapperJinterface$7;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperJinterface;->callNativeDownloadProcess()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperJinterface;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperJinterface;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperJinterface$7;->this$0:Lcom/com2us/wrapper/WrapperJinterface;

    .line 504
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .prologue
    .line 506
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->UpdateCurTime()V

    .line 507
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$4()V

    .line 508
    return-void
.end method

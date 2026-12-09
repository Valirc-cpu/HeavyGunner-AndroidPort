.class Lcom/com2us/wrapper/WrapperJinterface$10;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperJinterface;->callNativeDefaultUserInput()V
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
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperJinterface$10;->this$0:Lcom/com2us/wrapper/WrapperJinterface;

    .line 834
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 836
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->UpdateCurTime()V

    .line 839
    :try_start_0
    sget v1, Lcom/com2us/wrapper/WrapperJinterface;->cbUserInput:I

    .line 840
    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->userInputString:Ljava/lang/String;

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v3

    iget-object v3, v3, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 841
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->userInputString:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    .line 838
    invoke-static {v1, v2, v3}, Lcom/com2us/wrapper/WrapperJinterface;->access$5(I[BI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 845
    :goto_0
    const/4 v1, 0x0

    sput-object v1, Lcom/com2us/wrapper/WrapperJinterface;->userInputString:Ljava/lang/String;

    .line 846
    return-void

    .line 842
    :catch_0
    move-exception v0

    .line 843
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

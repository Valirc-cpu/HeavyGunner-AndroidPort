.class Lcom/com2us/arm/CArmKT$1;
.super Ljava/lang/Object;
.source "CArmKT.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/arm/CArmKT;->excute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/arm/CArmKT;


# direct methods
.method constructor <init>(Lcom/com2us/arm/CArmKT;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/arm/CArmKT$1;->this$0:Lcom/com2us/arm/CArmKT;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 35
    const-wide/16 v3, 0x12c

    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    :goto_0
    invoke-static {}, Lcom/kt/olleh/potection/ProtectionService;->getProtection()Lcom/kt/olleh/potection/ProtectionService;

    move-result-object v1

    .line 44
    .local v1, "protectionService":Lcom/kt/olleh/potection/ProtectionService;
    iget-object v3, p0, Lcom/com2us/arm/CArmKT$1;->this$0:Lcom/com2us/arm/CArmKT;

    iget-object v3, v3, Lcom/com2us/arm/CArmKT;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1, v3}, Lcom/kt/olleh/potection/ProtectionService;->verifyApp(Landroid/content/Context;)I

    move-result v2

    .line 47
    .local v2, "resultCode":I
    const/4 v3, -0x4

    if-ne v2, v3, :cond_0

    .line 51
    const-wide/16 v3, 0x7d0

    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 58
    :goto_1
    iget-object v3, p0, Lcom/com2us/arm/CArmKT$1;->this$0:Lcom/com2us/arm/CArmKT;

    iget-object v3, v3, Lcom/com2us/arm/CArmKT;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1, v3}, Lcom/kt/olleh/potection/ProtectionService;->verifyApp(Landroid/content/Context;)I

    move-result v2

    .line 61
    :cond_0
    if-nez v2, :cond_1

    .line 64
    iget-object v3, p0, Lcom/com2us/arm/CArmKT$1;->this$0:Lcom/com2us/arm/CArmKT;

    const/4 v4, 0x1

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Lcom/com2us/arm/CArmKT;->onResult(ZI)V

    .line 71
    :goto_2
    return-void

    .line 37
    .end local v1    # "protectionService":Lcom/kt/olleh/potection/ProtectionService;
    .end local v2    # "resultCode":I
    :catch_0
    move-exception v0

    .line 39
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 53
    .end local v0    # "e":Ljava/lang/Exception;
    .restart local v1    # "protectionService":Lcom/kt/olleh/potection/ProtectionService;
    .restart local v2    # "resultCode":I
    :catch_1
    move-exception v0

    .line 55
    .restart local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 69
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1
    iget-object v3, p0, Lcom/com2us/arm/CArmKT$1;->this$0:Lcom/com2us/arm/CArmKT;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Lcom/com2us/arm/CArmKT;->onResult(ZI)V

    goto :goto_2
.end method

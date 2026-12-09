.class Lcom/com2us/module/push/GCMIntentService$2;
.super Ljava/lang/Object;
.source "GCMIntentService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/push/GCMIntentService;->onUnregistered(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/push/GCMIntentService;

.field private final synthetic val$registrationId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/module/push/GCMIntentService;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/push/GCMIntentService$2;->this$0:Lcom/com2us/module/push/GCMIntentService;

    iput-object p2, p0, Lcom/com2us/module/push/GCMIntentService$2;->val$registrationId:Ljava/lang/String;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 54
    const/4 v1, 0x2

    :try_start_0
    iget-object v2, p0, Lcom/com2us/module/push/GCMIntentService$2;->val$registrationId:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/com2us/module/push/Push;->sendToServer(ILjava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    :goto_0
    return-void

    .line 55
    :catch_0
    move-exception v0

    .line 56
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

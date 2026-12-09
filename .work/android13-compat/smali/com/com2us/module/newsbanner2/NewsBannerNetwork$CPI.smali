.class Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;
.super Ljava/lang/Object;
.source "NewsBannerNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/newsbanner2/NewsBannerNetwork;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CPI"
.end annotation


# instance fields
.field public msg:Ljava/lang/String;

.field public msg_cancel:Ljava/lang/String;

.field public msg_ok:Ljava/lang/String;

.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;)V
    .locals 0

    .prologue
    .line 68
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

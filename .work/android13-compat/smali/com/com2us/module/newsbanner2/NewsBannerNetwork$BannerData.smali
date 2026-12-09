.class Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
.super Ljava/lang/Object;
.source "NewsBannerNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/newsbanner2/NewsBannerNetwork;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BannerData"
.end annotation


# instance fields
.field public horizonalImgHash:Ljava/lang/String;

.field public horizonalImgUrl:Ljava/lang/String;

.field public linkType:Ljava/lang/String;

.field public linkUrl:Ljava/lang/String;

.field public pid:I

.field public reward:I

.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

.field public verticalImgHash:Ljava/lang/String;

.field public verticalImgUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;)V
    .locals 0

    .prologue
    .line 37
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

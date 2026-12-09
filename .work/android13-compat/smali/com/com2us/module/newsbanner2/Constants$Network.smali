.class public Lcom/com2us/module/newsbanner2/Constants$Network;
.super Ljava/lang/Object;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/newsbanner2/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Network"
.end annotation


# static fields
.field static HUB_LOGIN:Z = false

.field static final LIVE_SERVER:Ljava/lang/String; = "https://s.com2us.net/common/banner/"

.field static TARGET_SERVER:Ljava/lang/String; = null

.field static TEST_APP_ID:Ljava/lang/String; = null

.field static final TEST_SERVER:Ljava/lang/String; = "http://sdev.com2us.net/common/banner/"

.field static final TIMEOUT:I = 0x2710


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 30
    const-string v0, "com.com2us.a21.mi.test"

    sput-object v0, Lcom/com2us/module/newsbanner2/Constants$Network;->TEST_APP_ID:Ljava/lang/String;

    .line 31
    const-string v0, "https://s.com2us.net/common/banner/"

    sput-object v0, Lcom/com2us/module/newsbanner2/Constants$Network;->TARGET_SERVER:Ljava/lang/String;

    .line 32
    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/module/newsbanner2/Constants$Network;->HUB_LOGIN:Z

    .line 25
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

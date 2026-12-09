.class public Lcom/com2us/hub/rosemary/RosemarySharedData;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/com2us/hub/rosemary/RosemarySharedData; = null

.field static final a:Ljava/lang/String; = "http://119.205.200.206/hub"

.field private static a:Z = false

.field static final b:Ljava/lang/String; = "http://119.205.200.206/hubext_dm"

.field static final c:Ljava/lang/String; = "http://119.205.200.206/hub"

.field public static final debugServerBaseURL:Ljava/lang/String; = "http://seira.phonegame.kr:7760"


# instance fields
.field public apiCountryCode:Ljava/lang/String;

.field public apiDefaultVersion:Ljava/lang/String;

.field public apiParticularVersion:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public appid:Ljava/lang/String;

.field d:Ljava/lang/String;

.field public device:Ljava/lang/String;

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field public gameIndex:Ljava/lang/String;

.field public platform:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/com2us/hub/rosemary/RosemarySharedData;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemarySharedData;-><init>()V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->gameIndex:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->appid:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->platform:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->device:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->apiDefaultVersion:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->apiParticularVersion:Ljava/util/HashMap;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->apiCountryCode:Ljava/lang/String;

    const-string v0, "http://com2ushub.com2us.net/hub"

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->d:Ljava/lang/String;

    const-string v0, "http://com2ushub.com2us.net/hubext_dm"

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->e:Ljava/lang/String;

    const-string v0, "http://hubmsg.com2us.com/hub"

    iput-object v0, p0, Lcom/com2us/hub/rosemary/RosemarySharedData;->f:Ljava/lang/String;

    return-void
.end method

.method public static getRosemarySharedData()Lcom/com2us/hub/rosemary/RosemarySharedData;
    .locals 1

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    return-object v0
.end method

.method public static init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;)Lcom/com2us/hub/rosemary/RosemarySharedData;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/com2us/hub/rosemary/RosemarySharedData;"
        }
    .end annotation

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    iput-object p1, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->appid:Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    iput-object p0, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->gameIndex:Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    iput-object p2, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->platform:Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    iput-object p3, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->device:Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    iput-object p4, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->apiDefaultVersion:Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    iput-object p5, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->apiParticularVersion:Ljava/util/HashMap;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    iput-object p6, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->apiCountryCode:Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    return-object v0
.end method

.method public static isUseTestServer()Z
    .locals 1

    sget-boolean v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Z

    return v0
.end method

.method public static isValidate()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static unInit()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static useTest2Server()V
    .locals 2

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    const-string v1, "http://119.205.200.206/hub"

    iput-object v1, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->d:Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    const-string v1, "http://119.205.200.206/hub"

    iput-object v1, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->e:Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Z

    return-void
.end method

.method public static useTestServer()V
    .locals 2

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    const-string v1, "http://119.205.200.206/hub"

    iput-object v1, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->d:Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    const-string v1, "http://119.205.200.206/hubext_dm"

    iput-object v1, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->e:Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Lcom/com2us/hub/rosemary/RosemarySharedData;

    const-string v1, "http://119.205.200.206/hub"

    iput-object v1, v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->f:Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/hub/rosemary/RosemarySharedData;->a:Z

    return-void
.end method

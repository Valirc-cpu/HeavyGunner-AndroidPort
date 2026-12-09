.class public interface abstract Lcom/com2us/module/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "ModuleManager"

.field public static final VERSION_BUILD:I = 0x0

.field public static final VERSION_MAJOR:I = 0x1

.field public static final VERSION_MINOR:I = 0x3

.field public static final Version:Ljava/lang/String;

.field public static final supportedActiveUserVersion:Lcom/com2us/module/util/Version;

.field public static final supportedNewsBanner2Version:Lcom/com2us/module/util/Version;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 13
    new-instance v0, Lcom/com2us/module/util/Version;

    const/4 v1, 0x3

    invoke-direct {v0, v3, v1, v2}, Lcom/com2us/module/util/Version;-><init>(III)V

    invoke-virtual {v0}, Lcom/com2us/module/util/Version;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/com2us/module/Constants;->Version:Ljava/lang/String;

    .line 17
    new-instance v0, Lcom/com2us/module/util/Version;

    invoke-direct {v0, v3, v2, v2}, Lcom/com2us/module/util/Version;-><init>(III)V

    sput-object v0, Lcom/com2us/module/Constants;->supportedActiveUserVersion:Lcom/com2us/module/util/Version;

    .line 18
    new-instance v0, Lcom/com2us/module/util/Version;

    invoke-direct {v0, v3, v2, v2}, Lcom/com2us/module/util/Version;-><init>(III)V

    sput-object v0, Lcom/com2us/module/Constants;->supportedNewsBanner2Version:Lcom/com2us/module/util/Version;

    .line 5
    return-void
.end method

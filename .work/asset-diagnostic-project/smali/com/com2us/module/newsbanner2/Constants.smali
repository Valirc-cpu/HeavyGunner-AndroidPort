.class public interface abstract Lcom/com2us/module/newsbanner2/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/module/newsbanner2/Constants$Network;
    }
.end annotation


# static fields
.field public static final CACHED_IMAGE_DIR_PATH:Ljava/lang/String; = "newsbanner/image"

.field public static final CACHED_PID_IMAGE_MAX:I = 0x5

.field public static final HD_SCREEN_SIZE:I = 0x280

.field public static final PERMISSION:[Ljava/lang/String;

.field public static final RESOURCE_PATH:Ljava/lang/String; = "common/NoticeImage/"

.field public static final TAG:Ljava/lang/String; = "NewsBanner2"

.field public static final VERSION_BUILD:I = 0x0

.field public static final VERSION_MAJOR:I = 0x2

.field public static final VERSION_MINOR:I = 0x1

.field public static final Version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 16
    new-instance v0, Lcom/com2us/module/util/Version;

    invoke-direct {v0, v4, v3, v2}, Lcom/com2us/module/util/Version;-><init>(III)V

    .line 17
    invoke-virtual {v0}, Lcom/com2us/module/util/Version;->toString()Ljava/lang/String;

    move-result-object v0

    .line 16
    sput-object v0, Lcom/com2us/module/newsbanner2/Constants;->Version:Ljava/lang/String;

    .line 19
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.permission.INTERNET"

    aput-object v1, v0, v2

    .line 20
    const-string v1, "android.permission.ACCESS_NETWORK_STATE"

    aput-object v1, v0, v3

    .line 21
    const-string v1, "android.permission.ACCESS_WIFI_STATE"

    aput-object v1, v0, v4

    const/4 v1, 0x3

    .line 22
    const-string v2, "android.permission.CHANGE_WIFI_STATE"

    aput-object v2, v0, v1

    .line 19
    sput-object v0, Lcom/com2us/module/newsbanner2/Constants;->PERMISSION:[Ljava/lang/String;

    .line 7
    return-void
.end method

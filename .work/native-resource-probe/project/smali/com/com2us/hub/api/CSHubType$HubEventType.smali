.class public final enum Lcom/com2us/hub/api/CSHubType$HubEventType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/CSHubType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HubEventType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/api/CSHubType$HubEventType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum HubEventType_LoginAvatarDownload:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_LoginCreate:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_LoginDestroy:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_LoginLoginClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_LoginLoginOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_LoginRegisterBegin:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_LoginRegisterCancel:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_LoginRegisterComplete:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_LoginRegisterDone:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainBeforePostToFacebookWall:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainBeforePostTwitToAll:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainBeforePostTwitToFriend:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainCreate:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainDestroy:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainFriendAdded:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainFriendRemoved:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainFriendRequested:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_MainOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_PromotionViewClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field public static final enum HubEventType_PromotionViewOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field private static final synthetic a:[Lcom/com2us/hub/api/CSHubType$HubEventType;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_LoginCreate"

    invoke-direct {v0, v1, v3}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginCreate:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_LoginDestroy"

    invoke-direct {v0, v1, v4}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginDestroy:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_LoginLoginOpen"

    invoke-direct {v0, v1, v5}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginLoginOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_LoginLoginClose"

    invoke-direct {v0, v1, v6}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginLoginClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_LoginRegisterBegin"

    invoke-direct {v0, v1, v7}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterBegin:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_LoginRegisterComplete"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterComplete:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_LoginRegisterDone"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterDone:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_LoginRegisterCancel"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterCancel:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_LoginAvatarDownload"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginAvatarDownload:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainCreate"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainCreate:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainDestroy"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainDestroy:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainOpen"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainClose"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainBeforePostToFacebookWall"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainBeforePostToFacebookWall:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainBeforePostTwitToAll"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainBeforePostTwitToAll:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainBeforePostTwitToFriend"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainBeforePostTwitToFriend:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainFriendAdded"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainFriendAdded:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainFriendRemoved"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainFriendRemoved:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_MainFriendRequested"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainFriendRequested:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_PromotionViewOpen"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_PromotionViewOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    const-string v1, "HubEventType_PromotionViewClose"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_PromotionViewClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

    const/16 v0, 0x15

    new-array v0, v0, [Lcom/com2us/hub/api/CSHubType$HubEventType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginCreate:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginDestroy:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginLoginOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginLoginClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterBegin:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterComplete:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterDone:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterCancel:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginAvatarDownload:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainCreate:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainDestroy:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainBeforePostToFacebookWall:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainBeforePostTwitToAll:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainBeforePostTwitToFriend:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainFriendAdded:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainFriendRemoved:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainFriendRequested:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_PromotionViewOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_PromotionViewClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

    aput-object v2, v0, v1

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->a:[Lcom/com2us/hub/api/CSHubType$HubEventType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubEventType;
    .locals 1

    const-class v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/CSHubType$HubEventType;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/api/CSHubType$HubEventType;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->a:[Lcom/com2us/hub/api/CSHubType$HubEventType;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

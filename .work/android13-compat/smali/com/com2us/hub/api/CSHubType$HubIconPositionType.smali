.class public final enum Lcom/com2us/hub/api/CSHubType$HubIconPositionType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/CSHubType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HubIconPositionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/api/CSHubType$HubIconPositionType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum HubIconPositionType_BottomLeft:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

.field public static final enum HubIconPositionType_BottomRight:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

.field public static final enum HubIconPositionType_Default:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

.field public static final enum HubIconPositionType_TopLeft:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

.field public static final enum HubIconPositionType_TopRight:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

.field private static final synthetic a:[Lcom/com2us/hub/api/CSHubType$HubIconPositionType;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    const-string v1, "HubIconPositionType_TopLeft"

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_TopLeft:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    const-string v1, "HubIconPositionType_TopRight"

    invoke-direct {v0, v1, v3}, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_TopRight:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    const-string v1, "HubIconPositionType_BottomLeft"

    invoke-direct {v0, v1, v4}, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_BottomLeft:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    const-string v1, "HubIconPositionType_BottomRight"

    invoke-direct {v0, v1, v5}, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_BottomRight:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    const-string v1, "HubIconPositionType_Default"

    invoke-direct {v0, v1, v6}, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_Default:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_TopLeft:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_TopRight:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_BottomLeft:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_BottomRight:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->HubIconPositionType_Default:Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    aput-object v1, v0, v6

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->a:[Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubIconPositionType;
    .locals 1

    const-class v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/api/CSHubType$HubIconPositionType;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubIconPositionType;->a:[Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/api/CSHubType$HubIconPositionType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

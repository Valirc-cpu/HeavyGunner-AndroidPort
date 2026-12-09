.class public final enum Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/CSHubType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HubUserRelationshipType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum HubUserRelationshipType_Friend:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

.field public static final enum HubUserRelationshipType_Me:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

.field public static final enum HubUserRelationshipType_NoRelationship:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

.field public static final enum HubUserRelationshipType_Request:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

.field public static final enum HubUserRelationshipType_Requested:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

.field public static final enum HubUserRelationshipType_Unknown:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

.field private static final synthetic a:[Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    const-string v1, "HubUserRelationshipType_Unknown"

    invoke-direct {v0, v1, v3}, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Unknown:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    const-string v1, "HubUserRelationshipType_NoRelationship"

    invoke-direct {v0, v1, v4}, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_NoRelationship:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    const-string v1, "HubUserRelationshipType_Me"

    invoke-direct {v0, v1, v5}, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Me:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    const-string v1, "HubUserRelationshipType_Request"

    invoke-direct {v0, v1, v6}, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Request:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    const-string v1, "HubUserRelationshipType_Requested"

    invoke-direct {v0, v1, v7}, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Requested:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    const-string v1, "HubUserRelationshipType_Friend"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Friend:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Unknown:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_NoRelationship:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Me:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Request:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Requested:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->HubUserRelationshipType_Friend:Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    aput-object v2, v0, v1

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->a:[Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;
    .locals 1

    const-class v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;->a:[Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

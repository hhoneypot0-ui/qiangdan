.class Lcom/dsh/qiang/GrabService$5;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "GrabService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dsh/qiang/GrabService;->pullToRefresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dsh/qiang/GrabService;


# direct methods
.method constructor <init>(Lcom/dsh/qiang/GrabService;)V
    .locals 0

    .line 961
    iput-object p1, p0, Lcom/dsh/qiang/GrabService$5;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 969
    iget-object p1, p0, Lcom/dsh/qiang/GrabService$5;->this$0:Lcom/dsh/qiang/GrabService;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/dsh/qiang/GrabService;->access$1702(Lcom/dsh/qiang/GrabService;Z)Z

    .line 970
    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 964
    iget-object p1, p0, Lcom/dsh/qiang/GrabService$5;->this$0:Lcom/dsh/qiang/GrabService;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/dsh/qiang/GrabService;->access$1702(Lcom/dsh/qiang/GrabService;Z)Z

    .line 965
    return-void
.end method

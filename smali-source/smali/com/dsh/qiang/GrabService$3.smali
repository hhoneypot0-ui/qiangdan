.class Lcom/dsh/qiang/GrabService$3;
.super Ljava/lang/Object;
.source "GrabService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dsh/qiang/GrabService;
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

    .line 354
    iput-object p1, p0, Lcom/dsh/qiang/GrabService$3;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 357
    iget-object v0, p0, Lcom/dsh/qiang/GrabService$3;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->access$1300(Lcom/dsh/qiang/GrabService;)J

    move-result-wide v0

    .line 359
    :try_start_0
    iget-object v2, p0, Lcom/dsh/qiang/GrabService$3;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v2}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "on"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dsh/qiang/GrabService$3;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v2}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "refresh"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 360
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/dsh/qiang/GrabService$3;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v4}, Lcom/dsh/qiang/GrabService;->access$1400(Lcom/dsh/qiang/GrabService;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    cmp-long v2, v2, v0

    if-ltz v2, :cond_0

    iget-object v2, p0, Lcom/dsh/qiang/GrabService$3;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v2}, Lcom/dsh/qiang/GrabService;->access$1500(Lcom/dsh/qiang/GrabService;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 363
    :cond_0
    goto :goto_0

    .line 362
    :catchall_0
    move-exception v2

    .line 364
    :goto_0
    iget-object v2, p0, Lcom/dsh/qiang/GrabService$3;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v2}, Lcom/dsh/qiang/GrabService;->access$1000(Lcom/dsh/qiang/GrabService;)Landroid/os/Handler;

    move-result-object v2

    const-wide/16 v3, 0x12c

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 365
    return-void
.end method

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756847;
	b=kkTTtwf9St4vTPQ9D4Q7HIShoMnO+Sj3f1vNRgKGQiKFJhGNHq8xw8+DbnFowJVnfkO/
	 IGcw4ZEVxQoTKqINgVFtvMqU0LyKqBbBOEw8ECE9Hk7RXkIoOZPfW+u4hM4yhCYGRs6VO
	 ew7kd07BYZgqzgaHDTp8JnObnnZCJ+WGKwa2hrJM7NSoznkpGLVPRNiIyT6F8q3TMaxJ7
	 q9B1yr8LsCwNFFUs1g51r9bztPOR+DrDvd5LuK+9RKrcRjY4hCEO2Hp/b41iwXdcS9Nub
	 68ATKlOMc6+R8lRmInc0HKtEw0FcTzr+RC1N+BLsgdcByF9TuJqd5d9mIBBgTkJad2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
	b=n15C2X8hFXDkELVplUsQX2LWbSA3mQ5RbyXRW/FsqvzeIYyGMn8ndmuu0sEPLm72ckTT
	 GcOFnx+YFDyr7BetcVuoKLcHG9HwVNEx++X2zsQkKW3e7+d4V7kComBQXEFLJebn8tb6Z
	 yrQEGJ60KkFjuW/pvOMZFdoXgHLXC1FOWPy/O8MvRzxn2s3CsvT2RKl32F13JLx7FZkc+
	 5FmSEprQKLXNwp7pcDLLO4Wuag/Lv9VhBKPQu5vYsJyvLwNpA+XAq0JdocOpuBI0/3w2z
	 SKDSkqnupOUE2AroGz4Ha/1yRXwgmDfVDSsLTYGJiya6mXCaULmyNfeaOepvLeGqhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9T8VV3C;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EB6606B4CC
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4EB6606B4CC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9T8VV3C
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so163950a12.1
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756845; x=1797361645; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=T9T8VV3Czl6IMRZX2Uno8ocOrvNQWVYox073VNgK7W1rlapSZyiV4eR/dEW7FF7r7v
         uYtQvQgtoSFWoOF8UAkQM3EbtYNiYobw/jxe7yiOP8ocasqgrkb7rhbYb9TtdMC39dd2
         41Cpo9JYIwQ5EpMIv/IlS5IjxIQP+QNsCCPR2a4IVdpIZlEqmqfa15SWF0n3PDJ13bu7
         qfi1E/oakbJFCqp67UAD2ctANWhlZ6PWdyg2WdvEEeGfX27C9FnTAm2XMzRYrHsetRAD
         m+XmorAKR6WAVbie74hh80NPvpUWlFq6o88QgecpkfUt6+OcfgkqW9tlWebwLWEtqD3E
         gg9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756845; x=1797361645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=FHQhEovprU5cDn82FrKxGUa+KYqBe+rjeM98jbpdjBzKFnwmz2RCllZMT6SSCAEbYo
         kAvWqihxfxMyqifxIfNVDLCZzdQdlBn2lne3EHvihllEeEXVLV87G+SHrQZKjvjWqPCM
         9y5xfhAtyeYyYftUPR2ZVSuZaK4z45ZiaPf78pU1ihr/uzhdMCQkWvc/kZIdVj8CBDLJ
         VhZz/euxweHLU6FwOhnc5AMgbLlRYN4NwZG4pCIG13seKOZdMEpoBoxEsBkhEGn1n12y
         W6Lqf1hMCK5AUK6aU61bkY5y6TKGawU0HeRTAMzsc/jrTfq3yeJm+5xtgIHaPWb3oc6Q
         9Gzg==
X-Forwarded-Encrypted: i=1; AL+hErH/Cm1QBjyjNC71NJYUWg4M6umOxEW6h0OMyNIwGsyBAwStC17y6ardFKtSVfCjFjDizxVKRqJyzHgJaV0t@lists.linux.dev
X-Gm-Message-State: AB4q+uGp6Rs6JmAyWe/+i+TrCXFoiKWHSCD2XTz5X8zC28J4LqAoEylw
	8fgXQl5METi2Xwp5ObeclJcsRjAg4Ms9b0ZpjZbP4Q8/LH/dQb1VwMAc
X-Gm-Gg: AZFdTZfgG+nuzw/VFbpjeKgLrOB07F/uYMKNIwhw7Ce7QgvSRYqA0Hn5vMrFGNf/KHg
	YlPz99uQzejOmaxGt6pyIz6rLJMXn4j6/+04A5RmqXlLfhZFbaZ439m2PI0hsaDxakzWrJqXgA3
	CghRPD468Js60tInzzFao8xPV1Za+BLE7nxXI8MzFgn+A78vP/ObZ34LoBUse1o1X8+i1OIHhhQ
	Vi8yLXWfClKjCrtcDKYBPdKBCXRwgoGvGJA92hUdbp9MDpGz1I+Iw3cf9YH7eTwUQ35l4TnSAfe
	rBA4NNqDHo0Z48ig7owgr95Pxfce2WFornlHznW4GGQ5e6Lfm6ZN5DfStgT+EPxZQ56VVd4+B1y
	5x9sGzi38G0k4Jqot3JutfWMpmYqlmt3SYKToewrRPjOVNRMZTiC79j+YXuSYRC71Fyy8ItHwBk
	fBbUTBYUKrv+8nzhmEZYVw4CogA9YXd/RjB+vFCW4asCssMRTH/t1QwT0a1ZmDuYEh/PBrb6roT
	Zz64B50711AlLpPHY9peOWnMlS29RbLSNlzg0uNVSAlT+OpykmEZJ5B5euiZyiK5dBujpmqc6Vl
	wQuIEfbYm4qPfEd2gC6EleuVQIyZz76PTYlRz+srawVoIJZpyLVm5sf5mmMufs9HPewB3UPL2dv
	LhI4NrEc83g==
X-Received: by 2002:a05:6402:1f45:b0:6bb:d63d:e313 with SMTP id 4fb4d7f45d1cf-6be65dd878fmr87962a12.13.1796756844953;
        Tue, 08 Dec 2026 11:07:24 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:24 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 12/16] media: tegra-video: video: Resolve video device via media graph on notifications
Date: Tue,  8 Dec 2026 21:06:41 +0200
Message-ID: <20261208190645.69219-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Walk downstream from the notifying subdevice along source pad links via
find_pipeline_video_device() to locate the associated video_device and
channel instead of relying on v4l2_get_subdev_hostdata(sd), and filter
notifications to V4L2_EVENT_SOURCE_CHANGE before forwarding events and
marking streaming vb2 queues in error.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/video.c | 74 +++++++++++++++----
 1 file changed, 59 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/video.c b/drivers/media/platform/nvidia/tegra-video/video.c
index 2e84385708bac..9b8f57415778f 100644
--- a/drivers/media/platform/nvidia/tegra-video/video.c
+++ b/drivers/media/platform/nvidia/tegra-video/video.c
@@ -7,38 +7,82 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
+#include <media/media-entity.h>
+#include <media/v4l2-dev.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-subdev.h>
 
 #include "video.h"
 
-static void tegra_v4l2_dev_release(struct v4l2_device *v4l2_dev)
+/* Walk from the caller to the video device via active links */
+static struct video_device *find_pipeline_video_device(struct v4l2_subdev *sd)
 {
-	struct tegra_video_device *vid;
+	struct media_entity *entity = &sd->entity;
+	struct video_device *vdev = NULL;
 
-	vid = container_of(v4l2_dev, struct tegra_video_device, v4l2_dev);
+	while (entity) {
+		struct media_pad *src_pad = NULL;
+		struct media_pad *remote_pad;
+		unsigned int i;
 
-	/* cleanup channels here as all video device nodes are released */
-	tegra_channels_cleanup(vid->vi);
+		if (is_media_entity_v4l2_video_device(entity)) {
+			vdev = media_entity_to_video_device(entity);
+			break;
+		}
 
-	v4l2_device_unregister(v4l2_dev);
-	media_device_unregister(&vid->media_dev);
-	media_device_cleanup(&vid->media_dev);
-	kfree(vid);
+		for (i = 0; i < entity->num_pads; i++) {
+			if (entity->pads[i].flags & MEDIA_PAD_FL_SOURCE) {
+				src_pad = &entity->pads[i];
+				break;
+			}
+		}
+
+		if (!src_pad)
+			break;
+
+		remote_pad = media_pad_remote_pad_first(src_pad);
+		if (!remote_pad)
+			break;
+
+		entity = remote_pad->entity;
+	}
+
+	return vdev;
 }
 
 static void tegra_v4l2_dev_notify(struct v4l2_subdev *sd,
 				  unsigned int notification, void *arg)
 {
-	struct tegra_vi_channel *chan;
 	const struct v4l2_event *ev = arg;
+	struct video_device *video;
 
-	if (notification != V4L2_DEVICE_NOTIFY_EVENT)
+	if (notification != V4L2_DEVICE_NOTIFY_EVENT ||
+	    ev->type != V4L2_EVENT_SOURCE_CHANGE)
 		return;
 
-	chan = v4l2_get_subdev_hostdata(sd);
-	v4l2_event_queue(&chan->video, arg);
-	if (ev->type == V4L2_EVENT_SOURCE_CHANGE && vb2_is_streaming(&chan->queue))
-		vb2_queue_error(&chan->queue);
+	video = find_pipeline_video_device(sd);
+	if (video) {
+		struct tegra_vi_channel *chan = video_get_drvdata(video);
+
+		v4l2_event_queue(video, ev);
+		if (vb2_is_streaming(&chan->queue))
+			vb2_queue_error(&chan->queue);
+	}
+}
+
+static void tegra_v4l2_dev_release(struct v4l2_device *v4l2_dev)
+{
+	struct tegra_video_device *vid;
+
+	vid = container_of(v4l2_dev, struct tegra_video_device, v4l2_dev);
+
+	/* cleanup channels here as all video device nodes are released */
+	tegra_channels_cleanup(vid->vi);
+
+	v4l2_device_unregister(v4l2_dev);
+	media_device_unregister(&vid->media_dev);
+	media_device_cleanup(&vid->media_dev);
+	kfree(vid);
 }
 
 static int host1x_video_probe(struct host1x_device *dev)
-- 
2.53.0


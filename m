Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975681;
	b=mbu88qppTDjvwJTSbdq+eWxkvupbgVZUuuKZOzWbERY+CEJ6SJZlCcNf1LtG4W6gZwBh
	 3XZNfK3eb2dzbTQJkiqmqcTy8aqP5KCSfcQEpyUIibUe9WSYV5tB9FCBAUuWjtIqMT7hT
	 RjtTC/CGy7f7HpeiBzDdf4S+vd7lGYhgJRpMMbabiPIyj4oS1FpN4S+C9ujNUZ012dWEq
	 WLGs3BP6Erv+SP866hLDyDynaNgmy3CSiSW0eNj4T9uhzmgl1zhRa+CpccVr3ypP7qDVL
	 arPpiqqUGrE/HVWaDYLYOlD766mjXr188/KvYMAFMDPj5WYsLlOrrx+f9R0PWDQ7G5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
	b=pKqyh2Q/QjEY5baJHE3Y6kCPvg7XQFgKEHD+VYy8NILpJHeA0xQtE6T2F7Wns8IdG9rD
	 9yzSO363nHtxctTUU3OlwORf64xaVQ+sMVmGj7gx4RK531VAqgLsSlC6iAS6TkQcD1msm
	 v3MB7ECHhq+bnvFkt9xw/EQEA0nd/Ttbtbz1lp+QBhPJkVhdMsJXVmZNr4EfckchuEU6K
	 MqZYJKT1B6A3gmWKim8cNAfoesrZQRQrTwbRzaQAQoE10EFCEpELcyveICd+nNYAIQQbq
	 H6xxQj9D266/fTutaHXEUu7TeIzBNeg63resk2hZOmnwW66NoZN7B7GNIFvpLM7pAoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMOvsiJp;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BEE606A6BD
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BEE606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMOvsiJp
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a574bffso597307366b.3
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975679; x=1796580479; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=VMOvsiJpukvME/PbVw1MOSw8HpUgc3/s3gNz857so7eyRGC0VZ6/T+WZAm+kNwqW/+
         Y/NbsZl0uquKyww+S+klPipTO7pSHr7cSkMQ7XwVLMa8L9OvTweMTyud4vfPrPGV6RXV
         JGIlByQG0MXYZnqdfNaSb1VzWYEJr1XZlqVmMUv800Ur+HotaeOVRzNDkEmyyYJVo8hY
         PZ+6JeGTADmYlAKPGyNNQLN3xvLYWQ3nGZviiDWxI8BDu9f1iM17IesN6y5IJAyzSDxB
         24cBGUQgXMH/CoSmEC26/dPh3yAzB/A28nSoMWYphYh2TudXsSt2fDXKwFsLiQ6qDYJ4
         B16Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975679; x=1796580479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=Vvk5/2+swB6e0VnlBZW1wI7Hhy6JpnOoWvYO9VofgKCfEN4ioHOambf4ODMdaqyBpP
         gRd8QRkR6hIU9RMymehPAhNUN0S2GhkQCX4VVr76DkYEpmbmfup/IbffoqPYzp8rvID1
         gnOwGqpmuf0+gl99RardjjUikXoHIFQrORtJC015Au40DkIhLE9Lkz/A4Se1e7FLcq+9
         6UM05Z4/4Wec3vNCSnDo0MI71tf6g6L90BYgiFbUb/+Eq5dGEHbpDID8C6o3HjZggr0h
         V8U+1aHFOThcCLHzp7CLqUxX3YVyLruTFR5iFsIbx1WkG+DzCOyTVoJ4FPMrgh8du+k4
         hwlA==
X-Forwarded-Encrypted: i=1; AL+hErGNUwu22BcaLgdt82hljSMz/aVtp58sgoEsngtqv9pL1Ewis4h7F28aeN/UXnzqDZwb1qXRNKq3JItibbnI@lists.linux.dev
X-Gm-Message-State: APuU4Z/NcfmFEYFBrqAsgdhawX1RNHvPxI9wndykffzzA5/barn9Y9nn
	uUQOgdHNbn+WHgdmMQ6EQVukIKro3ezac5AWi8VMIeMOu95MDeoDK9d3
X-Gm-Gg: AZFdTZfU/TKj5gsvPNvIShmcS+XQebthDc4XuzJ4USu2VkFPPM0Um2dokwc1FcVEvDG
	IiUyyoebCgBAjS21DkNXBwl+b0VM2GmZevbXHxB5x0tHwYvqI5hjGhfuvuQs3czOpouD6Ob6ivd
	fNvY1/2qg2JBUuS8/8XuxFalegvP5F8FWYZMRrGeP8PKIxdLU+A1Z9utpNJreNqX70w1vUWwV3K
	vT0h1Uyf4SWJCzV2SiBWftYUvgxWXAmY6iH5gspYdrUkmqf+pvrMVn01GC0FrZjaiTrpeFlTOqk
	X0RMKHpf+nMVUbi+HxKyZ4L1HBtBATpgUf1wtzk1Lo420uFtoJzlwqHlrNoqqq/IkOVxzlYC7F9
	16k96/P8JcHdS0Qv5kzGQGPkiD2NEqj1flPjYhDUi2xAMB73h+Ur2lZD4w5D4+jzbXuWWsFF72j
	5EW8VRltWnN4oHa6peclSho/N+rfsYjyptuPCWraH9/hnTOsebhEZ87m1m6vxCEHzmR6CvDTgBz
	10eA7NJL4uVObVkMpSabUWU5P5S5iW3U66nr4edCkICrvVFoo6e0OP73/Xh4QlRI92fDrD/LBRf
	7kSWUk3S1vUIyayljqXY7YE8JqvDIq5uGPBOitRLuy0itTwSvMxj6xqyitQDuq2HKO1BCfw6zrs
	ezcAHoTm9EA==
X-Received: by 2002:a17:907:6091:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c513a25e36bmr2530463966b.0.1795975678872;
        Sun, 29 Nov 2026 10:07:58 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:57 -0800 (PST)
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
Subject: [PATCH v2 11/15] media: tegra-video: video: Resolve video device via media graph on notifications
Date: Sun, 29 Nov 2026 20:07:18 +0200
Message-ID: <20261129180722.142186-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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


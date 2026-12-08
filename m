Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756834;
	b=KuvqbFpk/jnUxWJDRrnkZyib9Yh50sN63G7mbfBZc3161RpLWqDTE3vv0N6XKKLKAHzn
	 B6/Spe1IIHYhRBnthZrm542Nr1Dv2MyD/K0TDf0oIsBLIirTokYxXgsuHc2Hau5ekfa+D
	 1o30IphJ24Y3+TdlO3KSQDjJ7ASm2L+ncmMAe8YCz8rXym9YBY8nXJ/lES0WBCMZSrgKg
	 itENC81PrDcyZKgi0UQQZN3gEOc8Oo9ujKecocVfrOxDqqcmq5/swRKNQoWiL6/d53SGS
	 11hW8tmfGPy6E9L/xYwaVEXpCPxa0DW1xRJh02eEotNd3qN1sOrE5N7+mERMhDnEo2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
	b=EajhjAwo6k5EfQJWaE7qe3G8ye8UZoH5PrUqP/wyxPhEINg1qdaCuOHrOEs0cuNXJUfW
	 0I5fumiNRKbXAivpqvok64iPv1t/4pUH2SXAjgujYSGYSq218Qf7wIQo2ugWxXfwR0ios
	 9QCXZmXn7fIVCXVOw6L8q/FvCV0WAb8rrWYJSKfP61hI9dvFPmCEW8W3SBroajQzlC0SR
	 x7qU7aCuzw7F0D94bDljaMg+CTYfcTJU7kS4kr8l4CpsLcPXOEgIfbRC6Z/U4JB6kYo0G
	 0xnN0oF0FkfGBFswjv2HLH3r7j1UMopakc+Gab/IhG8bfcvS3wQXByRgBUzEsmS0VrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DD5FE1T;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761ED606A6BC
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761ED606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DD5FE1T
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso148412a12.1
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756833; x=1797361633; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=0DD5FE1TehIpaLwdm5HYyFX2sMNVbGCrPO8eSpVFFlRLsmUHOFJNEM+kAp7WEOLx/U
         hWtthL8A/cFPmYp5Wxzph1j+n7N8V052fyDYV3i+DMPhr1O5kufGZPkShP/uHf2LvQtt
         rNeuoQ+QsCcdZGh99ywzQh/TUtExL2z7n7hDUH7+zLl0oRajdBABZY/UfNazMALC0pU4
         /EQVQZ057kvmhVVS4mOC7MPr3VlJ0fSh4drMRovqJITyaEQwTIBDfSABIt2KuuUw0OSL
         oMDR9DQjOPRFbwYAvO5xSkFYQqCbDap5O33DCVw4bgGh37Uinta8d9wT8WQdXWV6drWU
         T6Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756833; x=1797361633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=LnEost9LMo8nM9qlNbksBCFJIZmfE8XWuCxhKhMzBR1lzllwKjyaN3ahquFn8LMFrK
         km/3GN0RcIACbyxvHems8Wmms4DxAmRBQYnlOAb7uEqpyADSdNRcwV2Yc3k20rsDhwi1
         AuwDG2wCTHnrgw+9VVuQXU+XkEP2g7rxvKC2aQuZRp37DP0/SFASLTnxyCyjJxRlHHxD
         hOJbHRwP5r45i3WaR4kU/QoH3bVq6fRG7bUk4cQ7DT3FqtlIs+MGiqLjHW94lKBAtuqe
         sW9fPfFrAStBXIA12ng/lXAMMl9AlZtrt+3ZtRiSJDA23w8Yx21VfnzYFqNgR1wO484+
         0tKw==
X-Forwarded-Encrypted: i=1; AL+hErHaw4R2Zmd/cIJe/iyTq8pVFxQS0KJb/8N168k+5nOWamxU7VekePf3XWKms7KGv4r5guOufcv4SmiZc7UN@lists.linux.dev
X-Gm-Message-State: APuU4Z9sx7WtdJZtOgniDPcya3AsLBkCmPIwXb4oN4Bepdn5kj3a0iJm
	fM2/L1yAGR+w8QPTfOLh9TiMLkTCNxEO15ykqtr2Dr0Hf0k9SzBV9fgU
X-Gm-Gg: AZFdTZfo6zCBKEEGqGrAzQDVWyI7r1MDCEqelKKOXDE7zVFC+3v7IHX17sBD0RKZgbO
	1u7zePRb9BdnOrhIKVv1h9IbxGz5IOH/9ELDHFrQaOlPtSR55faeAvdHasgBySfNlv6vHarIBf7
	SMxO9c02bjl+gmgK6cbzu+ZaI6VzbsQdC2OIM2EOFVNFAnzD4Bg5mJpILmKRpbb58orSGSS6X6c
	JDCshPLKlGnXyZCcnQzE60AO5hkL6R0OEQF5eVJkZp1tcVMQCt+DHpsCRJkxZ3jwPT7DDyYsXgP
	cUNkv1jq0PTm1XqAglpyF7HX78+eH4AgM47uZwRnORfwdX8GulBQOkY5mdWC1FUwJY26md7aQr3
	5kdMQjw9M7J4BtuyU5s8eByZG0oJaFdnz3P2tDNmPunHAyKdvhn8U7dOII7s5RpWnKAmYdV9Z8S
	ru/+ViDg5B1LtLUo4Ddme5PtjkNEfP8sqC0a7ArLTHAOR7LX/2YmH8MBE8pKsAFATWX6Bz8b2jo
	rGESGggKBvNZiA25smYk5r5XaMSS1Wanw/D/ueko+4FTeMmg255/HmK1QsuJRct/h0pM4Ao4kst
	Pb39VSrX0/YdJJAVYQmAd/DL9kbWBSA1KwjMPW5qYwp9V7Sb8FbLXPaUr9SxSzRUBgXtKnvMX+B
	LwTIWp6hfVg==
X-Received: by 2002:a17:907:2d2c:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c55966c9a29mr33727566b.39.1796756832725;
        Tue, 08 Dec 2026 11:07:12 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:12 -0800 (PST)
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
Subject: [PATCH v3 03/16] media: tegra-video: vi: Expose all sub-devices in the pipeline
Date: Tue,  8 Dec 2026 21:06:32 +0200
Message-ID: <20261208190645.69219-4-clamor95@gmail.com>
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

Add support for exposing /dev/v4l-subdev* nodes for the CSI and VIP bridge
sub-devices to userspace by setting V4L2_SUBDEV_FL_HAS_DEVNODE flag. Call
v4l2_device_register_subdev_nodes() in the async complete notifier
callback to expose all devices in the pipeline, including auxiliary ones.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/platform/nvidia/tegra-video/Kconfig |  1 +
 drivers/media/platform/nvidia/tegra-video/csi.c   |  1 +
 drivers/media/platform/nvidia/tegra-video/vi.c    | 14 ++++++++++++++
 drivers/media/platform/nvidia/tegra-video/vip.c   |  1 +
 4 files changed, 17 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/Kconfig b/drivers/media/platform/nvidia/tegra-video/Kconfig
index c53441822fdf2..d6cfbbb3870e1 100644
--- a/drivers/media/platform/nvidia/tegra-video/Kconfig
+++ b/drivers/media/platform/nvidia/tegra-video/Kconfig
@@ -5,6 +5,7 @@ config VIDEO_TEGRA
 	depends on VIDEO_DEV
 	select MEDIA_CONTROLLER
 	select VIDEOBUF2_DMA_CONTIG
+	select VIDEO_V4L2_SUBDEV_API
 	select V4L2_FWNODE
 	help
 	  Choose this option if you have an NVIDIA Tegra SoC.
diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index 44bd53dbbf7fd..add526de536f9 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -680,6 +680,7 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	/* initialize media entity pads */
 	ret = media_entity_pads_init(&subdev->entity, chan->numpads,
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 71921931457be..1df4700ab35d6 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -1392,6 +1392,12 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 		csi_chan = list_next_entry(csi_chan, list);
 	}
 
+	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
+	if (ret) {
+		dev_err(vi->dev, "failed to register subdev nodes\n");
+		goto cleanup;
+	}
+
 	return 0;
 
 cleanup:
@@ -1548,12 +1554,14 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	struct tegra_vi_graph_entity *entity;
 	struct v4l2_async_connection *asd;
 	struct v4l2_subdev *subdev;
+	struct tegra_video_device *vid;
 	struct tegra_vi_channel *chan;
 	struct tegra_vi *vi;
 	int ret;
 
 	chan = container_of(notifier, struct tegra_vi_channel, notifier);
 	vi = chan->vi;
+	vid = dev_get_drvdata(vi->client.host);
 
 	dev_dbg(vi->dev, "notify complete, all subdevs registered\n");
 
@@ -1610,6 +1618,12 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	subdev = tegra_channel_get_remote_source_subdev(chan);
 	v4l2_set_subdev_hostdata(subdev, chan);
 
+	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
+	if (ret) {
+		dev_err(vi->dev, "failed to register subdev nodes\n");
+		goto unregister_video;
+	}
+
 	return 0;
 
 unregister_video:
diff --git a/drivers/media/platform/nvidia/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
index b73ba0eab5573..040776775aacc 100644
--- a/drivers/media/platform/nvidia/tegra-video/vip.c
+++ b/drivers/media/platform/nvidia/tegra-video/vip.c
@@ -165,6 +165,7 @@ static int tegra_vip_channel_init(struct tegra_vip *vip)
 	v4l2_set_subdevdata(subdev, &vip->chan);
 	subdev->fwnode = of_fwnode_handle(vip->chan.of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	err = media_entity_pads_init(&subdev->entity, TEGRA_VIP_PADS_NUM, vip->chan.pads);
 	if (err)
-- 
2.53.0


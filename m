Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975666;
	b=rSz3Opx9VpQho28Sml+fDDM6tK0a3nzcXby3Nm5TwypEJx6Wc0C5scmOl5XKUMEXQQov
	 4lUl1R9h7lzlhKkiQ1oQLPC/LUsAzEkqE36L7rSiGb8xh91ySH1VP4n8hHttYXDKR+M6p
	 jnJEgljnBM9eM8j6adioGM5W0w3z+z8cdP7wmtP5P1uuJvknoZKL9J/enirMzg8h/O678
	 rXlFpDUpsAgbMpD1zrtjsiLfj0CSgoiF1AW+pTkfgyX6mCyU6m1aGhT8g2IK+DKixL1xd
	 USY7dO5jO3cX4zyi/cz95ll3O+jKtoheAzcsF4u/9DDK/NiNqytNJDcndRw2/k+oM5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
	b=hzXDH/T1XXwWbfM5JLoEGQBsZr4kntJgN0pHKlcYrkZw+KFx/IjDSN1G/D1moLj9QQsA
	 xbP0y5Wo8Mwso/thr6SzbHbgztii7O4HAh8vlvKSMl3z42lR6nx5YThh7Xd5G8KO83jz4
	 PSlOjQkmx/cdgD90159v6QQA6yNsUPirtB0uIJtPYEZ/lJN7VNZ/ujfBNIsXCiUEXRgdX
	 6K+2YPx9JmwliC2ktkt+WtKIXvyxrFgPWN756Q7KOMJtIzIRMhttxpxr5FqFU3+LP5Mzm
	 UWWWLjiS+kiqk6uoE/DAaCegTyasnrfQUmxiOcd4nReK2r2WD2w/MwZSX4MMOLUxczw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uJKSrau/";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63611606A69B
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63611606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJKSrau/
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a574bffso597293066b.3
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975665; x=1796580465; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=uJKSrau/Eha35kI5muRL7bKxFC/Ykk7p8ep0uqFYhhYHYfqG+rZ4S6a3LQMoFlIx/1
         hA8ZiIZMZ/c9nKEI7FKXSxPQhR9wIE558inmWvV4q5Zw9SjP9DchY6CXgDT9sM95CUv8
         3fSh8+tyqa2meiZsI45s8ytn7O10ICnB70elFfNXYav+rhn2s4ctG96dy3XDdfVvkZ25
         zEm6mVPgQS35ztxyJ5ANRTnFL9XZ7O/YOcsMxCShR8fNi4yEnCfx5jWaddngDez+PFQg
         2rlJGGht2XU1dG0CtDlCMbzazBwV0h7b7Nvo0sPE8769lrMngxymgRmFQ1SkxuIODQFc
         kF4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975665; x=1796580465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=LottCMGn5D0rtB0UDhRaj47qrjAzn0Iyk3jctkDZmwgsJXbjGII9nIZuX54ACuyxie
         yyywhCxBvKAmQFT9PclwORcxnEKmf20sFp2HcXY6zwKAbmqMlr+iwB3ShxWkNOBs38Hv
         4qzka9qBlU9h+L1grIno1OdRjydSUnHwz8y0QiTN+TvLTnqcZfRguaTxVdBbfKeUBbR6
         pa43hc8BdFBI7yfqRmgQBlAH/G8150qmIc1LynfmjNSAg+24cZFYRFtIC1jL+Qkbws8r
         W/95KhmoBhgyzDtYx8Rb+U0zJBPPvF57voRBhtL3c/P6f6CgEhJhf0wkGEUKTfuZZS6m
         8EuA==
X-Forwarded-Encrypted: i=1; AL+hErEIc/ShX54JSn/ZgHJPu1BiDKHoZvjgoKvp6FeA/9CB5HgzN6S1UV+Gppau3yqZh6rWa+HbyozQCC46Go85@lists.linux.dev
X-Gm-Message-State: APuU4Z90E8r3NMO7hqm4aDxGMUtCG1dS44VHJORPooOC6VbdSQtMqVWu
	xEoTAZc1t9krD+Tqz+ocapK/c2uaGN3Ej70dsJ2iCCdSAERujsyWeiBv
X-Gm-Gg: AZFdTZeLYJqWK1+OsuRitoJ0WrdFQWp3QxonvBuFb4FDMh7j8rYjjPGd9K8ONonqjSJ
	7RrF4+CGWIRLq4AR1hCX0vLMRqxe3kRNyPF8QnxTJRq3z92pzWOCxHI9gydxnmdGfD1TLvmMdFl
	vcolX9bl6fPVKDv4Z9s6EUses22lpmVXVoO8NibBnl28rHkJHcF1Gk+X5heFm9SkyjUGW/W5TuR
	vGD0DB2H+onXqI9Q3Qv4GKEezsYqidjEiv+St7PsGbyFbsJdm9cu+kbKmy+hIQxCoRGI5A1VIVa
	FeFTaSOH8sKN0INfMWZc5jYvRCY7aER01adxvZSKq9jPT0pG9NntAh8mfyD6C3GXUUZ/UWk2G0C
	IlYOYxFZD+FYDttqNJsZEdI8KSj/WcjVBy8nAsfcVsJLJeXlC2ysCvyWuDxf7Esm0L/xcDty4aS
	i5YOiwTiXs/RnHETe9PCUn5GuNEy+aBs5Kn+b/f5y+LM0C59z7zV8a9J3YSaKKdygDko18rukwU
	qbYtbvKMW82Od6Q/To/RsC5i5BVyXHvXO8BElvDTgR+ERzUoMK/JWS4CaEdnYbJdhWuUATrhq5I
	hAsCiaHVpBPnVGx/1MMXCK6pBCfWaDgTkLgrVqRBIcoD6UkKicxz6Cc/czj5uJh7ku21DqIItFw
	PfOYP3J8XDg==
X-Received: by 2002:a17:907:1301:b0:c50:5005:8ed0 with SMTP id a640c23a62f3a-c513a9997acmr1850697066b.13.1795975664653;
        Sun, 29 Nov 2026 10:07:44 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:44 -0800 (PST)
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
Subject: [PATCH v2 03/15] media: tegra-video: vi: Expose all sub-devices in the pipeline
Date: Sun, 29 Nov 2026 20:07:10 +0200
Message-ID: <20261129180722.142186-4-clamor95@gmail.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975678;
	b=fntK5+Y/eQaSH8hEn/P9v35kxUYNlPKPXWbAmBG1Fih5hujmOnqqBSQBL9cRTRuWfSDr
	 bMLk4y8LYNCVWHbjQr/AdtkNajXXJ7Un2FKaWGqYzZClLe1U1k2CZw2h+g/6iezyiqxtR
	 7cOSNRXGj72Do2otcEPLAm6ddvRzNkCf34uNCMp60ZcVEBPO2JKP55ftUwvfnEUYqMhfa
	 9iZGxpcsiHCazKMsFjeSoJHuP5tKIJwGrVzMv31baebQ500AiHkUUM31gOQtKJuPmVS3I
	 1IntRxBfMafBXGYP7nbUbArGMltXIfIWHZxSj94XxVpASiiZsZ9KUX4uQ4OOHDxUKHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VafIBdiECvt9TG+MZRw3cX9Z/eRezMFY64B5/+3v94k=;
	b=iqdYDMyC3LZOy1mgsgt+gGecmYT/5s/FCMsSYzd3aB/QLNs9UjZDKSXZvNDnovaBhUjX
	 p2G6eslq8jT1JBVqw+rHnbMfJwFRQawXmWXlYhd5t0/O1ekIGuTUAWla1T3SSgwCpGOYf
	 ivZVfJtJRa9/5okTxzO5WMU2M06uf2vfTrUEBN+okdKAb1SyTt+kHbsOrN2wPYxlbe5g4
	 IZLIM5SioK1uD6d4sCD5g0ueLN3MlIGLK+9o3+dCZ18TgScFEkxvcUrwUL4V98qPBk349
	 IICEwOkrxJlYIzBTlApl5l8ecVFSaxYmYAP+tEMM16bRWwF+3SQ5UB17DwhKiZ1ukbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/gxisyQ";
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110B4606A691
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110B4606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/gxisyQ
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so12890796a12.0
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975676; x=1796580476; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VafIBdiECvt9TG+MZRw3cX9Z/eRezMFY64B5/+3v94k=;
        b=C/gxisyQy+RA6yF5B15/0/VxpmAl556FoMN0WVC65TUsrlVbwygNTyhSqewezlAYUz
         eJD4FbeMNm/csh7ZquyTyDuwW44ZLwQbFbexbQ/Qx7fN2jla/nlynK9vagaUtKFyfcG/
         uCN97LuFymdsQ+6WQkDw65v5+oeSTlglBi656oIb8wAWb1kNQf+EJE43MOD8vAkXCVPa
         2ru8oUTwAnazUM9g1tyaM4UsYBQezNUEQyldoNBh3KdaZHMgigjjO9Z08x+h6z4toDes
         W04P1Jdip7iEVoGnLEVKrmo2HlulUGCIoAgbbHRWKfLSxjXdcs0JyWW/jzloB9uQUEXa
         LWZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975676; x=1796580476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VafIBdiECvt9TG+MZRw3cX9Z/eRezMFY64B5/+3v94k=;
        b=lhcya2BbqaQQBZjso5igM9PF6PJhllXA+y/Ft6bPRg9eaJwq/4H6/iSmd+LqhbnHpU
         USB9aBNj2Huta7TUsaRosU+daVe2qBN+UOpgep7UBd+qW6ZR6lWkq8BJcq3830srthwo
         IizQa9cE//teXKxezfRJoYCmu7cWXa9tCoO5x1vb8nbOtb2RBmdwo8PP15eZ0OvORO+X
         kjWVudPaNbB70WOU1pqSN+fgs3zofbrlcbG4QztSaKUyFrk16b4MhjZyyEF5BVk6zk6Q
         1LpfLIinyR5mqD5XpJg4zvtAO5xAHLOegIsknELAktn+20UwrZdZhspWxU4EJDv/5Y6E
         xxQA==
X-Forwarded-Encrypted: i=1; AL+hErFsMbnaNHQcfjCUNWx6iMwkv0ArolS6OdMC6HQfhZ/tGEC/3LqCKp2+eq/jH+SjAde1UvV86M7grMwbZGCN@lists.linux.dev
X-Gm-Message-State: APuU4Z83gmcYgd48GoWQsjixxl8xAGAhAGFK6QtpnYB8VBmH/wQiMjEf
	RNcZ6h8Sls09xFKIxyLGz3VIlEW1tzc/1mjD2dmuCjSlzC7uhe4INFXq
X-Gm-Gg: AZFdTZdsk8lhgboygE1aR+vFrsDML8AfGjyrl79Na7uzSuVM/fM6bCu3M0GLXNXnvcD
	/0uhLTBrEBj/qjset/utVQkaVTP2E5BxCHlzOA0szexKCopWP0EwleqYUCERbHRmKFeOsuo/mPq
	JWBGOEIJ29Wx+Wp4bk2iBDdwVPcsu/ML7IYLAwC1ztxjXVGKFgKB9o+dHsm5StrbJu6e3CH6r5V
	PEteSgxQuuk7ayR8pHfujjZu3pHFn8fcU+I2D7wvORW/3Q2u17Tn78/FmYO8GFHNNEoJCMFe45r
	rSdPu5aOQ7Tm57NmYfmJh+ejOX9wWwq/AUIe7svqJIn10l1cXyQJoqv8Q5LKkszXXE9sUgOWx5r
	g1ngpoekfJ4iCHL3QmSiO52zL2Jtlx2OGnsvQI/jX3H2ZXdhHLQIl+2gcrgfnpZmXVXFOmRimJN
	wbhp2zYa93OdYej5lLIRY2BVJuvXkB2/c8K4BDIlFEb7lye/tbdwP6wyH4z89Cpa8UxpiV1xBJv
	dJaKsCzM1MZWM/FvI1KaHKeU37+CKdkBeZX5RCa+Hpr6wtaEuxN2hjiyXRbCh5vKwDN0hHaGvXI
	L5OAbLJD+kLPoW6bwxTBMJnKwzSn+iouKXFe/PvA8JdJ8WgNapTEqZMXQOts+z4l9fUK+9owT5+
	aA5kGXYVvGg==
X-Received: by 2002:a17:907:c07:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c516adc890cmr1889930466b.0.1795975676308;
        Sun, 29 Nov 2026 10:07:56 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:55 -0800 (PST)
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
Subject: [PATCH v2 10/15] media: tegra-video: vi: Implement link_validate for video entity
Date: Sun, 29 Nov 2026 20:07:17 +0200
Message-ID: <20261129180722.142186-11-clamor95@gmail.com>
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

Add tegra_channel_link_validate() and attach it via
tegra_channel_media_ops to chan->video.entity.ops to verify that the
remote subdevice pad's active format (dimensions and media bus code)
matches the channel's configured format during media pipeline validation.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index c292443783b14..f9d50d7571e10 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -485,6 +485,46 @@ static int tegra_channel_s_input(struct file *file, void *priv,
 	return 0;
 }
 
+static int tegra_channel_link_validate(struct media_link *link)
+{
+	struct video_device *video =
+		media_entity_to_video_device(link->sink->entity);
+	struct v4l2_subdev *subdev =
+		media_entity_to_v4l2_subdev(link->source->entity);
+	struct tegra_vi_channel *chan = video_get_drvdata(video);
+	struct v4l2_subdev_format fmt = {
+		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
+		.pad = link->source->index,
+	};
+	int ret;
+
+	if (!chan->fmtinfo)
+		return -EPIPE;
+
+	ret = v4l2_subdev_call(subdev, pad, get_fmt, NULL, &fmt);
+	if (ret)
+		return ret;
+
+	if (fmt.format.height != chan->format.height ||
+	    fmt.format.width != chan->format.width ||
+	    fmt.format.code != chan->fmtinfo->code) {
+		dev_dbg(chan->vi->dev,
+			"link '%s':%u -> '%s':%u not valid: 0x%04x/%ux%u != 0x%04x/%ux%u\n",
+			link->source->entity->name, link->source->index,
+			link->sink->entity->name, link->sink->index,
+			fmt.format.code, fmt.format.width, fmt.format.height,
+			chan->fmtinfo->code, chan->format.width,
+			chan->format.height);
+		return -EPIPE;
+	}
+
+	return 0;
+}
+
+static const struct media_entity_operations tegra_channel_media_ops = {
+	.link_validate = tegra_channel_link_validate,
+};
+
 static const struct v4l2_ioctl_ops tegra_channel_ioctl_ops = {
 	.vidioc_querycap		= tegra_channel_querycap,
 	.vidioc_enum_framesizes		= tegra_channel_enum_framesizes,
@@ -764,6 +804,7 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 		 dev_name(vi->dev), "output", chan->portnos[0]);
 	chan->video.vfl_type = VFL_TYPE_VIDEO;
 	chan->video.vfl_dir = VFL_DIR_RX;
+	chan->video.entity.ops = &tegra_channel_media_ops;
 	chan->video.ioctl_ops = &tegra_channel_ioctl_ops;
 	chan->video.ctrl_handler = &chan->ctrl_handler;
 	chan->video.lock = &chan->video_lock;
-- 
2.53.0


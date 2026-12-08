Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756845;
	b=SlLsWoq6CQx32WftFeFAJRyvj+MlT2+xe3TirMlFX5FubLgmne5IeAWL/UwjaBhRHSmk
	 eALQy6QugE5lG2k7DepHQ1Rlq0TSMUsu2r8FRG9RtdyjY3rdFuoZjYxwKPcdtAN8HypeT
	 W0TfRJ2J4F8UhHXWvpOh7cEmWKEH2+r+1Axu3SaHY95bGbuI+LLRJvPb8EwWk2Ri4T3jF
	 urfmHFNUc+Rq4s28rtafRfbqhvbuUnKytJJvsuLUH8JrmiiPK4zjPgoLQDP+UVyrt4taV
	 cAYuslktQmnkgdHEyMgzv7RYqc357CNlZl/lmGRmqkggu5lDriSd1ke3iD2pP9dVOnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
	b=VbMIJ/3C6Ja+1XI1jqhOTkMwx4OAi5auzAu9rWZS1DN3EJ2O52g1JcRa5PqttZPDG6FC
	 vzJBYot10pEeIT3iLVOlZzf7qU7r7hxp1HS5qgfkv40uiYhrcadYdNVLiRzMlOS7NrwLb
	 IYXk9PBoNO07cmfUMFnPszewCytK3ozokqGu1p28OZNqx81IaToyhOteTOTCNncIQigdS
	 K10JOgIZRqswgZonIkr/dKAk6shlpf0ddLOtL/My8qntzyA3G+oHQFhDZ0gWGDcodQPlJ
	 37AfxEv8Mc47Tsxcv21sY8n+cx7Cmk7Z117F1H7WjDaSPoXj5GMs+U8OBx8y+gl9srg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRe63CHw;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C5F60A3802
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C5F60A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRe63CHw
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c526cd606f0so7027166b.3
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756844; x=1797361644; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
        b=FRe63CHwQvOwX//scd/rVib9uCh6zedB0nVKQpWFE3JLRFq6jTEBn6vOMSzEAApvZi
         G2EsMF4jh4mxvnuB/Jkv+vMKix45OS5qCQygVD7NAVjeF2DN15yvdNSwMEHe0BaUQEMU
         5dEerT8d1UY72SmDWfkESD7M/o3JXpAiVGZGkc52FsvQ7ufjsRZfND+fPwUSMYKk/RaS
         kym3dxOvXtxQHMxOFRYrwYiXAe2YNr5cTOFE0gR+Zs2pXoCSgHlT8+egOIBBxCWsFEA7
         9M4/AEAGPbTO5c22kM7rR5RS319pu8tWpc1OeURYTDYISlovBjUuC7XrKZZzEmVfIkYA
         Pjzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756844; x=1797361644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
        b=E+wUFpUubbU7d6Lo5wGuXAFS+LwSC0dvGUzSIc6vPSiFwaxRCyzuK/9YvD4Jh/WBVh
         3Flo60D7+cptM+IKkba4X5nt2swrUOW7tTA8auxS/At0ILeRYiFTlxAf8YIPd6Ew3AGH
         B5IqWnHjES9TcQDwtncIHHSlMhRsqGsgzCzXYL2f6Krno6tKXnqjwIvawh8S21TcVQLd
         u6wk5+IzzmBzqJgbgX3WXeZx+svcf86U9TUGkKDdkMmEtsjiNCBS01r7wUNwip11NjAD
         hBReNzWIk/mO1aGJ1CUkUdjk0fLjq+RvnitMkNt9TBxwtIpxIforT0DGRMFKejnJN0mL
         nFcA==
X-Forwarded-Encrypted: i=1; AL+hErEdd2rHP6fZfdx8SaXguc4muZ9PYxwJ5YmVE8tVtK1yPMWVpqdJGVGyuqOPC+EW0Z67QEY0Ozoep/v4wifk@lists.linux.dev
X-Gm-Message-State: APuU4Z/3SWjE+ukRVfe/YkrYWYUcqeSOmM25nhYSx05F2avur7Uq47b3
	IqNbS7orp1I6rZjkQG2/o9eKDDU3oZ9uPb5sw6AJpmDMGu10/CdcldoK
X-Gm-Gg: AZFdTZfjhZOLarm167ASJQiPgrCa2zkAiVItJjZ65Q2po+I2NWfbZiKBX8DaxPfpefo
	8ueh/473LbPC6Km+3piwu/Vgi0CGUrTh7ceR/Mq1kFXn8oS/iQrKtUQV3TmukUuNsjgOe9HtCGe
	kiZVu6OAKr/ISwkeKzwDlokVukuZGsjwTcG/B6alVcJn40vSguOCxiK7KLthk+v0pZzunqF/AZ0
	QyWjQX3NDQ9FbFYGsg7L6mCG5s6Ry94bR8riZiQvoVT29bW1gyyZUdUVlEzVtmMIT8ga0i2C0HR
	stAIVbalVGZ42tFTIYzBBQIb5KPByi+TBOyk3l0pu/HaP8RWrGOA+noKkPv+ROCC9hcuiB/C9Yy
	8l+No3UQ8pjcQ4IucHe3IULbNrdLO5Lt4Hveoo86RosqUh9/MJdBdrz2g+hKTTiPpkty5BOqMH/
	6g0/dCFHgh+R4Kqtue+Dcq/L/FiAazUOfWpj+ixQfrMdIsNdOvozu3+ujysGEpr5qoMoBi0cfZL
	zafn8/tPTizNvaDHlVxzkplruEixzVvmUHsjcdw5GIi6Jsi25wH0Vq6HVsWw9k3q2n0KjQ5pO0L
	H96M8c9DC1Z9MFCEDz2e/onqSYc48Dhfdn1RNM6/G6ZWZ3/i2BPwJQGJoTu9TqyxfCBYHzAo8HS
	omSXaxYMZyA==
X-Received: by 2002:a17:907:60cc:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c55965d256cmr34405866b.42.1796756843614;
        Tue, 08 Dec 2026 11:07:23 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:23 -0800 (PST)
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
Subject: [PATCH v3 11/16] media: tegra-video: vi: Implement link_validate for video entity
Date: Tue,  8 Dec 2026 21:06:40 +0200
Message-ID: <20261208190645.69219-12-clamor95@gmail.com>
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

Add tegra_channel_link_validate() and attach it via
tegra_channel_media_ops to chan->video.entity.ops to verify that the
remote subdevice pad's active format (dimensions and media bus code)
matches the channel's configured format during media pipeline validation.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index f9bc328ff79ac..b8be1d1c4c47d 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -500,6 +500,46 @@ static int tegra_channel_s_input(struct file *file, void *priv,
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
@@ -780,6 +820,7 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 		 dev_name(vi->dev), "output", chan->portnos[0]);
 	chan->video.vfl_type = VFL_TYPE_VIDEO;
 	chan->video.vfl_dir = VFL_DIR_RX;
+	chan->video.entity.ops = &tegra_channel_media_ops;
 	chan->video.ioctl_ops = &tegra_channel_ioctl_ops;
 	chan->video.ctrl_handler = &chan->ctrl_handler;
 	chan->video.lock = &chan->video_lock;
-- 
2.53.0


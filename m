Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756852;
	b=oq6yGUmljjSuuBv/40tz4gud8sgFDp1safpqTQ50ulNn22tClK3tJUFRpHWD6/bewmK2
	 zDwBv4FUEJqvIESz+J7E2tAEf9rUjbzonqOrOdx356FyQaNNRQuk2NdeD1u6p4QUBKYLS
	 N9ioiLSM2aRAYyZF+X+TWw4lm21nzgJ0KtpDbqxnipndW+eahzUEYxSpTzqObErrOH3NT
	 h41+26UzxRgAzxvlUMDtaoXGHSojMck0bDxIxuJyJLuud5DRMwUWJxesj0+yoWSeI6E+H
	 5w22stWcLKO7rlYm7vMa3DosrtPSU2aNkAuAPVbj/CBWCzzRODdXK2RQ8kg+mAbJYWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
	b=PCt4oiaQUlbny7Io5bbm4pjydxwz4XZ4T62QqrlsnqB4jZsZOsJwCytj8zYKvvftaPTq
	 2/V6DrHEBKxM4F2tPz7HMKJljYaDiJs4HDvEj9PXHnDiKYdpVtlQp/BO8KQ/K9ZxzQMcK
	 5bGzm0K8RVYwHlmMG7h+v/YksQWjFkTlqdREWEp5olTbnPtAPiIjlRffX/x3qXVBOVP8/
	 nRFi1clpPw3iQnUE8uDNw6K78Anh2UclXHYG0dmrDw5UqGuzKeoOA2qrBoePL+aEn7VUP
	 nk6rXnhMbG9+ET1DUu0CnFjF/Rb5dsD/YNgCj2HTcRBImntFBZelfmQMqiN8lLUqA4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kU8cTxZ7;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA53360A5BFE
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA53360A5BFE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kU8cTxZ7
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so131239a12.1
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756850; x=1797361650; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
        b=kU8cTxZ7WFMnql9+xpIfxfU+NazLYQS+ly6zJwjkvF0QHUbeyRBO+h+B/fA09AdM71
         UhAWpIF4r4RALxlZ8QYx5tcSX8vqZX+/omcvY+MZoov5JufL2dXSt5C0kf77uhKJLxow
         /YWW+vIQzfG8oWNe5d6lb7QbE6gqUCOHK5/H6hMAXNj+/1iypWi2JEkI6oFjueSEqP7H
         fRQFpg+ZXKeUT8Z6OcCF7WshPvLuWRaKI9Jp45B73oxMDR0BYUqEFDZWKrITEvO6tMrH
         g6U9MZOZH32F+154DrKsoUvcAJ7zNJMBj2JnZt/Av0QMj8VbAtSqx4MsWWeONAbCiJWC
         +Vxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756850; x=1797361650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
        b=nuA1IuMNcquA3aXSiCO6FVi7BrhWZJ8+adZCOE2eyOzjJhcv5xhf4wX14WVE3UXI/j
         ltoSH8tVNhQfTOFsgkrb4ri0ppgtNg4mQpFSbLUlKYikZxZcMDfcNQCoOA9UaCT5Jwx5
         MmsVBF5NNdRjFmhecJVJH77hYy9u6NHxkIm1zqtvXST90hVRdkfqv2eQEkRGTtcojqD+
         we5ZHhJxvWP8Lrkfuf31fdQ6tyVJsMIc4iGwQbDpWC+oFBYBdDGz1NGIDG3dD9ID6KZS
         eG9aQcZ2NMAbt8BZKAGibtegKnKUlBHtQFxGg1vhh9cuBUoIiKZ4VraMYQiPWzSEQ1Bn
         r7NA==
X-Forwarded-Encrypted: i=1; AL+hErGhPyjryapRSci80fVUfYEZonRGMLrkrr4H+KvgHDCju5c8kSXjfhfiaFgbZs17ELcg2P0jEZAivQBQdotv@lists.linux.dev
X-Gm-Message-State: APuU4Z/k2dZJSDpboOHp90iwnt6T6JIHnF6VyYHQDURB9I0yQCyckZFi
	iju3K/f/icUJZJAeFAe1JF7gfK8z92JgwF0jTbNLsuSAaU2nwpiNa3Am
X-Gm-Gg: AZFdTZdpb7NXseUtrJGUSRQkBgiSVPRmw343UtGbyOkFSzk8CWJgQmsozBKukEtFHsz
	zXVqey3947t5gWdkGxWJn98fu4djJLJXiQPDQ6H5yvMfuUcLzgVMlrtTz91kR1bxeEoQwEYZRt8
	BcUcayycUqPrEw6LmP8XJA5fR666vWXEWAgnOgX/ssIoHqgyTHE+fKG5jX6uwzRiYZ9edWpSaKR
	QcD673enV+p1XHxwwDoz8mGr4A+qHrJHdw+mgAojgiPpaBVt9ovl9/ON8UC7rU0kJZvVx2modDR
	vrpzlsFVowWZTPSoyz0sRpvBugmhCdpufgt3bJu0pUQ5B6t/4WiJBPigqgXEWahJU7sLPgexZbV
	ZrHIiOoTcIe87/KE4pyUpYmdMcYoHs/9k3qJYTYXOI5sBmcB//apk7zjd/1FnEGHpXSqmtb8U8F
	rkvxRFqcEmMxjmOjupeW0ksefhhjwOXfkASX+98k4zwMUMO+Hi1x9ZQCDO2U9GUt+AUDB0vcPMj
	6fxJWOIMeBKEXeIYvLcyePNwnFMkUzZ3snKNNuKAgq5maW2fSnwehPneVTCzebrICSp+Fvuy2ay
	EJY+FVkabNtkA+xL1AH6IuwN91nf/fJeKpk1OCgUDLItdgYhS5m03ij44UXbqHXORLXMJI8ANOA
	QEPc414IasmAiDvqan54HRDgJ0pOxv/M=
X-Received: by 2002:a17:907:3d44:b0:c44:9a32:b27 with SMTP id a640c23a62f3a-c55962ce017mr31621466b.25.1796756850418;
        Tue, 08 Dec 2026 11:07:30 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:29 -0800 (PST)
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
Subject: [PATCH v3 16/16] media: tegra-video: vip: Add pad and media operations for VIP
Date: Tue,  8 Dec 2026 21:06:45 +0200
Message-ID: <20261208190645.69219-17-clamor95@gmail.com>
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

Implement pad format enumeration, format negotiation clamped to SoC
limits via vi_fmt_align(), and v4l2_subdev_link_validate() for VIP bridge
channels.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vip.c   | 105 +++++++++++++++++-
 1 file changed, 104 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
index 040776775aacc..27001a8e01ded 100644
--- a/drivers/media/platform/nvidia/tegra-video/vip.c
+++ b/drivers/media/platform/nvidia/tegra-video/vip.c
@@ -21,6 +21,14 @@
 #include "vip.h"
 #include "video.h"
 
+static const u32 tegra_vip_mbus_formats[] = {
+	/* YUV422 */
+	MEDIA_BUS_FMT_UYVY8_2X8,
+	MEDIA_BUS_FMT_VYUY8_2X8,
+	MEDIA_BUS_FMT_YUYV8_2X8,
+	MEDIA_BUS_FMT_YVYU8_2X8,
+};
+
 static inline struct tegra_vip *host1x_client_to_vip(struct host1x_client *client)
 {
 	return container_of(client, struct tegra_vip, client);
@@ -36,6 +44,80 @@ static inline struct tegra_vip *vip_channel_to_vip(struct tegra_vip_channel *cha
 	return container_of(chan, struct tegra_vip, chan);
 }
 
+static u32 tegra_vip_get_format_code(u32 code)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(tegra_vip_mbus_formats); i++)
+		if (tegra_vip_mbus_formats[i] == code)
+			break;
+
+	if (i >= ARRAY_SIZE(tegra_vip_mbus_formats))
+		i = 0;
+
+	return tegra_vip_mbus_formats[i];
+}
+
+static int tegra_vip_enum_bus_code(struct v4l2_subdev *subdev,
+				   struct v4l2_subdev_state *state,
+				   struct v4l2_subdev_mbus_code_enum *code)
+{
+	const struct v4l2_mbus_framefmt *sink_fmt;
+
+	if (code->pad == TEGRA_VIP_PAD_SINK) {
+		if (code->index >= ARRAY_SIZE(tegra_vip_mbus_formats))
+			return -EINVAL;
+
+		code->code = tegra_vip_mbus_formats[code->index];
+	} else {
+		if (code->index > 0)
+			return -EINVAL;
+
+		sink_fmt = v4l2_subdev_state_get_format(state,
+							TEGRA_VIP_PAD_SINK);
+		code->code = sink_fmt->code;
+	}
+
+	return 0;
+}
+
+static int tegra_vip_set_format(struct v4l2_subdev *subdev,
+				const struct v4l2_subdev_client_info *ci,
+				struct v4l2_subdev_state *state,
+				struct v4l2_subdev_format *format)
+{
+	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
+	struct v4l2_mbus_framefmt *mbus_fmt = &format->format;
+	struct v4l2_mbus_framefmt *sink_fmt, *src_fmt;
+	const struct v4l2_frmsize_stepwise *stepwise;
+
+	if (!chan)
+		return -EINVAL;
+
+	/* The format on the source pad always matches the sink pad */
+	if (format->pad == TEGRA_VIP_PAD_SOURCE)
+		return v4l2_subdev_get_fmt(subdev, state, format);
+
+	sink_fmt = v4l2_subdev_state_get_format(state, TEGRA_VIP_PAD_SINK);
+	src_fmt = v4l2_subdev_state_get_format(state, TEGRA_VIP_PAD_SOURCE);
+	if (!sink_fmt || !src_fmt)
+		return -EINVAL;
+
+	mbus_fmt->code = tegra_vip_get_format_code(mbus_fmt->code);
+	mbus_fmt->field = V4L2_FIELD_NONE;
+
+	stepwise = chan->vi->soc->framesize;
+	mbus_fmt->width = clamp_t(u32, mbus_fmt->width, stepwise->min_width,
+				  stepwise->max_width);
+	mbus_fmt->height = clamp_t(u32, mbus_fmt->height, stepwise->min_height,
+				   stepwise->max_height);
+
+	*sink_fmt = *mbus_fmt;
+	*src_fmt = *mbus_fmt;
+
+	return 0;
+}
+
 /* Find the previous subdev in the pipeline (i.e. the one connected to our sink pad) */
 static struct v4l2_subdev *tegra_vip_channel_get_prev_subdev(struct tegra_vip_channel *chan)
 {
@@ -104,8 +186,19 @@ static const struct v4l2_subdev_video_ops tegra_vip_video_ops = {
 	.s_stream = tegra_vip_s_stream,
 };
 
+static const struct v4l2_subdev_pad_ops tegra_vip_pad_ops = {
+	.enum_mbus_code = tegra_vip_enum_bus_code,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = tegra_vip_set_format,
+};
+
 static const struct v4l2_subdev_ops tegra_vip_ops = {
-	.video  = &tegra_vip_video_ops,
+	.video = &tegra_vip_video_ops,
+	.pad = &tegra_vip_pad_ops,
+};
+
+static const struct media_entity_operations tegra_vip_media_ops = {
+	.link_validate = v4l2_subdev_link_validate,
 };
 
 static int tegra_vip_channel_of_parse(struct tegra_vip *vip)
@@ -165,12 +258,21 @@ static int tegra_vip_channel_init(struct tegra_vip *vip)
 	v4l2_set_subdevdata(subdev, &vip->chan);
 	subdev->fwnode = of_fwnode_handle(vip->chan.of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->entity.ops = &tegra_vip_media_ops;
 	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	err = media_entity_pads_init(&subdev->entity, TEGRA_VIP_PADS_NUM, vip->chan.pads);
 	if (err)
 		return dev_err_probe(vip->dev, err, "failed to initialize media entity\n");
 
+	err = v4l2_subdev_init_finalize(subdev);
+	if (err < 0) {
+		subdev->dev = NULL;
+		media_entity_cleanup(&subdev->entity);
+		return dev_err_probe(vip->dev, err,
+				     "failed to initialize subdev state\n");
+	}
+
 	err = v4l2_async_register_subdev(subdev);
 	if (err) {
 		dev_err_probe(vip->dev, err, "failed to register subdev\n");
@@ -210,6 +312,7 @@ static int tegra_vip_exit(struct host1x_client *client)
 	struct v4l2_subdev *subdev = &vip->chan.subdev;
 
 	v4l2_async_unregister_subdev(subdev);
+	v4l2_subdev_cleanup(subdev);
 	media_entity_cleanup(&subdev->entity);
 	of_node_put(vip->chan.of_node);
 
-- 
2.53.0


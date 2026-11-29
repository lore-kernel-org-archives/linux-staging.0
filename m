Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975685;
	b=fO+M/ZM8rvXnLk8ZzIEe+9c0jXtiXhVJkZgNDcN/hpoFxKPJYj2WhY273UFM5CX53w6g
	 GdxAihTKAOBXvEyvMs1nkTPUQVddBYuXF2/z0xyiK8EhdiIKeUVFdiCbVs1VDpn2/fX4I
	 cK0s6BJAZr9PeNTo4zswEUVAmyzfYOJE66dXipikqin55TC0FVvXjLD0GJ2k0Pkc4fGM5
	 kseRb5jsSZjyl+TQ4ctjKKFzfe3YbuJi+XnXxD8zwCwjmTAxqyfeO+BFVa/gV7tsGrlGb
	 sTnVLP78onuQIm2t1gF/q9p2H6DCTvAAyziWFBT753bCGDj+4ahG8rPqtrugSBDncNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=21RloQyJvK9knoy5dXiGtJ949zeYqMsI7IegdogFVhI=;
	b=IKXtMd4CHSrOCu9FojXuIEy2lIjteZX2qsbPC9hN/TiIg7lpGhbntOHqcA3ioVO5GJSC
	 hZxD+iZnGK2JUIVDjm+kntyr3EaOYJOsLQpMdegsCWJDzDeeyTWlusYW7E4wMq701aLQR
	 ylvY7rCClYGhGzG960X6Y/0DyCOeMSUr50hFYGHqQ5ney+unYAvyvGNkyXW5e472fsMHx
	 bK/mRFRpmRDcTctLO7YRoC8UP0OLogxwQ455aTnWeYzdA95i6bPXH8Zg8ryIA+tjmJSho
	 cuZ9B2RupKp3BDbXn+0esucEtf6FuP3j7SgRfQpaDrxkalHB0xhMK/Gc2E86xP6hGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmIW35f4;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97297606A68D
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97297606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmIW35f4
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51bf011392so504569866b.3
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975684; x=1796580484; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21RloQyJvK9knoy5dXiGtJ949zeYqMsI7IegdogFVhI=;
        b=AmIW35f4XkGd4pbkkSR+aEdajx8IFX0xn5Lullkk0wc79GfTKwPR+IvY3UiNX1TYFI
         Srji0KLTUQJhRoHWM7IFv4J1oDlPcBT6T+b4+gbbrvO0g//W/Y4DHyD6mn7J93pphj9U
         CFO5pQeR1y8NojdZjR9PQHYEXDmDFdvQD5oF1jqjz9x0BM1GYyu3dRMM9ej+F9YmZmc3
         lo9BLJU7mdqwwkwfkTOO8AO5SYecpD2pKWXtqipkA37xjXu8ZBpAvzOF4XOdB9Mvm0km
         qDx9WwezknTiVxILb0144XiZG8ySf1TagOagytxLoVj2nbWQ4OxsS+ZyKzNmFYi/Li9o
         cgaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975684; x=1796580484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=21RloQyJvK9knoy5dXiGtJ949zeYqMsI7IegdogFVhI=;
        b=t4Aa4U7lB80h5MG9PAWMznABVdcy0KDzqqV/d8XiBPEltL0RYSYJImmUqm8CzbH2/n
         Yi2sl27RgYNJSFZ0uUuKZiUKWR+WP72gl/140S+MbOefLbBPu22y5pwBdUhi53o4PfVt
         5sA/G742qo8+yGtq3VptmE0r4NEUsUtwkMSpROIVuB65ylAa4FDzCKsAZpuM+2fgwkx3
         Mh8YLuH92LtCEXrHLJZSZpT9FSksScl7reeVmIQNCJKPhQepoashPYaGlZEP+E4lTDhV
         oEFR6qbrNtlXzYIsOyqtgbAVlL6dSXXbTpIEkRXyab4ei1BzT7KWYWzUtlRlRvmWTfrW
         HXhA==
X-Forwarded-Encrypted: i=1; AL+hErFmo1wqgdw9uxEaToGokYU3P4GT+pNFmFbr+XSoRo/EfQjZ81WFwp+S2hQZUJk/5mjNPY4dm1XGtBfGHmbW@lists.linux.dev
X-Gm-Message-State: APuU4Z+nMDY51Qk8IwKyktuqdOffnzRUr/XPVe+Hr3sCq+EHiaWTR+5j
	HIPXOvDlaLvdmots6aT767CXZuDIp6pjTx2uR8ZkpQrBHe4+yb/q4sgO
X-Gm-Gg: AZFdTZffjCNjRhV3vfnlLgDsZGPLE9g/EsEqKoi6epAW5YNwbZ779nFUaNF6CJfFiP1
	RJwMTrCQw/1gE+17THXhliITLacjcHCr9aQVnklTTEHn3yu832jj0XkfuPAgjuP0luZtYUbjczb
	9XJPwByv3DT4/9bxKBH+9ePyvEHFwJ2GzuDPnpebKItCBQEUsg13ONmyoqgEQNgnqUeCRRyQxEz
	J0TnJZlZPjwQJ/k6APkzrdp5UAQszyMFEzim8dNGuF793CX157Woh47GRaRN/vnCS5EPjDC8RLR
	ejmO5Q5L7jvsvqW4g0QBko9+byKzzY70Y4MSy66azaQwi4Kh9tVmJ6aRHQ/DkMkNtnAlpLfx3O6
	v9+WuoWzZpXIyoNsLFveTS1iYhFSDYAoBv+rAF+1mOqxC9vKn0WKZruqrkD8wM0b0psdqYercjc
	SC9jZyRt0pO4fcNB2TmDe6/Yga023sAp4u9JevsqGHvGQ6Npm7YKLU8OpvcQ7nOlz6d9QtxKlpB
	IJK02Ys7vILasbypvID2bCdhCNf49GFwiOzzBaIfWHmCIURXJcFOITr+BtsVh0z5Z334iBooMTg
	WoFLKqEbVlWiwme/WctPWKpFrlEz4QvF2R/QZQ6YWGEqbYjTC4M4Q76psYxVsSOSXMAsDEYxFVX
	RMm0WNGN42ooz6BaJOjYZHUn9VibE4bc=
X-Received: by 2002:a17:906:7ad7:b0:c51:3b2f:ff13 with SMTP id a640c23a62f3a-c513b30058dmr1720967966b.6.1795975683935;
        Sun, 29 Nov 2026 10:08:03 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:08:03 -0800 (PST)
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
Subject: [PATCH v2 14/15] media: tegra-video: csi: Add pad and media operations for own CSI channels
Date: Sun, 29 Nov 2026 20:07:21 +0200
Message-ID: <20261129180722.142186-15-clamor95@gmail.com>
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

Implement pad format enumeration, format negotiation clamped to SoC
limits via vi_fmt_align(), subdevice state initialization across sink and
source pads, and v4l2_subdev_link_validate() for CSI bridge channels
when TPG mode is disabled.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 149 +++++++++++++++++-
 1 file changed, 147 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index 81fb1e3ce5396..f15a956c48201 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -323,6 +323,133 @@ void tegra_csi_calc_settle_time(struct tegra_csi_channel *csi_chan,
 				   / (2 * pix_clk_mhz) - 5000) / 1000;
 }
 
+/*
+ * Proper CSI configuration
+ */
+
+enum tegra_csi_bridge_pad {
+	TEGRA_CSI_PAD_SINK = 0,
+	TEGRA_CSI_PAD_SOURCE = 1,
+	TEGRA_CSI_NUM_PADS,
+};
+
+static const u32 tegra_csi_mbus_formats[] = {
+	/* RAW 8 */
+	MEDIA_BUS_FMT_SGBRG8_1X8,
+	MEDIA_BUS_FMT_SBGGR8_1X8,
+	MEDIA_BUS_FMT_SRGGB8_1X8,
+	MEDIA_BUS_FMT_SGRBG8_1X8,
+	/* RAW 10 */
+	MEDIA_BUS_FMT_SGBRG10_1X10,
+	MEDIA_BUS_FMT_SBGGR10_1X10,
+	MEDIA_BUS_FMT_SRGGB10_1X10,
+	MEDIA_BUS_FMT_SGRBG10_1X10,
+	/* RAW 12 */
+	MEDIA_BUS_FMT_SGBRG12_1X12,
+	MEDIA_BUS_FMT_SBGGR12_1X12,
+	MEDIA_BUS_FMT_SRGGB12_1X12,
+	MEDIA_BUS_FMT_SGRBG12_1X12,
+	/* RGB888 */
+	MEDIA_BUS_FMT_RGB888_1X24,
+	MEDIA_BUS_FMT_RGB888_1X32_PADHI,
+	/* YUV422 */
+	MEDIA_BUS_FMT_UYVY8_1X16,
+	MEDIA_BUS_FMT_VYUY8_1X16,
+	MEDIA_BUS_FMT_YUYV8_1X16,
+	MEDIA_BUS_FMT_YVYU8_1X16,
+};
+
+static u32 tegra_csi_get_format_code(u32 code)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(tegra_csi_mbus_formats); i++)
+		if (tegra_csi_mbus_formats[i] == code)
+			break;
+
+	if (i >= ARRAY_SIZE(tegra_csi_mbus_formats))
+		return MEDIA_BUS_FMT_SRGGB10_1X10;
+
+	return tegra_csi_mbus_formats[i];
+}
+
+/*
+ * V4L2 Subdevice Operations
+ */
+static int tegra_csi_enum_bus_code(struct v4l2_subdev *subdev,
+				   struct v4l2_subdev_state *state,
+				   struct v4l2_subdev_mbus_code_enum *code)
+{
+	const struct v4l2_mbus_framefmt *sink_fmt;
+
+	if (code->pad == TEGRA_CSI_PAD_SINK) {
+		if (code->index >= ARRAY_SIZE(tegra_csi_mbus_formats))
+			return -EINVAL;
+
+		code->code = tegra_csi_mbus_formats[code->index];
+	} else {
+		if (code->index > 0)
+			return -EINVAL;
+
+		sink_fmt = v4l2_subdev_state_get_format(state,
+							TEGRA_CSI_PAD_SINK);
+		code->code = sink_fmt->code;
+	}
+
+	return 0;
+}
+
+static int tegra_csi_set_format(struct v4l2_subdev *subdev,
+				const struct v4l2_subdev_client_info *ci,
+				struct v4l2_subdev_state *state,
+				struct v4l2_subdev_format *format)
+{
+	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
+	struct v4l2_mbus_framefmt *mbus_fmt = &format->format;
+	struct v4l2_mbus_framefmt *sink_fmt, *src_fmt;
+	struct tegra_vi *vi = chan->vi;
+	const struct v4l2_frmsize_stepwise *stepwise = vi->soc->framesize;
+
+	/* The format on the source pad always matches the sink pad */
+	if (format->pad == TEGRA_CSI_PAD_SOURCE)
+		return v4l2_subdev_get_fmt(subdev, state, format);
+
+	sink_fmt = v4l2_subdev_state_get_format(state, TEGRA_CSI_PAD_SINK);
+	src_fmt = v4l2_subdev_state_get_format(state, TEGRA_CSI_PAD_SOURCE);
+	if (!sink_fmt || !src_fmt)
+		return -EINVAL;
+
+	mbus_fmt->code = tegra_csi_get_format_code(mbus_fmt->code);
+	mbus_fmt->field = V4L2_FIELD_NONE;
+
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
+static int tegra_csi_init_state(struct v4l2_subdev *subdev,
+				struct v4l2_subdev_state *state)
+{
+	struct tegra_csi_channel *chan = to_csi_chan(subdev);
+	struct v4l2_mbus_framefmt *fmt[TEGRA_CSI_NUM_PADS];
+
+	for (int i = 0; i < chan->numpads; i++) {
+		fmt[i] = v4l2_subdev_state_get_format(state, i);
+		if (!fmt[i])
+			continue;
+
+		*fmt[i] = chan->format;
+	}
+
+	return 0;
+}
+
 static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 {
 	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
@@ -484,6 +611,12 @@ static const struct v4l2_subdev_pad_ops tegra_csi_tpg_pad_ops = {
 	.set_frame_interval = tegra_csi_tpg_set_frame_interval,
 };
 
+static const struct v4l2_subdev_pad_ops tegra_csi_pad_ops = {
+	.enum_mbus_code = tegra_csi_enum_bus_code,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = tegra_csi_set_format,
+};
+
 static const struct v4l2_subdev_ops tegra_csi_tpg_ops = {
 	.video = &tegra_csi_video_ops,
 	.pad = &tegra_csi_tpg_pad_ops,
@@ -491,12 +624,21 @@ static const struct v4l2_subdev_ops tegra_csi_tpg_ops = {
 
 static const struct v4l2_subdev_ops tegra_csi_ops = {
 	.video = &tegra_csi_video_ops,
+	.pad = &tegra_csi_pad_ops,
 };
 
 static const struct v4l2_subdev_internal_ops tegra_csi_tpg_internal_ops = {
 	.init_state = tegra_csi_tpg_init_state,
 };
 
+static const struct v4l2_subdev_internal_ops tegra_csi_internal_ops = {
+	.init_state = tegra_csi_init_state,
+};
+
+static const struct media_entity_operations tegra_csi_media_ops = {
+	.link_validate = v4l2_subdev_link_validate,
+};
+
 struct v4l2_subdev *tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel *chan)
 {
 	struct media_pad *pad;
@@ -546,8 +688,8 @@ static int tegra_csi_channel_alloc(struct tegra_csi *csi,
 	chan->of_node = of_node_get(node);
 	chan->numpads = num_pads;
 	if (num_pads & 0x2) {
-		chan->pads[0].flags = MEDIA_PAD_FL_SINK;
-		chan->pads[1].flags = MEDIA_PAD_FL_SOURCE;
+		chan->pads[TEGRA_CSI_PAD_SINK].flags = MEDIA_PAD_FL_SINK;
+		chan->pads[TEGRA_CSI_PAD_SOURCE].flags = MEDIA_PAD_FL_SOURCE;
 	} else {
 		chan->pads[0].flags = MEDIA_PAD_FL_SOURCE;
 	}
@@ -678,6 +820,8 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 		snprintf(subdev->name, sizeof(subdev->name), "%s-%d", "tpg",
 			 chan->csi_port_nums[0]);
 	} else {
+		v4l2_subdev_init(subdev, &tegra_csi_ops);
+		subdev->internal_ops = &tegra_csi_internal_ops;
 		snprintf(subdev->name, sizeof(subdev->name), "%s",
 			 kbasename(chan->of_node->full_name));
 	}
@@ -686,6 +830,7 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->entity.ops = &tegra_csi_media_ops;
 	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	/* initialize media entity pads */
-- 
2.53.0


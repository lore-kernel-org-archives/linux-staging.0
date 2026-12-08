Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756848;
	b=SbY/OIUMW/yeRbhamHQ7XHtQ7rwqqifrYEhZoFMM1fXx3+fFfIjhuk3fHClRgCd0hO3B
	 OttjaNUlYd4EBeXJQBHaUvmCUl4wqVfAI0fjMIjGqBk6qVYbkamigyml/zV+VAriLbECM
	 41jVyeBVQ08SEgwHRkiqnR14OKjpV542iXmNNhiF1lqxt6RzephLvNCASKr8YTFCV8IHk
	 nASxDPhRrsjcEieggi7WWpjiwl7nnMx9TTG+kdVzpsMNCNYIFd7kNqQCGQqsBMoDKmHlF
	 8/sRQ6awdR2PsxDGMDDdVrnRhyRqyGRevsU/LqXT1NptLaqBXXOwWkczIVKsHY0/nrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Edbc8B3wamoMxKH1bE85SuwpDixjKkS60olIIwx3sns=;
	b=bahilLsk/4XOZZbVhwL5GHmd+iePqk+6szvt2qTf3IV3/8W+neT3tYHCKwHq0hXBFIBZ
	 J24pYVehsj3/niMW3MH2t0/F5Vjg+oAoW+vy3R2HX4W/YQfAzI3RnKVpntaKJczddEQuD
	 xMKc4TODIxajJXcqpwRG/wI6A7DNf20f7V363D5I2VEXJe45CYrWdi9Fkvp3SZbouNeJy
	 v87WSuM4AeuvpIFLcbMAKlIfOAGo0Wm++rhYqxWVb/JiJZHXn5xciwgywFtoqF7/8Bc6T
	 RRT3hGovf1zMtnq5WC1TPq1k/MnTuLGKCAzbKu7asBYyZ6MSjBABTdgc+7DGq+xjarw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m74EzEcr;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7A060A3832
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7A060A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m74EzEcr
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so9355366b.1
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756846; x=1797361646; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Edbc8B3wamoMxKH1bE85SuwpDixjKkS60olIIwx3sns=;
        b=m74EzEcrJbzadNPs6VCo0IiJKDSxMzvX1uPykrU2PT43l7V4lDoi4NST7TDRsBf88L
         WS2zBK+GthfdM7gWRwndrtWbxmeQZggQKhL/FqfKM0AGYJ3NSQ3xMpL828b6RHCCibfA
         GLaZYPbOFRcfYmH7DDyVL/17SzSI/Lwnw0q5R3AQKz69xsMvgF+/5iwB3Mau/Kvy1l69
         ypdRbFOe4zzD1ufL034Tjlv+mjPmvhsq0O9iarEsC79Tghn2ddqfKA2Ymtjvy/fO2I7O
         PQOLbaCd+jU0tDuivmqXtLjy5wUARZxhoYUPMWWB5zMTa9nYCAmdwauBwSpcQR2QdrAq
         AFUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756846; x=1797361646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Edbc8B3wamoMxKH1bE85SuwpDixjKkS60olIIwx3sns=;
        b=zAnUbEzinnVxDqyGNTGgBpgnRT7SWkUONt/GSkG8ocs08Tj65uUJIC1+aJSaefH7/2
         tbl+4CmfGtGQQcob61ay8MT/whL16daqg4NLiq9vWaUqGGr08hwjqvI2svd722o1yucD
         4evi/G3LS6ayZA+M3z1uJ0KTSGDXgQZ1WUeJ1Mkmpn3mxdN9UHKkCaWTnkTYwKQMhtL5
         EdIsZ9e8aK0GiePSD4bq6dSPtLbLRL7a+AX3ICSIEv6Ic1ba+1RBtrVUP3+jURXqOaDe
         4njUMdpzWFmAZll0ooFqp09tKVRb/EUbYzi17lI7M4bLH7K9MiDSYg5HRJ6q78LtUXjp
         Z3Pg==
X-Forwarded-Encrypted: i=1; AL+hErEIit2u3CumdS9Dh5RuwjiIQHg+dSyWNrv/fm+ecZhtYkh4xwd6QoQge+rLwpEAGZiwBx3dbYT+VqY8lmmq@lists.linux.dev
X-Gm-Message-State: APuU4Z+gH+GkncAz3yLc9Z70inj5JPf+80eETdTqdNxLuEOZ9AHBuM1s
	lgj7lKfxBCkCIeWU9YGLEJ3W7ifrXuSAqnSIEZsG8CbCbIL/oFKX7XRX
X-Gm-Gg: AZFdTZczIcBScywqgktmHv1upY1sc5qfTeF42DI6Zs22+xRqBEs0rshhiYIaz4Tvsit
	qZeeSFM9obQ10Mnn8w92/pkiyZ7Ggqoe9nmdU8/tb1jkW/QLfuJAuYCfJ5WMKAOKLAzwyBqLI/E
	WDmoJ8Q29M4XI1UTy/Q2PZGEMPos7ZN0bsWbGqExwhcg7w7PFEdLFPpbv7S+bPqLDD46qwW7KqX
	h1savrGLDlZE9YxBsXWnbpkI/4LBhSFwM0OHCAYfJz9PIQGAlKCSVTwCF2/+XZQNEdHePUjEDVt
	m/6tz/SP+pyuBghWNIKopjn+sTdkOAWV6bJruBAro/fRkuOQdfEXBGPxQ5c8zc1pjHXdeUIEKFl
	KEzMb7YYHh4Hp4nmdYJuTX5x+cAh2/m7F3X/WEC83d/FccuaROKN+Ju5gd4Nt8V90QWg2BK/f4G
	GB6n/NTEtlzIYk3s40ehjLso7mAxwt5E2s5VSQoumSPLfKxHO0QH42PvJJK832aqAIt+4H1Z145
	V2R4pteG73q/BLy9BOISzeZLL7yzB1Mw+KtxZmT3Tr9c2el4176TwhAlVuF8e27l3kHUKUqnC/G
	94Omnruyg3S99I4ss7GuOd0JO66M2MU5Q0/07I7UyI/MP2r4TOWlaxfU1xoMPmC62M+Tb4dmfZ4
	/GU4GxC45j6POMGLy2yecX045lmHRxj0=
X-Received: by 2002:a17:907:3e0d:b0:c50:d92b:6f40 with SMTP id a640c23a62f3a-c55960acd73mr41639666b.20.1796756846305;
        Tue, 08 Dec 2026 11:07:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:25 -0800 (PST)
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
Subject: [PATCH v3 13/16] media: tegra-video: Remove remote source subdev helper
Date: Tue,  8 Dec 2026 21:06:42 +0200
Message-ID: <20261208190645.69219-14-clamor95@gmail.com>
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

Look up the remote source subdevice directly via
media_entity_remote_source_pad_unique() in csi_get_pixel_rate(),
tegra_csi_enable_stream(), and tegra_csi_disable_stream(), allowing
tegra_channel_get_remote_source_subdev() and its subdev hostdata setup in
VI to be removed.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 38 +++++++++++++------
 .../media/platform/nvidia/tegra-video/vi.c    | 30 ---------------
 .../media/platform/nvidia/tegra-video/vi.h    |  2 -
 3 files changed, 27 insertions(+), 43 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index add526de536f9..e67f57d41c7d8 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -282,12 +282,18 @@ static int csi_init_state(struct v4l2_subdev *sd,
 
 static unsigned int csi_get_pixel_rate(struct tegra_csi_channel *csi_chan)
 {
-	struct tegra_vi_channel *chan;
+	struct v4l2_subdev *subdev = &csi_chan->subdev;
 	struct v4l2_subdev *src_subdev;
 	struct v4l2_ctrl *ctrl;
+	struct media_pad *pad;
+
+	pad = media_entity_remote_source_pad_unique(&subdev->entity);
+	if (IS_ERR(pad) || !is_media_entity_v4l2_subdev(pad->entity)) {
+		dev_err(csi_chan->csi->dev, "failed to get source entity\n");
+		return 0;
+	}
 
-	chan = v4l2_get_subdev_hostdata(&csi_chan->subdev);
-	src_subdev = tegra_channel_get_remote_source_subdev(chan);
+	src_subdev = media_entity_to_v4l2_subdev(pad->entity);
 	ctrl = v4l2_ctrl_find(src_subdev->ctrl_handler, V4L2_CID_PIXEL_RATE);
 	if (ctrl)
 		return v4l2_ctrl_g_ctrl_int64(ctrl);
@@ -383,6 +389,8 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 
 	if (csi_chan->mipi) {
 		struct v4l2_subdev *src_subdev;
+		struct media_pad *pad;
+
 		/*
 		 * TRM has incorrectly documented to wait for done status from
 		 * calibration logic after CSI interface power on.
@@ -392,9 +400,14 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 		 * CSI subdev stream-on triggers start of MIPI pads calibration.
 		 * Wait for calibration to finish here after sensor subdev stream-on.
 		 */
-		src_subdev = tegra_channel_get_remote_source_subdev(chan);
-		ret = v4l2_subdev_call(src_subdev, video, s_stream, true);
+		pad = media_entity_remote_source_pad_unique(&subdev->entity);
+		if (IS_ERR(pad) || !is_media_entity_v4l2_subdev(pad->entity)) {
+			ret = -ENODEV;
+			goto disable_csi_stream;
+		}
 
+		src_subdev = media_entity_to_v4l2_subdev(pad->entity);
+		ret = v4l2_subdev_call(src_subdev, video, s_stream, true);
 		if (ret < 0 && ret != -ENOIOCTLCMD)
 			goto disable_csi_stream;
 
@@ -425,7 +438,6 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 
 static int tegra_csi_disable_stream(struct v4l2_subdev *subdev)
 {
-	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 	struct tegra_csi *csi = csi_chan->csi;
 	int err;
@@ -436,11 +448,15 @@ static int tegra_csi_disable_stream(struct v4l2_subdev *subdev)
 	 */
 	if (csi_chan->mipi) {
 		struct v4l2_subdev *src_subdev;
-
-		src_subdev = tegra_channel_get_remote_source_subdev(chan);
-		err = v4l2_subdev_call(src_subdev, video, s_stream, false);
-		if (err < 0 && err != -ENOIOCTLCMD)
-			dev_err_probe(csi->dev, err, "source subdev stream off failed\n");
+		struct media_pad *pad;
+
+		pad = media_entity_remote_source_pad_unique(&subdev->entity);
+		if (pad && is_media_entity_v4l2_subdev(pad->entity)) {
+			src_subdev = media_entity_to_v4l2_subdev(pad->entity);
+			err = v4l2_subdev_call(src_subdev, video, s_stream, false);
+			if (err < 0 && err != -ENOIOCTLCMD)
+				dev_err(csi->dev, "source subdev stream off failed: %d\n", err);
+		}
 	}
 
 	csi->ops->csi_stop_streaming(csi_chan);
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b8be1d1c4c47d..d18765189f493 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -181,33 +181,6 @@ tegra_channel_get_remote_bridge_subdev(struct tegra_vi_channel *chan)
 	return media_entity_to_v4l2_subdev(pad->entity);
 }
 
-/*
- * Walk up the chain until the initial source (e.g. image sensor)
- */
-struct v4l2_subdev *
-tegra_channel_get_remote_source_subdev(struct tegra_vi_channel *chan)
-{
-	struct media_pad *pad;
-	struct v4l2_subdev *subdev;
-	struct media_entity *entity;
-
-	subdev = tegra_channel_get_remote_bridge_subdev(chan);
-	if (!subdev)
-		return NULL;
-
-	pad = &subdev->entity.pads[0];
-	while (!(pad->flags & MEDIA_PAD_FL_SOURCE)) {
-		pad = media_pad_remote_pad_first(pad);
-		if (!pad || !is_media_entity_v4l2_subdev(pad->entity))
-			break;
-		entity = pad->entity;
-		pad = &entity->pads[0];
-		subdev = media_entity_to_v4l2_subdev(entity);
-	}
-
-	return subdev;
-}
-
 static int tegra_channel_enable_stream(struct tegra_vi_channel *chan)
 {
 	struct v4l2_subdev *subdev;
@@ -1301,9 +1274,6 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 
 	v4l2_set_subdev_hostdata(subdev, chan);
 
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	v4l2_set_subdev_hostdata(subdev, chan);
-
 	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
 	if (ret) {
 		dev_err(vi->dev, "failed to register subdev nodes\n");
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
index 8788a88b9528f..0e2a32ecef7df 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.h
+++ b/drivers/media/platform/nvidia/tegra-video/vi.h
@@ -303,8 +303,6 @@ extern const struct tegra_vi_soc tegra210_vi_soc;
 
 struct v4l2_subdev *
 tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel *chan);
-struct v4l2_subdev *
-tegra_channel_get_remote_source_subdev(struct tegra_vi_channel *chan);
 int tegra_channel_set_stream(struct tegra_vi_channel *chan, bool on);
 void tegra_channel_release_buffers(struct tegra_vi_channel *chan,
 				   enum vb2_buffer_state state);
-- 
2.53.0


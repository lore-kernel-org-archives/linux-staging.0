Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975682;
	b=VnYWroh9ADg9SGOi+U/ovlBoIMkaQvLp2D321vR5+YNzacCgRIuTSR4z4RQCchy7+ZwT
	 rrb+nQdONUOzGvxpZID5/Q0RYeueXDTpzEkzndUXBwIlWkZZ2uxk06ilPu0glDsEWnb3W
	 84r5nlQQGFfUCOaZ+5H/JFdwoeqeLj03LW4Ct4Y3QQzoR8CRLlP9AJTe0bNFtPRZbj7g+
	 qtA3BXRWLS/ZsW85oRVJZUcjRj7bfzF3Lq5BHCMjCoFgisfDB8buiIS/RA6kq76jUBXFS
	 Lpe9yi9+OJP3Y7Ui7yLl+gUuSihX0kRSwh8WfIuN9bt8+D7bIyAgGL0UiwRd5jaPEqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RA48dTDHVI9bHRqRD3KcQC9oXBMus0z1Ne0VR0wJ9Uk=;
	b=LEP+edi0peOlXcB2VBEFET8EtMxH98+WasRPh1eFqijfFPHUEdWy/EJPmDorJ3b1fLao
	 RLSP3E5UH4yiSw0xnb7RtfnCQkPjcLE084oymj1lZ84esNYv3KLq+kOGOou+nufvu0+wu
	 hFly65KoPFh9pC0DpZRSZxdEE/LsoadwRYCPhN2o2XyZ1hx1ptlKMc7V0SmTBJ/yzN3wk
	 zyQNUq6CgJaGOFJ998E2ANIBFPaYI1HcvFbalbfEYkdTzpfBdFlqdrpNJPtwfeIPCzfIR
	 WE1mn01s0RozOHzg0GRm9KzBym4GtP+0jm5cbXT2ptRzYLD0IkGXzDFxzPVNXG3ya8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O6hRzvXX;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46A7606A682
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46A7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O6hRzvXX
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51d158acc6so377131766b.0
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975680; x=1796580480; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RA48dTDHVI9bHRqRD3KcQC9oXBMus0z1Ne0VR0wJ9Uk=;
        b=O6hRzvXXeVQCsDaPn9Y6DGlGhHEXdlszjk7MOw8CdBg8jHfDUMLnQmAopR2qR2CngL
         zBLU2Xp14KnIo/D6pFiNrEXG5mPKiqF/oF+npzXb3HvJe8gcapqaXnoBVPbQuFNNj5k/
         OwXnpgIK+m3vkQYPN1VGviaOClCkSOL6KB+OyyLTduBTh4xazrZcSMud7gqL8dP8sOig
         foIriYmq/jKtD856hk1dZKHVq4E2mjyKWWIDFq5CIOC/YqsdmO3RT7R/2JZ4+2ZWaKra
         9LLBlJgRJuHQE6rmSo+JHH8Tk0qqMGcOVolzf6L6rQkYYRe4GoNsjse6elmwhnOwh5Ly
         C0wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975680; x=1796580480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RA48dTDHVI9bHRqRD3KcQC9oXBMus0z1Ne0VR0wJ9Uk=;
        b=zEmiFjFbLGcZJsn9tU8ZGObbbBYfJAoLq3MV0jK7Q4gHu2YFvnst+DepnOi6JWWyH6
         s/CZ06BH3OgzOeD18TD6XVzMeJga4NrP0uRKNqZfWzJMerdcvqsby+SMcPJzPiKiNFoo
         TwBWfReh+/uk14CCW3SMZnHD2wTneAioG6/EQp10KGYQLvUvowl+D54ZG2yKLqWbluQ1
         ybGpcsO7kkYaC2gByvK2xpXxlFZhu2Wnyhbs+MKS5UMWDigh5UjeGOZjb0Pi/W8r59KW
         JYzTwhfhw/Pi9J+a4WK1XQz77QnLyK2Kr9bRbKygY+unt1xNe7QsDa3gj98C43BeSfd3
         7F3w==
X-Forwarded-Encrypted: i=1; AL+hErG8OR451dpw32bYlmE753sEgPSmSVTyzURdUzmD+RwND/JGgyddkAIyaboYiI4MugE3WHtlFxzzEydHoqlX@lists.linux.dev
X-Gm-Message-State: APuU4Z+Fnj8H8TTKLQO0GvYF/vtCOKOsIj+zpZFy+eI4Ciqa0zKioxHy
	wRZOXnT9kBINjFbrOJhhF7N3gf5GYvMx/0EUeWrnEnSRjs/RVxk+UwBs
X-Gm-Gg: AZFdTZeOwjRJrv89v18XM5D5T/c1NJu4H0unJCGwtWzCpFNPYnaRh9GlQRWWs1Xw3Ee
	k04WncJqxktsxUCe942IlffKrP30cpsIkRrWJKI4paiyJmwqmzGCUsS1lwVU7Nrbmu2Q2alAVFk
	8pNSGuXCONyKipNMXw3+KuQOP8MjPLa4n0U6Iq0IpmZpHDlRLZnnE7bgHSdhPXbHJMVGGMaK1Qk
	ncc0exuFFsi2Szfz9SO3a3gk3vbJ9ImFwQj5VXIL4I1xFLeUi8DGfGrOciutzsjRqzR2GP4DsAi
	QriB0FC5Rn9dztyxwm9/OE3/vgh0g/xn4LcwFTt2/KUgUXHMFb0X4lGbudUDbX25LVrb3Icw1gs
	ve54CLGePoNHHtQWk/eGHjFQ3JP8EAzJs4irTvQ1uHMdENx92CT6ZVe/TEc7m9nnJM85DpmuJIA
	9PvSd/Rpq3RKwFBSzIHHi9CmwACMPeho/7Hi2Yh35g2hZ3mAXMQSvpbKs0+18JOlXDaHYezJ2Kw
	HVd62T6aCfaHZpvT/DvaTaQ3bBgf8J5vtmjW/oCZKpwz891hicSoTGlWZPLusVwJXKY+bIyoNwV
	4Q37EfmBO7gsfgHjNDRcLbKtsKK6y6q0uRurqbc3fVP/RFUgHLAcGfnim+e/l/lCXh5qMv3hMR/
	i5Ebg0y1gfw==
X-Received: by 2002:a17:906:2a17:b0:c50:f28a:8407 with SMTP id a640c23a62f3a-c513aac6733mr2135981866b.42.1795975680109;
        Sun, 29 Nov 2026 10:08:00 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:59 -0800 (PST)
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
Subject: [PATCH v2 12/15] media: tegra-video: Remove remote source subdev helper
Date: Sun, 29 Nov 2026 20:07:19 +0200
Message-ID: <20261129180722.142186-13-clamor95@gmail.com>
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

Look up the remote source subdevice directly via
media_entity_remote_source_pad_unique() in csi_get_pixel_rate(),
tegra_csi_enable_stream(), and tegra_csi_disable_stream(), allowing
tegra_channel_get_remote_source_subdev() and its subdev hostdata setup in
VI to be removed.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 31 ++++++++++++++-----
 .../media/platform/nvidia/tegra-video/vi.c    | 30 ------------------
 .../media/platform/nvidia/tegra-video/vi.h    |  2 --
 3 files changed, 23 insertions(+), 40 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index add526de536f9..30c547d57c479 100644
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
 
-	chan = v4l2_get_subdev_hostdata(&csi_chan->subdev);
-	src_subdev = tegra_channel_get_remote_source_subdev(chan);
+	pad = media_entity_remote_source_pad_unique(&subdev->entity);
+	if (IS_ERR(pad) || !is_media_entity_v4l2_subdev(pad->entity)) {
+		dev_err(csi_chan->csi->dev, "failed to get source entity\n");
+		return 0;
+	}
+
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
@@ -392,9 +400,12 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 		 * CSI subdev stream-on triggers start of MIPI pads calibration.
 		 * Wait for calibration to finish here after sensor subdev stream-on.
 		 */
-		src_subdev = tegra_channel_get_remote_source_subdev(chan);
-		ret = v4l2_subdev_call(src_subdev, video, s_stream, true);
+		pad = media_entity_remote_source_pad_unique(&subdev->entity);
+		if (IS_ERR(pad) || !is_media_entity_v4l2_subdev(pad->entity))
+			goto disable_csi_stream;
 
+		src_subdev = media_entity_to_v4l2_subdev(pad->entity);
+		ret = v4l2_subdev_call(src_subdev, video, s_stream, true);
 		if (ret < 0 && ret != -ENOIOCTLCMD)
 			goto disable_csi_stream;
 
@@ -425,7 +436,6 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 
 static int tegra_csi_disable_stream(struct v4l2_subdev *subdev)
 {
-	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 	struct tegra_csi *csi = csi_chan->csi;
 	int err;
@@ -436,11 +446,16 @@ static int tegra_csi_disable_stream(struct v4l2_subdev *subdev)
 	 */
 	if (csi_chan->mipi) {
 		struct v4l2_subdev *src_subdev;
+		struct media_pad *pad;
+
+		pad = media_entity_remote_source_pad_unique(&subdev->entity);
+		if (IS_ERR(pad) || !is_media_entity_v4l2_subdev(pad->entity))
+			dev_err(csi->dev, "failed to get source entity\n");
 
-		src_subdev = tegra_channel_get_remote_source_subdev(chan);
+		src_subdev = media_entity_to_v4l2_subdev(pad->entity);
 		err = v4l2_subdev_call(src_subdev, video, s_stream, false);
 		if (err < 0 && err != -ENOIOCTLCMD)
-			dev_err_probe(csi->dev, err, "source subdev stream off failed\n");
+			dev_err(csi->dev, "source subdev stream off failed: %d\n", err);
 	}
 
 	csi->ops->csi_stop_streaming(csi_chan);
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index f9d50d7571e10..56aa289a288bd 100644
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
@@ -1285,9 +1258,6 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 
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


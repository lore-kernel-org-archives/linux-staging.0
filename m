Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413517;
	b=Yy81NRUKwd7UPIFtAPJl05kMGJ6JQy7nbBqUCtZqxrUh5OeTlbxg3uabdKQ/8QR4wbTS
	 oL5XRe6layQfIs7jJvRvpL5dU26ntATozXYL+s/W5jCdBAbitsGAmJTxxpaHU4g7yz3Eb
	 IqdZcfTbjEfXX3aB6Sa37IuBFOA8GQq7rj/Pm4liGMYhZXm6qYg0xCCpDem9i9bKs5yLJ
	 Ipb/yrt1wwSOQWXoYdoa8R/g/VCBM1gRK687jHvR4RoacSpTauZMPFw92VDRNklcuo7Vu
	 VIQipCoIUvnxupcdXu+K+MWZ+BZuYCi72s1a8GPgnw/Sdet1G19coNt/0ispdW+b2SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LcNr3XTcEhRCVgcKp7ICmskC4mQW9/eqfdWzGzvT5B0=;
	b=piNhvxAVLO+1sAFwls/8rQyQZE2DR5keM7GVM4b89PIwQws38qiy35PFNirnVsrV/9Tn
	 GQKE5Dn9794aCW1ATenLaloJI5dKLX5H74l6yXkHjc0na1Mhxgu2jOmsivMo5QTVftDE/
	 GubV17lf2X7yg0w2HF9ZG4lHJM6ZV+MhS/+Dp2lfGCWD58YB094YzbBhgKT6HaIEwCPxf
	 YDFVSsokuEpOwuB1PM3JBYryZhcyHQY8e+Q4yOjgGodRrahwJF4zI8aOPcIH9Kn2fgIdH
	 Ow3kfnPOQDaA1Hw6BRT1SflFZ+5kWFZcXHcBemCjgTUmP9rJf1Qxd4WjcOUH+HlQfJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqgGmzAo;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582EE606A320
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 09:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582EE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqgGmzAo
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5198302d38so287670466b.0
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 01:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413516; x=1798018316; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcNr3XTcEhRCVgcKp7ICmskC4mQW9/eqfdWzGzvT5B0=;
        b=WqgGmzAoKJFabn6scC/nfF+JrQW7vN/DYeFnCONF8+IChX1pb3F8tGzBZLF43sEkFG
         U9BBkOAieAfYRtUVukA22lVy+FEtdTIkbZRNb4id1WP1L4OC0pzTlugSgH/YiZAbnSji
         zkFRYBMhaz/WhMeuhb9iXA46vFjZUC6ZvKMvlVYcD+1dGuB0j1lZhxga9YdmfcjNGL/q
         +H1WOhao/Ojl1Jeur84Zr6ztcUcdMQcIW5XJ0T5AOP+6VE9oJy8rjkWuKctx//Qm2tNV
         iJs5IY8sI6/iPKN8Vmuy2bs7NfgA+1vxPHT+amMZcuJybDZPm8cv2r3S8Q0l3yGg4KO+
         skTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413516; x=1798018316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcNr3XTcEhRCVgcKp7ICmskC4mQW9/eqfdWzGzvT5B0=;
        b=Mn/1IGM4yJRLks7bhCQZPuKBNapf2kq2NuIfXB8rbU6hcGEehiz5XYvX3pYenFiOTh
         A3sPRVlvxEl8lk8BU99O7dXIt8wQkOLgdJop43Kj6NyeiK5VWmjLLtjxBPV5ms4Knskj
         It9KP6GTwKzMVQb/2dijD0kubYe6RPiIXDRlsM9HFD8yNoI32L5j0d/tNsEvQKHeaUgQ
         QD89NAwXIPmjDWxtXg5sQWsuwyo37Cu/vdsKvzcyfdmtA65YtdxOZNcQVaIoIbkpFlqg
         Jbg8G4DtlqoZ7TET96PSpdSHt0pSZl5Ixqlgy/kpabhbq9N2Xpzbyj0RQlFXBnjtlAaE
         nsFQ==
X-Forwarded-Encrypted: i=1; AL+hErGA/pG+pOjtP3TNK2qmUckfRi6NFb1atRkPst+lymXTECzJ248zdDVzRNlMaQgkkPz/bmV62SC0QLTRQv8t@lists.linux.dev
X-Gm-Message-State: AB4q+uGFWnJeP09xRjxK4DYqTJf0e+0eNND2LaCxRZ2fmyPy5ZoXpImX
	Y6/zG9WdkJYJ1oNQJ4+/INuf4QBBoeda3JGFu4dNRPNyTXih9Ooc9Mhc/DAyvg==
X-Gm-Gg: AZFdTZc9D0vxffz4NZBjgGLHLcZBeFXv6EXrCcZtyCIqeV27jO9bFwXFmhSowZbIW+7
	xADEzMJ4rVLx55TDdT2bdmCl97kjSNSF5LdqPakyEjxcGCSNBAp10HOlDaRj+XIENkJLN3wf395
	6U+pPaBmxqQpJOfCSv/UWv/cwEu/zN6oYiBAN+DlMfgT1Kz3CBA27bI3mLdQ3Wcj0ZwXsf9P4XP
	49oHQP+UYUYzh0PO0i9MJYlRrCDDhWL75TQOr2u5w36aiajG3SuhzhLmo9xF2FYWwUKhhKRKHGA
	db4AHG7NyY9f5yLCo+wI6nxrhzadVIPpzENhAA3feY8UIlyOmuW1Lqb8kGXeNhPaQZ1IkNYbl57
	4s250gzB49/qOIL9op5hPZAfKzUTiFe942Hk+ZYomXXnYPezECJ0q5iacLF4p9Jozb1f0dVmGQW
	aZTJea2xjgErWeAUKgtt7XVW2jlGKvvavdXQJIEVgbbOdGRlkxIeGcvSVCrJuFnKec2oX0XtFr8
	NWaehxSSt5KFlJTqwn5dEPg/Qp8suUCI8Av/j2DbaNA0gvM/bQ+znoy5xLr6xV7E085kMXTn5GJ
	PgCPrtpnknh25UPuqaI2Fj+EdiPqghhBYD7femx4o31EdWZmrjpC+XeHN1A/4Ab5DmScL9rZeFb
	/HRDsQHYF6Ygwv9bKlfR8fQepb+FI5mM=
X-Received: by 2002:a17:907:a30c:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c566e24b5a8mr180382266b.3.1797413515615;
        Wed, 16 Dec 2026 01:31:55 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:55 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v2 2/3] staging: media: tegra-video: vi: Setup controls before registering video device
Date: Wed, 16 Dec 2026 11:31:32 +0200
Message-ID: <20261216093133.148097-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
References: <20261216093133.148097-1-clamor95@gmail.com>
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

tegra_vi_graph_notify_complete() registers the video device before calling
tegra_channel_setup_ctrl_handler(), without holding chan->video_lock.
Once /dev/videoX is exposed, userspace can open it and run VIDIOC_REQBUFS
under chan->video_lock while v4l2_ctrl_handler_setup() invokes vi_s_ctrl()
holding only chan->ctrl_handler._lock:

  CPU0                                CPU1
  tegra_vi_graph_notify_complete()
    video_register_device(...)
                                    VIDIOC_REQBUFS
                                      mutex_lock(&chan->video_lock)
                                      vb2_core_reqbufs()
                                        q->is_busy = 1;
                                      mutex_unlock(&chan->video_lock)
    tegra_channel_setup_ctrl_handler()
      v4l2_ctrl_handler_setup()
        mutex_lock(&hdl->_lock)
        vi_s_ctrl()
          vb2_is_busy(&chan->queue)  <-- unlocked read, returns -EBUSY
    goto unregister_video;

This creates a data race on chan->queue.is_busy (and chan->hflip /
chan->vflip) and makes v4l2_ctrl_handler_setup() return -EBUSY even for
the initial default values. tegra_vi_graph_notify_complete() then jumps
to unregister_video, tearing down the video device and failing channel
initialization.

Set up channel controls before video_register_device() in both
tegra_vi_graph_notify_complete() and tegra_v4l2_nodes_setup_tpg(), and
return directly on control setup failure before the video device is
registered.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 33 +++++++++-----------------
 1 file changed, 11 insertions(+), 22 deletions(-)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index 7bf17ed5a91a1..d6dd6830e493f 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -1388,6 +1388,10 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 			goto cleanup;
 		}
 
+		ret = tegra_channel_setup_ctrl_handler(vi_chan);
+		if (ret < 0)
+			goto cleanup;
+
 		ret = video_register_device(&vi_chan->video,
 					    VFL_TYPE_VIDEO, -1);
 		if (ret < 0) {
@@ -1411,10 +1415,6 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 			goto cleanup;
 		}
 
-		ret = tegra_channel_setup_ctrl_handler(vi_chan);
-		if (ret < 0)
-			goto cleanup;
-
 		v4l2_set_subdev_hostdata(&csi_chan->subdev, vi_chan);
 		vi_tpg_fmts_bitmap_init(vi_chan);
 		csi_chan = list_next_entry(csi_chan, list);
@@ -1585,17 +1585,13 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 
 	dev_dbg(vi->dev, "notify complete, all subdevs registered\n");
 
-	/*
-	 * Video device node should be created at the end of all the device
-	 * related initialization/setup.
-	 * Current video_register_device() does both initialize and register
-	 * video device in same API.
-	 *
-	 * TODO: Update v4l2-dev driver to split initialize and register into
-	 * separate APIs and then update Tegra video driver to do video device
-	 * initialize followed by all video device related setup and then
-	 * register the video device.
-	 */
+	ret = tegra_channel_setup_ctrl_handler(chan);
+	if (ret < 0) {
+		dev_err(vi->dev,
+			"failed to setup channel controls: %d\n", ret);
+		goto unregister_video;
+	}
+
 	ret = video_register_device(&chan->video, VFL_TYPE_VIDEO, -1);
 	if (ret < 0) {
 		dev_err(vi->dev,
@@ -1611,13 +1607,6 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 			goto unregister_video;
 	}
 
-	ret = tegra_channel_setup_ctrl_handler(chan);
-	if (ret < 0) {
-		dev_err(vi->dev,
-			"failed to setup channel controls: %d\n", ret);
-		goto unregister_video;
-	}
-
 	ret = vi_fmts_bitmap_init(chan);
 	if (ret < 0) {
 		dev_err(vi->dev,
-- 
2.53.0


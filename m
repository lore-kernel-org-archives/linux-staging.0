Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975666;
	b=PCnExl5YygALreA29+02fo82C7B5oIlY3DFpeM/Ycjo3vQHrUEfF+jD34+XC5gLU/IF1
	 Oieh/e9XpEnbm57Kfp4imOlTfqNX5SJRUDOaahhiNsV6ral1bzSkc/a8WEA8UTKit4+kg
	 FE6IMql28y49qM4vKI8kJ5ZGh+NqTJPRyPukt2K/h8QZdMLn8YxcLGZbNTqvnlxFGPYkV
	 6fE9Yaic5bXFY6spTVh7KEB0Aapd31Q6L0q4EpdIiaaObq8cc617cE6m9ztPnDSEBNkwB
	 MXs78EM/9pYK0WGF59NeTwanzX2m6CuF2KPMyYH0Nne+0J00eeQpDAnggjFIj5lD2hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
	b=qCElObcCwjms+6xrts43QvT0IUKRvuxogwDRrXwQd8N2AZ0av/33NNFb+kXY0WW88Pde
	 87iBbBT2dewIChdpodkqUtPU7OZSFUbKX+zH7EVZog0KSYA1b4oeAgGI5uaQz0ADSAywa
	 iVTVY9b2qZzgkFw+NP4/d6J0vtWTaD1uSlxL1jIniMrhlm9wot7ARONWgScemOc8291ye
	 RJbgGLojamj32L7Wqknz+T03TvJBW+HV4s5pzk0acgqUoCjCuFiHUurfo2gdEIVgVUsP1
	 KWNHjjBQeUU4nV74tKVD9WWQf/IVuXF5lVGF7Zr9Zm5vsh4N+wlpULSS4c16a0JY4og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGqTU0Nh;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209D4606A689
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209D4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGqTU0Nh
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4395d31228so1656718666b.1
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975663; x=1796580463; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=HGqTU0Nhl0W9BsfAaAdO+N2Fgtb2rw7YunTwurtVDTBNmz03nw/D0AtONTrSXMu05E
         uT1FQYzodLgeH9cj9+BFOq77Jg6jp9EXiI7sRTydahx3tn1AL5li+x8vmj7GKB331Ns+
         j0/vQtxF8N+mcaqgzZp7aa+GG4a3JlSE0e5epUuar2nV5pYT3n5GpdGORNMkdHX2COF0
         rkAPh3N0Mbe7Rl1TgU+LCnFUABlwDsLMFPgp9LQYKoTONXh5WEMLU5EWVZWiTytfStVs
         bdhGAKLyu48mWK4xEHf0gDRVIrMIZLz/BUj/2+bBnV02GSU1gMwAx1PgszszE1SRioTB
         OCdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975663; x=1796580463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=H6XEp6coiWsnOVT1qhoDR1Rkvkw2fydMs+DSm1a0EdZpoTtbDrYhBIgcNS03wxTsv/
         5Oi7k+npZUN2b1U6bvskLwXq5q1tkqGQZveYtbKlhmKAh++VgIQ+jVMPzoC8wdih+fMN
         vFHsdnYnEj241NDmClh+Xk2gsxbS5q1xjVaT/2PpvL7iYhh5bCATzLGZ2a37Bz3e/knU
         0KfbgjmBRnGa1OLbQK9LntQWr2SbWLODtKTAhzljYYbAs/+cTV3HFWb8qW6nXRXODlLt
         GrW1w2bgMElMzbyYFqm5Jok5FnYpPtZfc1S3giatBk9Q3nN6Y439GRkIMdGID/AZm6xi
         f1bA==
X-Forwarded-Encrypted: i=1; AL+hErEj9qooHk5yXkLcmwM3aVQTiokmPjoHaO4dL0Bc22kVnFq2KDcNhGu3UwRj51DZ47uUx63GjAL+7Ichw9MQ@lists.linux.dev
X-Gm-Message-State: APuU4Z9GdrS1AAfGwhVouKsBInMyPSj+fHXJ3CmEkK+LG0T/Z4ncooOP
	9Tx4qtJ/7hbzgD0pctkDiRfqCRBCBMwcpN4H916FYBpmuuzLtkh0BoMC
X-Gm-Gg: AZFdTZfId5Lui+peR7i3/jDo2IRmqseCEik/82LCMWKy+OgrvwgnVKuU2A/JSCzhH+T
	TZKM7ukz8j1svo+ifuxPUBModi+yeuOzX42gw3M07WPX8qHf01qNlgP1oGKIgw42VaeZWGMF3pY
	llsd5js2MSAVAYvB+w8YtzWI4u/sXTl85KQPNdBqtw1mNDXXMJpQqy7pej0qnnNhwfxOkbrY5pb
	KYvaTa7qX2pYPjlFVoI6+WXjH0iAxRLqZaAIndygLTJBWTcFhdb2jva/AaPmjZkHSHaVps2R1/y
	FE4cMDUYG3zlI8+AhdbrY13SeGPHeKuqmYB1bnXFFgEd2Q0ya5KLTWd0QJpVvZ/fU+WWxZufSHa
	lxrp2RKJ7nGgjX6emCZmMFGlVXpUR0didrQ/C8a1b4hnwSQIImhk/wrFVUN7Cz46LLMvZ0UkQ+G
	DMJOIfszeeryOkIr/D+x/nFtw7GmrV/XAeGpHzvfzSqFkWcVjtbBebgvrLclnpJR78XAOUKbHUT
	QvkWvVo75vawBHL0FMk5ONcMAd+XEBYIYBq4ibeZOxC6Y0L9j4ozCZYP5pJdf+7M1qRU32+tBj6
	aE24urX4LmsVupkCogQpJcu9bRglxhxUNgcl2E2S97X+ltwd3ElWEQyqXb0oDDdnqWUo9RSqppy
	Ww/9N8ChIiVXgapPLqYMz+FSQKhkeDvI=
X-Received: by 2002:a17:907:a892:b0:c51:5589:355f with SMTP id a640c23a62f3a-c515589b2e2mr2546388266b.5.1795975663411;
        Sun, 29 Nov 2026 10:07:43 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:42 -0800 (PST)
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
Subject: [PATCH v2 02/15] media: tegra-video: vi: Drop controls consolidation into VI device
Date: Sun, 29 Nov 2026 20:07:09 +0200
Message-ID: <20261129180722.142186-3-clamor95@gmail.com>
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

Like any video-centric video input pipeline, Tegra VI combines all
controls from linked devices into a /dev/video*. This behavior is no
longer desired, since it causes conflicts when controls are duplicated and
does not allow including controls from auxiliary devices such as a VCM or
flash LEDs. Remove consolidation of all devices in the pipe into the VI
device.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 24 ++-----------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index fa6114f4b9c8b..71921931457be 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -960,9 +960,6 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 #else
-	struct v4l2_subdev *subdev;
-	struct v4l2_ctrl *hflip, *vflip;
-
 	/* custom control */
 	v4l2_ctrl_new_custom(&chan->ctrl_handler, &syncpt_timeout_ctrl, NULL);
 	if (chan->ctrl_handler.error) {
@@ -973,27 +970,10 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	if (!subdev)
-		return -ENODEV;
-
-	ret = v4l2_ctrl_add_handler(&chan->ctrl_handler, subdev->ctrl_handler,
-				    NULL, true);
-	if (ret < 0) {
-		dev_err(chan->vi->dev,
-			"failed to add subdev %s ctrl handler: %d\n",
-			subdev->name, ret);
-		v4l2_ctrl_handler_free(&chan->ctrl_handler);
-		return ret;
-	}
-
-	hflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_HFLIP);
-	if (chan->vi->soc->has_h_v_flip && !hflip)
+	if (chan->vi->soc->has_h_v_flip) {
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_HFLIP, 0, 1, 1, 0);
-
-	vflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_VFLIP);
-	if (chan->vi->soc->has_h_v_flip && !vflip)
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_VFLIP, 0, 1, 1, 0);
+	}
 #endif
 
 	/* setup the controls */
-- 
2.53.0


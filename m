Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756833;
	b=d1puDwErlg7PAcWVjnad3Of8dskpS5D5rKioR2eASZon7zxYRDAVs6zA23m+XtqURtK6
	 WjcL8z6MAu8G1YozmY7ptBcafNUEZYiVfn6ZI5MxBxoBaQMf82oiB4DkiNB+Ql8am+n77
	 koD8RBUpWgq8qpf/Xbh08T8qrdX43FI7JNG7e9ep9V3kme1DpPyinkWGMlOp+0o6YCrUS
	 KbmA/fZ3gKwCkmRph7pxhDoYlC8Va6UocxKiolzeoozmuWOfSq/GkqdHEhamJNL5yeWAZ
	 OebOPA228bz4jM6/ik/o5QqxcMrLuQmIz2T/y2lERHHLKgvQ92ojejTPlTxCqTIrDQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
	b=Lr0aGCUbUcArUqFRmrFye2nhjamQni/tVsRAh5TQw2fItSppX7Oj4rAx0csQrD9+L5YC
	 ajlo400TWnr3eWzdJAGfEQjInJKOZIFqpBhjC3WULkqGGN5hGuMIlAI9JgiVFp4Bx7nKe
	 exKClufez1s1ty5t5xbRGXqc87rlYCHMvKrlXOd2FgtoCXNnGoYWLjfwTHvOwm2z48dxr
	 mQL0zrb9TNAZ3IvgCZzOESLWeIpsblcvZqnTTJ9bY6g8A0NpmZZPobYgEidx2huSEBOz6
	 m7qzldRpOUAiZeF//7XAT0Z24nDcBqJNmi60mGNaTn/2I3JoGq4bp7WPeqRSjT6pU0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpGhUHi2;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AD7606A6A0
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AD7606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpGhUHi2
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c554de631e7so7324466b.2
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756831; x=1797361631; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=gpGhUHi2ncooWlSadR9O9GGjObLiqD9YZ+4NsnhKLVLQ1aoCDE1kLC1OyfrpyugiKR
         npNK0si+lsORA2SCW/dNlvcf6n5NXdGkqDvOVyF4bzOn/hmKT+0Q9Oj8zYTaEfBzjoze
         rE5sm0e7Dka10rGdThmJitIHLFXxoIq8Bs/eHhyEmACzJ8xlkwqfJjdbFuVGT6L7tAdr
         g6cIlzwqo+x6tuHjGgLOChBLgw9W6LxErCQAKRyGbBPfD+Cv6AKTu+6D0RHXFmRq4OZa
         A8E/SXssOPJ4hQ/Q3hNVIW/K3UPoyp2nGGVqBYWCNSJ43PjyPCttXoPk3akkQEeIptJw
         Sw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756831; x=1797361631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=s8K5TZNOFRxzJm8kWfAG4MobeU7F8qIjXnwIt/XKX2qqNq4wWarpp+YavOxiOrd/lr
         HHmZ6jh0U4lWzXS6hP7/2IzpiZu/ZVsY2sALV8V7RFp0tJijw7fU0lotb7uJmX68+yq/
         /a18gvesTs1hXiIGaYfIhhWqmi1dtSnwTiY+sgtm0esh8YefdnvFdx5p1jQAEVH+QdsS
         t0QXhMNGOifmMsNc19KbKE/nJC2G/ohkVYyS/hP5NWfkvNcGd4PzHefpLxj5nbqDuwFk
         uoDDGtQeT12X2qa94erwp+GG0tvtDqsqhNtujnD1EAyFCSaITuKdycqikcuFvNHxVKtU
         3FFw==
X-Forwarded-Encrypted: i=1; AL+hErGB+rA3O49GNL/iCkE70oX41B/DEa7Z7fy4ONo5t1B4sjB167kkTB5/FkpLwLMOzSoK38kf5fgQGhgaHdDt@lists.linux.dev
X-Gm-Message-State: APuU4Z9Y9VrWg9ONZ0Q0ShBv5Pux0GVs/+/0CWQ/4zynX/kBYbcUgvl3
	hL1CJIJh0MX+7n5T0p7DqqxdUPCHSyJ76eJV1pe+vQa9JhPR+EAm5BD5
X-Gm-Gg: AZFdTZdOQYnzckja1FqzGXC11C4gRVVOEuEfOGoEZ0o3fP2MhpIaZL5Vw1gzcYP9mtz
	8+DXcZVzw0th3hY+XZ6HbG9a/0Xw99Nay6ORgyvkCNxOdyN1Lhd2eCLeuOLeC+VV50FqkzSF218
	C58WcbFMEwRoAYyPu0WB+0l1ByELXOaqZJy2j1fPJBi9MUyF0YcULIbQQEnbx1nlDdyCdz0uoz9
	vRpSa6EzfSLGm46vsyJsB/kChwibM1SD5dk9Z2K2zI4UEC5acORCIIzoHnVYR9/bTrCn6Xm7C9n
	/opKM4T+MZ/9KuGPzvXrg9AU1l+AznbG9PVTzC0iP8dGlEU2BSLfY/zsmKiU5l9qHRWCMwbBQls
	JPtaQd/f9zgGxVUymOMoZ08dJGhFH2H9tgF9rn3opjTeMmD1lKmXi8ekbW3s3Ctgm61DsoPJJbG
	ba6lbYi3IL69anv6HqWnVlWnFGAOleVZFaOddpcN6Jb4rVrzo7IjRI9LlZdq9pjXpC9nQANsG7a
	NvVwOOWlFpbrs6FEqlb1tJwGfLnR2MUQUPhDYjWL8wROl6c4/dWy3g+9aDSPyCvJF/VT9KQWXRY
	pWnYFdUAmfeH0Qh+K6z9TNnatE2veV+C4AyD49g+9p0L2XZczfxb0LsNuZiZ+o8vfMvInjwLXlV
	xs/uJnVYeHSVU4fAf/vkcGgPIn/FKuiM=
X-Received: by 2002:a17:907:1b22:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c55962b1852mr45142066b.43.1796756831424;
        Tue, 08 Dec 2026 11:07:11 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:10 -0800 (PST)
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
Subject: [PATCH v3 02/16] media: tegra-video: vi: Drop controls consolidation into VI device
Date: Tue,  8 Dec 2026 21:06:31 +0200
Message-ID: <20261208190645.69219-3-clamor95@gmail.com>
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


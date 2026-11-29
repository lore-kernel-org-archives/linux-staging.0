Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975674;
	b=3qK7y/YH+Tc5ztsVeba7ZHx6AG6kLXQAHoupuqJf5vIGmt05X9G/5EHNRUZ0vb4yvnuJ
	 HlPvX57r/Do6qQkIHEp0VDuTypuoRWuF6V53hI5Ks0piOZ3R+oqZZjuVX5JVBZZkTa+sm
	 uuRDGab1SR3v2qrF1je5VX9pV1ll7oVqyTkLf+9sOTjw8gyaay2TiOkdmqNARWz0thvtX
	 kb3yR+flc9s9VScsgbIPEg80FvOcijzX4W27zqla5hBN3prG0MZN14vTJ/n2lbcY+OdP5
	 IRHiGy19W1K2qYywoOshjBVXnHgcGKkC2guKDY8+Ek7f18ujTu/cwCjsyKwwXTrR+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
	b=gaTX3r5sOgvzcBC1ZJkfw8OogWPAaGT3TiOcMZzsdUyG0g8/bF6566ITfj2Qv5QWHJql
	 sfrawH16ArdOWBuibdCpzmfwKG6qJPu38KmtfXv8dbapl3ihHxS3NzkXOT9WEehGbwJqY
	 OQJHz324NWSE1UpHW+mVaBZDBZaDJIhBg2bR5n4hyJdvWnX8I63T935iUPLKvxWJ43/Mz
	 uk/93T6urTJqlvn1ruF48iTZSwba5ynUfpPbNggMtcMKgWUgvaxlkAsWnSqeEG1STKKKM
	 pV4Z34YMoIkUK6W16H2DSE1Q+LvrW0OdzYykk3ogrILJbwDTMuj8J7ZGza4bOpdxV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMZQALe4;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7D0606A6BB
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7D0606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMZQALe4
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c511c0e2826so1112277766b.0
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975672; x=1796580472; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
        b=MMZQALe4HxQKKab/4W00E7F3L6hJKFmHOoyCOV3/EL7jIZi4Nso5GnaXXwd/Vs5c2f
         U+TGcXUxlVwdibHLM0BD98UGE+lR5UzvvqrgVGcbYMFegSYtMoXHUg130Q9083+XCr+l
         UrdV+fbjjVGfYAZ/q/fdxVUEQGoftxmbej2GpVf1fHrH8pQ87FNy4Ias1c2iXmtZhx4B
         MJKhlE0HXXxf8nYOzFS/CLW9ncG981JQoMbM4YfEBAj5OAU7yjJjHPIBMhPDtXv1jo1X
         JgVaWuI00P7AXqnEKYoGEUxbJmJBuL29PD9cKK8dxXQwCU/gNiOfAYBQRehHE1j5YOj8
         RNFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975672; x=1796580472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
        b=wIvw1pq6KdRyhwUACVkS1QfgfhUcPxOQXPOOLeC+dB8WAAnhAZJL8Wa3sQe1nggF5l
         sjmKFXJhGXNHrfHsyrswEnRkLB0PVRzm9Lp9sQWaJBk6Vpj9xhnvNEMuJ+b5t3rVtZrQ
         dzXATMp1eA67kHgpl+fpLXuU6Fh3WyTZcXLT3yK8sqBDTQWXXgFuHTiHa6d1KXhglSIv
         05tmXXghG+TLtL3e6tBRLznvbkzw0U2vIWtxLAOsGvnHFOmgfy/YygIB0GUJGx75xIQM
         lBOrH+75ZvYwjg9LkRI9uQjb/Cr1t491tRYKgwzS0yk7jl/jJFa5j0ewJQNZxHISsYNY
         FIug==
X-Forwarded-Encrypted: i=1; AL+hErFg1b3s/Kp3njrNxn3fX+8MDRVcRdTIkv9BMH882omfL67pFT0819bJ0TH7jpBtycGdveMJQiZY0Mc2Hy2K@lists.linux.dev
X-Gm-Message-State: APuU4Z9FJ932sVzfWncqtUXt8GApA3KQrOiNHEoDk4eSgXk2jNBqI+iW
	WPXIwkBEqidpLYN3AkisKx86qyxadAQloDGUCgfDkBnLV+wGaG1UmEwXfbpAGA==
X-Gm-Gg: AZFdTZd02Kn092Ck5degLp14JLXVi4fjkIMwMP0LjlkREi3GA3U3wtqYYA5eZozcJ41
	zCbDw6bI9pfdZN716SeUpLkR2rIPBJ2mwTK7zM7LXvCXffHPv/ebn9liTe71YdsZclQeCrP0f/8
	aZmHPmmNT7nMB9u07Ny2TFJz+48CdGvLB6KTXp+V4ZhM+qUJnwnyu7aIsjS9k5uuKRTK1Sy2hQI
	RW6X9b+ByH/JKaSjXJUVJ62QdKz3EcL7zjF6K6tr3SMQXn2i9/bW9T2NV2725J96P1nlRInDnlv
	4mza2YtGiByVgJbYQgYX+DNMl+njiHA7OL37hu1SpfXVB0/9EQxhtLOp2xBuCmXo8JiabPz9BYv
	PEThAzzCA30c0N7aFddlsHEvoT2E+SIyi1PbsmRPb+NafAtXFROJqSxito5zsgCPC1pQEVTSBpX
	ptJ7E5FO9yULyRFLzdGBxwpKRRXzhkrMLn3MAssGI4mofXYXZC1tXC9qTwzjKOAk/Dv5bWNxf7r
	D53gE9IkkouGeSGqWf32YzhI/81DqNXdMH0hAaPgmcbkkGbfsmTmTCh1JUv3D8tZ4K6df/zjGmf
	ghKz5ECtEwUrezxrzPZFaJowdLesIOudKt4tLCGg5xy95Yskkl9G/GdfIxGVomb6AMzzROeGly5
	Bp0PiEcxRDA==
X-Received: by 2002:a17:906:38c4:b0:c49:a571:c4f9 with SMTP id a640c23a62f3a-c513a88af1fmr1764980766b.13.1795975672443;
        Sun, 29 Nov 2026 10:07:52 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:51 -0800 (PST)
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
Subject: [PATCH v2 08/15] media: tegra-video: vi: Report stepwise frame sizes instead of querying subdev
Date: Sun, 29 Nov 2026 20:07:15 +0200
Message-ID: <20261129180722.142186-9-clamor95@gmail.com>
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

Update tegra_channel_enum_framesizes() to return frame sizes supported by
VI instead of forwarding enum_frame_size to the remote source subdevice.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 15f05ca19c752..b41158760f007 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -319,29 +319,19 @@ static int tegra_channel_querycap(struct file *file, void *fh,
 static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 					 struct v4l2_frmsizeenum *sizes)
 {
-	int ret;
 	struct tegra_vi_channel *chan = video_drvdata(file);
-	struct v4l2_subdev *subdev;
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.index = sizes->index,
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
+	struct tegra_vi *vi = chan->vi;
+
+	if (sizes->index != 0)
+		return -EINVAL;
 
 	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
-	fse.code = fmtinfo->code;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, NULL, &fse);
-	if (ret)
-		return ret;
-
-	sizes->type = V4L2_FRMSIZE_TYPE_DISCRETE;
-	sizes->discrete.width = fse.max_width;
-	sizes->discrete.height = fse.max_height;
+	sizes->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	memcpy(&sizes->stepwise, vi->soc->framesize, sizeof(sizes->stepwise));
 
 	return 0;
 }
-- 
2.53.0


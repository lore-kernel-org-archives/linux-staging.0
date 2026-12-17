Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482150;
	b=VPNOAfQB5jxuwU6KGuEng//WaqnPLQlbNsfVUw5UeRSJIrAdqy0+ivAYbtHPgsLMacIx
	 nnIp/dqr7qmQevMcV8USOO09VOYKy16NPyjnmR0vaZxIOhGg0pmfJGTe6S9Xa4Spt4TsA
	 39meIo54/JTAKdakmiOfpZWADrhronlD++a2FSJPAT+Td59Jwyw5qWZRRYwEKSYt98YVM
	 0HYHD2Rh9AYsF9dr3hPtZIe3YeawC6Xlj+lLJjvnW22sphxA+0m+oahfhEVl+uCgLY2SV
	 /FiOnnm/si1R/b8m4R+gKgcgkAgtjwneLC/kxegSHxwwq06xvZrMT24XNQOdkVoyxsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kYoFZePCL1x6xGMv5N0DYyqU8FyAEq0HYbvNamuZ2gI=;
	b=eXxVgBdxNrNgtAvxrbswc1qSwKSmmreF3GApc1JSIL5uBtXD+DBWBTI0DRFbJ6/WvJda
	 vX7OePZxwNMsrRPgTAF+iKUNcxszw+GOB/X1rVhgLFK1XLfzzCZ77fbeSF67Mf2F7Gcoj
	 BVv8NrUGnR5s2GL+MYtsYYmZtqGqwdE+JoBoXw5ibpSZa6UGibRyAA41v6/pJBFdTd+0Y
	 OSqI9hN5NvtK1iCub4eKm/MN7zkSCk/pCYHg8wbYv2YLGd9gVT/vaubFk8g7z3uh71Tkz
	 RKzpS48wefsyYMW5RRVXBTt0vEkZ/z9XYQrxIUbJWjw6AJoxPV6MJM0F22LZHVqVS5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hou7CKos;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BD4606A31D
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 04:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hou7CKos
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so2546685e9.2
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 20:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482147; x=1798086947; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kYoFZePCL1x6xGMv5N0DYyqU8FyAEq0HYbvNamuZ2gI=;
        b=Hou7CKoscx+He8XR8XyYHrXtrBIusMl+/8BX36nNGxSoIIx3BLETD6hgdhJbG25sJT
         JltdPghPpHMyxsh/+81bPdxn7DeouZb0Tl71D7PdTwt+pgzI6c1Q5a5/n9t47728sufA
         upfWYB6d+SJPW1WxJD70g0eEYHprm4C2YRVoTFsVUpkPWQgLWLIq1m1Ye+48eGcM5EUh
         8LJa3g9a5/4YqIk3wJVmpDAhaFC7xvU2ul6iuLHvP/SPUkxsrHR7O44+JOloUtnY+2ax
         /kVdRq6IgM7sG3/h5uO27qxfmWwVDkQpKRY1ViAf9QxkY3sLwW6AHG65Y9c0if0SVXdy
         Qqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482147; x=1798086947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYoFZePCL1x6xGMv5N0DYyqU8FyAEq0HYbvNamuZ2gI=;
        b=H2PA46Q2LYcJt8uxXi7jRbJhCN7Mp84YxrMgIY42f4U2WRs8jbk40m3oRqxc1SgwaR
         6AhiSeEwyFXt/tsrSQY2fnJ5kWArXB4LmHK+Sn177utru1Z3+S/roUQuE3CsPQuFsH9M
         ISxAPrC6QpJu4SUWNe8XfcyCSrjGUaREQXKN+3gYfSzmo8rzSoISR26NOlc2hblJdrin
         +GUmVh3dTgwGgjGuUWIwAzwOdAIjkDO44BjLK8q0BsIUIG4LVtKa8LldeIkAid0HG5Ul
         YwXuoLFyGsjZLSPEMlqLmRMFWmOoPhj/E1JxvCWDxyqgsb67it5IWFyTucKu4z534dQ7
         iIrA==
X-Forwarded-Encrypted: i=1; AL+hErHDxb8bsLf4ZV96XrduEo7K1tPhgeA8w9Mmoh2D5kBrZ917IYb3rujBsm7JKB0Ewr7DAPUFOndakvYdyZ3u@lists.linux.dev
X-Gm-Message-State: AB4q+uH8NkTlPRMLKAZ6SFUWhj1b1y1H6SAEh5yju7fDPRcAuTGc9YPA
	/Fp33tsjnBy5qL/YsOwGB03qXVBs8LxvLS9nZZlVZ6aisebyRRyLzPzr7UCKJYE0
X-Gm-Gg: AZFdTZfW5vvbBSsXsGyFHw8XjiCjoA4x2NzsPdabKWgnddjdCYmygxyEWHVoGoJbeld
	HpSpYjHKAjw1zgO4cAxHshpPMHs7zdekDPvH+9tcONaXQ5mg+T55aMAevoEjuLIUVKH9ql+y4EZ
	nDEc1Wy4yardAwwi8GT6LovdnaVtZyop30BEKn2R3jpHOxcnYT+Mep1xe+4ix+3F4Rhns0z8d45
	l0Z3oMc7n095JBS95xflUw/yiEx5Ij/q5dfe8GV9DNmlAWO7+WDAisedNh1YEw0jycryAU3uv+/
	RGFVqdYz3APxIXm+oCsLo25HM6af+ctnySxZRfGsuq5FjqxxKdywUdOf5BAAHFMcBrnzB6DHD1e
	i4LZYkAGLktG9eJwteHhBYbUU7J88axojeHjnYJZbcgbsInx4vhzSf+yqDAXHC6863SwmZzQbln
	VPCp5BBeIbmAvont6VmMIZFlzVRH8YKh5tklw+TkTe/6xSoBLKMTbe+KzT0Clnu1zKkn5jYQRsa
	p4QYUiSnGsNdviH5c94kAhYXR0d1JXTEHgsmK95ecCQDYx6uoH139sRIU+Yx8cgiDUYnfC+s+7o
	AmA81mhhTUWHr9JZXypuYGkGg4634i8/U+LsOrJM1sn5fbbD17k4vaCwAYzyMscKqQT8PO1qWT2
	eNzbe8y/rCIrrYX+xompXDbMd13iIaol01CDzMuN5ZioRzszMcA+EGh8=
X-Received: by 2002:a05:600c:4ec7:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bd9e0a5fa3mr10620195e9.5.1797482147121;
        Wed, 16 Dec 2026 20:35:47 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:406d:ea1b:94b3:efa0:9711:3601])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm188325125e9.14.2026.12.16.20.35.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 20:35:46 -0800 (PST)
From: JustDrven <petr.nemec11111@gmail.com>
To: thierry.reding@kernel.org
Cc: jonathanh@nvidia.com,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev,
	JustDrven <petr.nemec11111@gmail.com>
Subject: [PATCH] stagging: make csi structs more readable
Date: Thu, 17 Dec 2026 05:35:38 +0100
Message-ID: <20261217043538.56221-1-petr.nemec11111@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Signed-off-by: JustDrven <petr.nemec11111@gmail.com>
---
 drivers/staging/media/tegra-video/csi.c | 26 ++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/staging/media/tegra-video/csi.c b/drivers/staging/media/tegra-video/csi.c
index a18515c45320..e996f43c8c72 100644
--- a/drivers/staging/media/tegra-video/csi.c
+++ b/drivers/staging/media/tegra-video/csi.c
@@ -28,25 +28,25 @@
  */
 static const struct v4l2_mbus_framefmt tegra_csi_tpg_fmts[] = {
 	{
-		TEGRA_DEF_WIDTH,
-		TEGRA_DEF_HEIGHT,
-		MEDIA_BUS_FMT_SRGGB10_1X10,
-		V4L2_FIELD_NONE,
-		V4L2_COLORSPACE_SRGB
+		.width		= TEGRA_DEF_WIDTH,
+		.height 	= TEGRA_DEF_HEIGHT,
+		.code 		= MEDIA_BUS_FMT_SRGGB10_1X10,
+		.field		= V4L2_FIELD_NONE,
+		.colorspace	= V4L2_COLORSPACE_SRGB
 	},
 	{
-		TEGRA_DEF_WIDTH,
-		TEGRA_DEF_HEIGHT,
-		MEDIA_BUS_FMT_RGB888_1X32_PADHI,
-		V4L2_FIELD_NONE,
-		V4L2_COLORSPACE_SRGB
+		.width		= TEGRA_DEF_WIDTH,
+		.height 	= TEGRA_DEF_HEIGHT,
+		.code 		= MEDIA_BUS_FMT_RGB888_1X32_PADHI,
+		.field		= V4L2_FIELD_NONE,
+		.colorspace	= V4L2_COLORSPACE_SRGB
 	},
 };
 
 static const struct v4l2_frmsize_discrete tegra_csi_tpg_sizes[] = {
-	{ 1280, 720 },
-	{ 1920, 1080 },
-	{ 3840, 2160 },
+	{ .width = 1280, .height = 720 },
+	{ .width = 1920, .height = 1080 },
+	{ .width = 3840, .height = 2160 },
 };
 
 /*
-- 
2.56.1


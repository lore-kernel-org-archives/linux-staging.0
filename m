Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756839;
	b=vPl0zX3KNTBR8rtRIQYD7c1DQ1SgpiloL4RQO/DhX9vGlZHqfkMZnI1gxxGfsMhOHnIc
	 LljPm2n5OauRhv/t4QHPREbs6FWb/zhQ1V9tGX6rynn67rNS7TA02y5ZKejjLp/8egyrf
	 1t1SlwS3ud7jTa8vUZarZYSnChUiykBJPBRRGO6lkhudy2TkTCTuo3hdNvHgr2UzLmFLe
	 w1e5RK7eqqWcoFXfhLcYh7kVxJw7RaKswSfjdeDBGmiIi6PsnR7sbcABIS6bciz0iLdQr
	 mRFeiqSk2pkGm7rX2MZRTFBlt8BYqozCh986akYu8yyCvZYsPFG49/syoIGd/6cYfdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
	b=OnNQNk3qHUShEizWxUR+Gb7mGYsrSDsoBhmuV8xWMmmUeoehSgh42YBHacsY7l1ysTYa
	 +yYLFcyF4uZ6LKv7ppQuGK9u+qSWLzMl6n+8S/zi8gD9c+AfRk8HuB/bK3K36hriQooK2
	 3ddggqTN8nRm07aMigB2J1lOp1bXA76K1oaEhwpUF+1kXcvUEYfmAegPxhlTbosPsn41s
	 Op9XuDN83KPR6IdPTNReyHHP/ak0pg0EruO4FCURpuCGdNzop/YhxSSdCeNTVDFTKtxt1
	 3p3Rc0Rxh7YUykjaCMS1DaSV/l8yNw5jUHwLKfa11svxMz5K+nIKG6WYNn0jNtibnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHx5OHtj;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C36F606B4EE
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C36F606B4EE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHx5OHtj
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5273da69b9so11974766b.0
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756837; x=1797361637; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=uHx5OHtj+2cqpFcaLsR50quvce+b7xBVRviVuH0PdvW9UTs3QGvEt9uVhFM6g4GOeD
         B0kej2nEQTsdKchFTrFZcB1f9KTUY1vL6aUSvDj454T7GMp5Lq87rJdBFv+UhBBl0807
         DqTkdUzih4PPVF4Z52WoBBJxeGXaUPevidtvReeLqE7lE1G/5wWM7cfhJaVLZCKJ8SMF
         3AR6IaAR1MUWMCykFKVoa3ojMCzGMtIjJoon9MYtSD3fSGs5CbYbUJKhgQVB3/CQhjsh
         Id4f4G4AGr7vl0scdk1gU7FOnZlCKRe4972BsaECW5WM1UCupm24gQ+cCOal9pIHSok6
         SmlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756837; x=1797361637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=Sd0kisYxGpzQRBeWujiKi3uRdNgqIW3BAuPX6UfPgkYxiuo6IEah3YYeHM+vdKDeqF
         nKkeeiYLE9smWS/sCDgj/bQ//Wh3MobQGQGyDpnJssUL+LcnbTfnUIhL9i6qYaix9eB9
         C0KiQyqmIQdOBbm6rlmPDh12X/8fPk5VPKf5w+mTZ0safpBZ7K5wJpza9GTd0CC75g+Z
         EVno42WpHfIN6It5pKJVs3n37IYSL8ApRaspNudzqxCsMRd9JzQZegusBJWKpQjZJO2Y
         Dhfg0mROiX43yt5gfOEcsvjDETOKN2NJkEeeHT+1puhB4fDdwR4UPQTlwVQJmgAdHWBu
         EJew==
X-Forwarded-Encrypted: i=1; AL+hErEPBrA60KvqiqBwxJRUZSvhHu1yblpPVLhsqN5B9B8rg7Fg2J7b1kjX5mR8P3BQKLaKOMnLx6z6STXFc8I0@lists.linux.dev
X-Gm-Message-State: APuU4Z9B+N99Hhw6B8lVl+c/F0Wuyrv3kuAAkwJH4pEwvPwVBOeGzvwX
	+glAfGxw5R/YUiaeI01jhX2QrE4UISDQAnp0oNWvLDK/B4QKg2cz3PtbpLK5Yw==
X-Gm-Gg: AZFdTZfNMW33zN5s6w0Yn9bOHFt9KS99vfQxRP66Ff5PRzEwoDWqpSHCfAXiFilyNtZ
	efHhnrVAAde1Z6u4vIsG+jvxqpX4Sk5w/JAr37T7cGq6t05f2z/+0PLO3l1lFULwrca6aLsqzoH
	CnOmgQL7o3sUIRkx+IPVYgBQoI3nskzRslsRk4t20ZMDSUSkOK3M7NHYy5P94wbtwK8SJ4Zbqil
	nz0RGQ8ozTRrCXYmq4j6P3oTuhoj0hXyX6n0OiyOX8eHLtGy3HHrj5rYoi4hrrYn3qEXobhOEV9
	weBd7frMimq+57YArcHeX1zEoSlBRLUbIgchcIXxlRoU9rDe0gYgZ+O5iVj/AxdpdLbtpF/UTMd
	1xwICMOhRmgj+/UpyhBnsjSDdzVShoIQjrbh9o4JuNWHo9bpxkOPw+Y6K9dG259yrcHJSDimiF+
	04pF4pMWzk+bE7IrXXEnQ1+42oOlwJRLc/+X9y47whomLa2KoR/fbP8UUweSbnosNWAVo+3VwU+
	roUd0lIONQti9YXOwvvSbQZXa6TC9ZEdj6eNYx4vhFG16g7ZzFe7VAQc/DYl8R0OMw2ZpqMOrW3
	L1naYaH90nW4xQF45xxeqoYoBbUP9eIMj1EReuiF+W4ZciLvDq1DauYSN8d2t6dGFS4x5Pgkqq/
	yqaI1/ZmZ+g==
X-Received: by 2002:a17:907:96a1:b0:c55:8c17:3784 with SMTP id a640c23a62f3a-c55961d3cb5mr37957166b.4.1796756836949;
        Tue, 08 Dec 2026 11:07:16 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:16 -0800 (PST)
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
Subject: [PATCH v3 06/16] media: tegra-video: Expose SoC stepwise frame size limits
Date: Tue,  8 Dec 2026 21:06:35 +0200
Message-ID: <20261208190645.69219-7-clamor95@gmail.com>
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

Add a const struct v4l2_frmsize_stepwise *framesize field to
struct tegra_vi_soc to define Tegra20 and Tegra210 frame size limits. This
will be needed for CSI/VIP and VI frame-related operations.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/platform/nvidia/tegra-video/tegra20.c  | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/tegra210.c | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/vi.h       |  2 ++
 3 files changed, 22 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/tegra20.c b/drivers/media/platform/nvidia/tegra-video/tegra20.c
index cdadff98eae75..e2f808a0e51b2 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra20.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra20.c
@@ -809,6 +809,15 @@ static const struct tegra_vi_ops tegra20_vi_ops = {
 	.vi_stop_streaming = tegra20_vi_stop_streaming,
 };
 
+static const struct v4l2_frmsize_stepwise tegra20_video_framesize = {
+	.min_width = TEGRA20_MIN_WIDTH,
+	.max_width = TEGRA20_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA20_MIN_HEIGHT,
+	.max_height = TEGRA20_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 #define TEGRA20_VIDEO_FMT(DATA_TYPE, BIT_WIDTH, MBUS_CODE, BPP, FOURCC)	\
 {									\
 	.img_dt		= TEGRA_IMAGE_DT_##DATA_TYPE,			\
@@ -850,6 +859,7 @@ const struct tegra_vi_soc tegra20_vi_soc = {
 	.nformats = ARRAY_SIZE(tegra20_video_formats),
 	.default_video_format = &tegra20_video_formats[0],
 	.ops = &tegra20_vi_ops,
+	.framesize = &tegra20_video_framesize,
 	.hw_revision = 1,
 	.vi_max_channels = 2, /* TEGRA_VI_OUT_1 and TEGRA_VI_OUT_2 */
 	.vi_max_clk_hz = 450000000,
diff --git a/drivers/media/platform/nvidia/tegra-video/tegra210.c b/drivers/media/platform/nvidia/tegra-video/tegra210.c
index 82d054c9c34c5..6501229bb74bc 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra210.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra210.c
@@ -705,6 +705,15 @@ static void tegra210_vi_stop_streaming(struct vb2_queue *vq)
 	video_device_pipeline_stop(&chan->video);
 }
 
+static const struct v4l2_frmsize_stepwise tegra210_video_framesize = {
+	.min_width = TEGRA210_MIN_WIDTH,
+	.max_width = TEGRA210_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA210_MIN_HEIGHT,
+	.max_height = TEGRA210_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 /*
  * Tegra210 VI Pixel memory format enum.
  * These format enum value gets programmed into corresponding Tegra VI
@@ -815,6 +824,7 @@ const struct tegra_vi_soc tegra210_vi_soc = {
 	.video_formats = tegra210_video_formats,
 	.nformats = ARRAY_SIZE(tegra210_video_formats),
 	.ops = &tegra210_vi_ops,
+	.framesize = &tegra210_video_framesize,
 	.hw_revision = 3,
 	.vi_max_channels = 6,
 #if IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG)
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
index 46328e488aa38..8788a88b9528f 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.h
+++ b/drivers/media/platform/nvidia/tegra-video/vi.h
@@ -71,6 +71,7 @@ struct tegra_vi_ops {
  * @nformats: total video formats
  * @default_video_format: default video format (pointer to a @video_formats item)
  * @ops: vi operations
+ * @framesize: frame size limitations
  * @hw_revision: VI hw_revision
  * @vi_max_channels: supported max streaming channels
  * @vi_max_clk_hz: VI clock max frequency
@@ -81,6 +82,7 @@ struct tegra_vi_soc {
 	const unsigned int nformats;
 	const struct tegra_video_format *default_video_format;
 	const struct tegra_vi_ops *ops;
+	const struct v4l2_frmsize_stepwise *framesize;
 	u32 hw_revision;
 	unsigned int vi_max_channels;
 	unsigned int vi_max_clk_hz;
-- 
2.53.0


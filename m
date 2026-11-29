Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975671;
	b=W5Dd+WAl3WJLc+LZlDTS6sqI/HZ2bcPPUbI2qbXsAf0BgE2/JE4DCv35rwsUGXYD1P7x
	 wsV+0OSjTMSq2yFtHALXdnh1lkILFArbMblMsFwqIxzKevf4IDkFZZS6i2t9XjmIK8Om8
	 LyhgY7hbDUdmSZmKuzKgcCKnFLqGjOPS6NDQMxdt8BU1Y77rxWZ1lklEEkh13en38IJA/
	 Xhu8TVGXeGNrKFxKEH9RFzFLl3TMyTlWu+d675Cz8jr6lfuSWbMMP4nxi5/f02WWE5i8d
	 308fi7IfGcI9KUsvwEjv73G4veLF7SH6ajNS9GFYgj3AHXVAxMO0u5UsiHudvDRKT1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
	b=YwzGDyV/+sCE0lemgjFE0eYNHmVi2DHVxwtS20nqCC7hA0kFoNPJVdXFVONj52HMkMkA
	 PuaTM70Dduj7oINmfkOvurxt0rzv7Xey2nJLuiuWMvwzI6Tg3bPY68rRyGuAVjAQEQ33k
	 ouL9Yx92Qr0y/mNvBYE6fWNu4ccMNlImimqwz6eiC7XALSOJCmFoUu1FVOkRLnwbdDprF
	 ALztBI1oz3NQtcWxUtTxNsmPBvwifA7aRSmDkSdvGHEft7SP4ZdnZRltvJd2XrNOff8v2
	 dDWVPZqXeKPq6JqLJf5s9DWmJhHq4AwyJp/QaTXKjbtIFBFYFMlSabMuY+9W91t603g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KGsnDGJ/";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7056A606A6A3
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7056A606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGsnDGJ/
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c50933bdf4bso1813142166b.1
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975670; x=1796580470; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=KGsnDGJ/kZWiK4MLfyldy64jsflIVoH0g0rBrAmhJnouo5mv7h+8QIRlQoY3fr/pw8
         ZJQwfhaVRIEd59drqIqJqR4p1UpfpollPe6aNptDWJghI0bflnwIFywfd5NPNX80ycfa
         EqKGsTNVa+iM9dyviFGvXDW49ptr12jBi/aioelaQCnaj/UyUo/wizn970ZjjtaVYHNY
         ekqzDhMuQe2syhjoGmx+AVWYG2nWGrEtuiBh8bo2JdneU/yn2bNIbHmD92+tE0wBzt2z
         4JI3Rrs9mhJBC9KPpxARDMhzpd2mrf4byYVI8Kf9NBv/riaV+zOY9Rc9cXoVIO3LyQgF
         t9rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975670; x=1796580470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=OV34L1hjhkv29I+RyxrSdNnrjKu3CI5ZIwQ7AeFa+VMkZeDMoWYJ3sli0hYH5TUbLW
         Jg9MXAGFwr5B9oG5j5PP4S/z1l0Q7yUOoEJbeUJoeey7BnmzuOllSLpV/JHPLbH2vify
         uEc+Wj7bfoGnEagcevB/eruCWh7HwOaAvkubgvaX3V2DsioXHIbLy+i3YTiQypkSCOOk
         POZDL9AXzvY3MYf5stpZO7zNElNSrM1gwhFVK79TCsxupI4bKOni+Iok1/Az9nUgtLd7
         NkeRQ6DohgQJzMVWPB137SfnaTEaJm5J89CxaOiTopXXSmyUuhTq5C01oZaxtVY5Q2n4
         kLjA==
X-Forwarded-Encrypted: i=1; AL+hErEZScBDbyyqdpJ7z/BYg2tcA7CmPLKl50usUXFTx1v2OH/Og1M9FHv5jhcmKDw66xSNLjUCeLxFh5C+slEw@lists.linux.dev
X-Gm-Message-State: APuU4Z+jchndxbGu+OQmuIrwwHF/Wg0nr1ELJfsC+adEwA4HoshLyBBb
	cgoaMY3DTHKmLLJ9jOhDR5JZjGEJfHKqd5288WGzoucGJPSe251IOxtd
X-Gm-Gg: AZFdTZf1idDnUyX8eTQbdYi32D4vCnlui4n37GJBMFIBQMyQ0j7JeuRfEtwVH3eGYD6
	7y+LsqsVfXpIAOGVcg9aHnFH56o70zNQKpBiKjwbwIgi39KOcoDvBK8XcImA6u0ykr/3ohXUdwo
	g/k5Dh4fOtJrvN/dNK3yJytTxaaY8ru4/VZ7H5I46Ojojm90ACI0OlDKBVvf3Txd+At8dG69xGc
	4yD4DVBrlny4kgs8sa6UuHp47MyxpZDReyyDPfVkq6MQ70e2flRteoMXi4MJ6qOp9RtgC4DQz8v
	gWkxg1z9fE1ZDamQd+s1K8cqDkInSUqoGM0z32TMPNEWxVVeKwA9MM880sMOMa4kBPp9sZcpCF5
	8+AZ0G2aD9KwdCWgMoa5afUzn9Qhv+OzLnpJ5OrS+pKpz1ugOWQ0QaCJdPQPBNx4Lru6DRG6KIP
	WsizJkmXanVREmkmJOw4aYPMnxIyoIVpJUku8A6meVFQkrLwVlhb4hL889u37SvwuweEqbewHLW
	NOtCe4lGQuy6uPYgy0NVqQEOntlclV4y2fbjIaBCu5VgA+GvQVtBLyMTapDOKZWh6FWMss/k6zq
	cQYGHvVJaE0hyIx7kN/fkx7VKiT/eAWQvQ7hOJWw01ldQ6sNelEpdAHSAVIAzAC7xpSixg0uNtN
	oYnI9i0UA6v8=
X-Received: by 2002:a17:907:1c93:b0:c51:9d9c:c720 with SMTP id a640c23a62f3a-c519d9cc960mr1356112266b.13.1795975669734;
        Sun, 29 Nov 2026 10:07:49 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:49 -0800 (PST)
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
Subject: [PATCH v2 06/15] media: tegra-video: Expose SoC stepwise frame size limits
Date: Sun, 29 Nov 2026 20:07:13 +0200
Message-ID: <20261129180722.142186-7-clamor95@gmail.com>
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


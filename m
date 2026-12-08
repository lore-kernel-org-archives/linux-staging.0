Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756842;
	b=w1+jSgc+dlvZDZtKqXC9nCCRMDNTONxyS1ZTQiS0LW0C5b/q0TL2fG/wGIm/Zo9xh+EL
	 vN/XG4OXalg1MjmoFeXBKEiK+zDHf//+/Zzd+7pSWD/WwybcScjutwIJy3Dj6XYI3OusD
	 CKh7w9bF/TL/qeAm6rmadLpuUXv2CEIWu06zbyt9hTy3QxVBcVP/9RGFDWXqviF2IGaLz
	 v+ZPBfL935VNiG7g1kqRWOvx2H5x+HfEHJmsZM6rpD989mUpvuCFCm5blCjnX57cioEGE
	 fhhdYRLwYE7B0nFnxYH/LZ83u6TQZ7UpvJC57nhLdmtGG1q4u4fd+M2IzzcRBPmj9tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
	b=ijOK1gzHAlr74T1rrLl6M+tctHdjFBSXFGu1jTg1XxheSnTZIhZeAOCJDk/Ngh48wgDI
	 Ix+Iy2CEOyze9NofZHOo3W5MS0zitTC0N3Tfxly5xIVUnGoULSD0cyWZE8kfhmEDemEM4
	 Dp/nukRx5mwYCCLhr3qswBEnYDOsawIOvJFnfBgyH6289sXKYX2DbUJaTnGEhHSaplgc3
	 kA7/n6C8sw4m7wAkQPl3ri2k/GliBnQbMgB5UN/6mGFAbrVjcRm2MTIzhsVRlEN7r3AZ8
	 323nAjy0VtnKBnvWMt0EQnKYdkY4T5oSiTW3RH+o2hhmrW6rPjPoPaDi0dnhD3jLZpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTovl3ab;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928C660A2610
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 928C660A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTovl3ab
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so131029a12.1
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756841; x=1797361641; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
        b=DTovl3abm221xdHh7y1ElnDB0fQ2Tctt19tj2eJSFqqHAu5WoA32E1kLzpGIquSxu6
         LkMuy4JJj3vIcQKT8uRC3Sgxpt8T66I47z3khaOqA3B/q2Y46mMROFIYJZCIecRXlO44
         P4FHLrqDIOTJ9IuqZTvkgd0R9bpnn/o9bk4qV9SCKv7ZynB/Y9WUQ2aEBfmDCM50gpub
         VFHoYYmDOXgP5D7y7ddwyL4C+HEeMKoN3Zh7GynNZgXS+IVBFOsGJ0FFQx8TVpav3oWJ
         eGPNOJ41cXObK4TsFqVFRc5aYvaNn4c1fbxn3vkhhkxECjqhwyAYXlEV3I/kSJRfOs35
         +zlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756841; x=1797361641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
        b=LZCdTL9cVkyZXPF1ioO/E+Yc7CBHyGIG+fh99RdxPSkphb4jc96PgP24A2h5kVWZLf
         1kOqz+8N275ltJteBl8JB9qjBcZEL4yTvaPeYgt9yIBnqxQ67cw1z0zapsha+Q+jOplm
         Ktt81/BKWX8qfaGjhiTXyprWs56oYc2wPSwpLUGaVgpnwWNVIalMBAUFpvPHA6vDOJ8t
         Kysz81ftU8fgBfzvyI7yfZYSAM/1LkxeeawDo3dFGPbgOpG7ohx+vhzGLtDmwO6ocBMR
         +pm1E0EU0IY3wDi5U/QVHh+/WqqqIn9dvGqxDSpjqIb91680P3s6SK95fKPHlqHzDew1
         djUA==
X-Forwarded-Encrypted: i=1; AL+hErFhsb7z8rbDwyNJ2QAmdVvhMqhJRBE1K1FHw2eXhl4Kb6WwH7CWM3c3ov/nyYYwwnftt9jmtQ2VZiHc1oIf@lists.linux.dev
X-Gm-Message-State: APuU4Z9hzPuzwtvEoMeCvZKtUASJMCG9toDAIZt0Y91Vgg03KRapzLLb
	bKH7P/To8e9fgYVvVvp+Lqf03sM5lMm3XkQh4+CogHQ+/bGQE2NzJqOa
X-Gm-Gg: AZFdTZeTaxJkUA2X070i57MlOmmtliXT51gFzvd7VSFYfHRPRv4YkKGfC3jz+uLNt2P
	B6/eaUc53Fakbd+vKuHXONWikZgDNq8Lprla728vSBGXGd5NH/2YnZjUteS1EsnohGR6ERPHdXd
	12ei5sAuuGyJCxmewg5t/uPK53O8t/KehBWFaP1z803ljJ2XH08JL3QawNw9ymZjeRVxEaw/SQ5
	uywv2tpKz7sQlB3upYfH/kFhy59auD7W7B11LcKHcSI33EK20qC5f01VFYv/Tw+3NvfdInrnI+0
	36z0yEOQfq/amaC2x5iVXjcHl8iECV2t/7klGNX6/RfceO0IrVcmwFeORar4wBurSqGVAi7QERl
	rikKU9hbxTM8jQzev+vG1fP/vf5Nr+tGhdrn6CaM9fFZWdLljnM+FHZn+gcFAourKswG4qy6Roi
	PL+gEkwdkxj1KVjqqrTYWLutK2EYpkEz8Gs3HEpNikfIbMIeEl7qqDKfMcTu1zCqAcdmiTHz4pS
	QEOKpgxvooRjVM9CXgum9QRn4qlxOztApi34zyOqH6krTkyWsQrgOlVLoyXYKey3D7deTIYFjQj
	luQcYHX1OuRIE1VT5h24lM29bfgs5AYf5Ir4twWh6hW5WKeHX8vzsYK2btH8JMhyDayi/q4NcE6
	CZVR2qyE6qg==
X-Received: by 2002:a17:907:6092:b0:c52:5bab:7470 with SMTP id a640c23a62f3a-c5596438669mr35098966b.30.1796756840938;
        Tue, 08 Dec 2026 11:07:20 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:20 -0800 (PST)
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
Subject: [PATCH v3 09/16] media: tegra-video: vi: Report stepwise frame sizes instead of querying subdev
Date: Tue,  8 Dec 2026 21:06:38 +0200
Message-ID: <20261208190645.69219-10-clamor95@gmail.com>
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

Update tegra_channel_enum_framesizes() to return frame sizes supported by
VI instead of forwarding enum_frame_size to the remote source subdevice.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b8fd5e3633c41..cc5904a577caa 100644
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


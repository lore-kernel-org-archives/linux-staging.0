Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990785;
	b=OlbgXystFbIW2aw9L1ifIHPQWD5bs7sUruOr2Eis9d7BK7TxB0YpsRI74QzjsGX+O6vO
	 Y0c+ZLwgXZhrs8mq8te77pfZXO72TVFKteUP8o2nfqZe/UoKv2+K5P/VlXYzL8UDD34ZQ
	 0RjVn1TA0/fc1hZpeSGtSxrUSWM9DvJoIEjU9Dqh/TmKvJ78VZL6NnD2zfy/Oqu3TeKmq
	 uFkEoarD5dT/zJZe8SrZ5ecDY1QMe1GwPy+v8WjQwVYYwsShLsv3rvlNzpFrZG6dGXheg
	 kXx4M/wT9IvBy6kv1uoDDdIdUyHD0t8GhLY7xv5ZFMxjjedpl6frQbapucM5kZBtJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F6CD2XmiFYQ0YK0BiadRCOkPXsr+s1McUSb/TBbDYbE=;
	b=ItrRvmk6kzRQRax0Dcwg/CumUzGqOH+hUoOl04iedeaIFiFctpb6wGjK85gJfUaZuW4S
	 ay4U/YxK46tZcAGS83rEaBiaN8QJds1C9Cg+8CAaJSyw9p2TBMwkz653WVRAEN5AIkW1+
	 oV3b68rrZJRWdeurHDCkNjQsjRkMGwehkEtMo5aMAKx5HVpA9PR9818/PUTrWfFPk7Bqg
	 S5cbymJ2EU0lrhRh2i8uXmSlDJy4KZRpBTLa0AupTDH10ldMaQh13D7n2huymb6gtnX7/
	 hcJkZ0YEyEzC75F6MnruKmj3tKLRjCkavt7h1QfvZR8VOXUqyFbJFE+q/3BcBXj7e6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQJHfXpd;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670E0606A325
	for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 12:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670E0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQJHfXpd
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso848496a12.0
        for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 04:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990784; x=1797595584; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6CD2XmiFYQ0YK0BiadRCOkPXsr+s1McUSb/TBbDYbE=;
        b=cQJHfXpdhdTHnryzaLw8bHqLz5+lk9WP4KrZAyk0wLIq1skq7mPaKn5I7C+oJYlD9Y
         vBAFz6zioE6bHl7zagBOKifyYV/izDAEEMb6pAubnkp9LzsPzlWnqemq8THaz22hdxcZ
         ChlAEMRHjCNp6mOxhXdbZkxYj5v1kUMoSbq2zCz6HqX8oUZSsQRTG3X03QaIF6ugPnq9
         zP7cMEkWFEWwCd0is5wjz3I/KAG+aftob1rLwzWzyUkt/6HcMUnl3TsSZhDUwPgoUbWh
         kp2/Rmdt4Z4FpBg88+vGWLM3P1zK+hOq9Ul2XC35WZhskWDxIWXisEDG9HhQhGK7lcJp
         j4Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990784; x=1797595584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F6CD2XmiFYQ0YK0BiadRCOkPXsr+s1McUSb/TBbDYbE=;
        b=q9ypgagUOjKG//K+KP+I8OoDJ0PkA9S8ue+8sX4ver0hrECXZ70ZKbgcUF1p8ik88b
         /lYFqxXUFysOPc0mKXmXcr+DaODACZTQKN4DRoP671m7cK5ignbLgocW9Orm4D8e3pLg
         qNUMZAYLxfmwq7K9XbZtdAgNy3KakTEwUh09KQx+JQvBtvjPYtwh5sbj758/NQZUKV67
         5SQtnos+MSz9vqKBctr2idseOH5z7sYbY91L9YOUYzTKY/5g82BwMNqANeuRLROwx8KR
         rdTotxRi7Bl3gWEHQps7vmEqwP7CnBkhqxTMeecBw4i7ucwBLYOciRaJokm3MU5DOKzx
         orzA==
X-Forwarded-Encrypted: i=1; AL+hErEPx01XR29czbx9M+OA1bV3dPZZtBBAyweSZv1hTMmJYPonomWjN50HD14KCyMj2oq/ReKutVuWqJPF5SXQ@lists.linux.dev
X-Gm-Message-State: AB4q+uFbwbpGjxnRyKNHJGMii3GmIbFEd1hXyCSVNEWmg3B9DdiHmMIb
	SViFZDUfSCs22xR6ZKVspz79VbW4PjwVBygw8JNZrb2ouMEtaplDqdNU
X-Gm-Gg: AZFdTZdv9zSxtMkMh1ugi/HKOUrqJbdC7QgRAwdHEPSFewO+kLi0LbkiJUkbsj5yiGE
	ks2Pxj9xAgfgvZtbdbziq3xh1P9TGYlI7sNIUizZRU45ncjKJCBbrDC0t42lwbALCW3oYspPxiM
	ZG9/3+ZWETi5letAgT69CZttZWVy0a3LCdeBvk6toowfL6hNRe1lnuGo806Qz9OWw0n3ACtJsa7
	NnXG2ToJZ+WMMinJDaY/jrwdAvF6SUP3X6dybInXZENFNeZoHr09PidXyyjC9RAao75AVm1oWAI
	+EGt4fID1eGxmOcCR6PyqptnE03jHMU+KMSvdw8e58yvUBE31XfBsIJWvYUjBIMnxNhbUGqEfD1
	rd6OMEAgUC1zpR50yrSRuIUP1MWbWI2XIPxSLBTFsXntTbl2bmiS8AIK0o70I/Vnw4cj0btnH8b
	1srFrslwHPOgsA11LOV4oPSmvVoOC3GnEhN768z/ynYorvfSNJpewAJv/NgkDybn0mVuhyZD19j
	i47A7n1xi0FMrTdcbz3XzpMu2gfAfAHn396zg8UyGFK7QwMNejFYHNbOPRcvyG6qoasU+2ypUcu
	afspVNRULcLD4GzJOhzSYS4xKrgBJJ7R90wRCWInRNB++qstqnrl0Yn1Ccr90mm55AV33MkvhrU
	rJazW40FnYA==
X-Received: by 2002:a05:6402:cd8d:20b0:6c0:88bd:86a3 with SMTP id 4fb4d7f45d1cf-6c16d74bdf6mr1137587a12.38.1796990783635;
        Fri, 11 Dec 2026 04:06:23 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm634140a12.15.2026.12.11.04.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:06:22 -0800 (PST)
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
Subject: [PATCH v1 2/2] staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while queue is busy
Date: Fri, 11 Dec 2026 14:05:48 +0200
Message-ID: <20261211120548.152463-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211120548.152463-1-clamor95@gmail.com>
References: <20261211120548.152463-1-clamor95@gmail.com>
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

In vi_s_ctrl(), V4L2_CID_HFLIP and V4L2_CID_VFLIP update chan->hflip and
chan->vflip unconditionally without checking whether the vb2 queue is
already busy.

On Tegra20 and Tegra30, buffer start offsets and U/V plane offsets are
derived from the active flip configuration during queue setup. If
userspace allocates buffers with flipping disabled (start_offset = 0) and
subsequently enables horizontal or vertical flip before starting
streaming, the VI/CSI hardware programs reverse DMA scan direction while
buffer DMA addresses still point to the base offset, causing the VI engine
to write backward outside the allocated buffer.

Return -EBUSY from vi_s_ctrl() when V4L2_CID_HFLIP or V4L2_CID_VFLIP is
modified while vb2_is_busy(&chan->queue) is true.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index 12b61ef5b071c..125be87deb7ba 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -916,9 +916,13 @@ static int vi_s_ctrl(struct v4l2_ctrl *ctrl)
 		chan->syncpt_timeout_retry = ctrl->val;
 		break;
 	case V4L2_CID_HFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->hflip = ctrl->val;
 		break;
 	case V4L2_CID_VFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->vflip = ctrl->val;
 		break;
 	default:
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943192;
	b=2aBtv0/KbLyDYk2NoA+NRLca0yPbbv517x3sUOvXtBOembyuwa75i30Os38zlBa6Ucvm
	 fRPaklt1A2Lf9E/TKIDzIuCJBVobDzh3ahNkd9inghjAfcK3YPC6liXQArjihfKPfGWDs
	 FvJsz766uQFyuede9zlCNm0ie343o482bFEwdt4bRdWB4KyNgGW7JXelqVvOmHnQVODTs
	 gnQqmImq5FkpP2mbkaBLUagbjzp6JvdNmaMYavX7NfZw9S99CKKinKy+x96ptUSb+CIIb
	 q4kdQiWgl9UdFtgl1YHAQC7SImG5+S0SmCLX8X2wUZVHXLWjgKuPk9ftRZxWKSZjZEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
	b=LlBHUN2e6xarV8BbOX04veZUoW6Ut/qC4OlDwXSWOOdGzmLxl/BK4UFy9yIw4d1PyCm+
	 fnHIjWqBinUzJNrwDxrp9RmC42NGwJOS9CqHW4HSBzH1KpHwAu2HSqhkgZb4XkRFy2bvI
	 3t0VnVjGCUdnghTCWIVj4qOXevQkK8H4U3yfhB96wjElxxFFP7U+w5NKi5vJWN4yHz/D6
	 0DxJZOTwHqoVheJlzrV5Bvr168sWWPq3cSzZYLqjhBskyHTP7DHS1y/6tBCmWrkBM3QNc
	 8k/YyHTzd6rqaO93hCGN4Y97no+Ec6nYc8dBDrnuLSr2H1y2V828LLeqRs7rIK0mNIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ld81MyEq;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F498606A333
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 12:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F498606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ld81MyEq
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso6464475e9.1
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 04:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943190; x=1798547990; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
        b=Ld81MyEq7gbCFRGIMulEVOTbibBxHZFdq86JBVauvM1dq/oD/7P1BR70zE0R/b4U4w
         v5shRSIdkM3mPsKnWzJIBAZ20SxohwUAs0enJo/klamuUzCPDhHE60sDlui7vZmyi3Eu
         DANQREnS/LrXNcPPIWBfL3VgW4ntZhSTs0GDoXoCRGPUyxsVb9d1N/zPXJHbz0ogyENG
         86AYxKU51Pd9Uyoz1JZfFlkw1VdPnx5epYl06X0aTMGBOWUoGOV0DKW7NOBE0+JL1Auk
         xfdQ7Tz25BPH6skEUKRw1h8nAnLjuA27aXnBstUlxaMaLzK7jhFF92MXctlNY+xsG5Ir
         qpRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943190; x=1798547990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
        b=q3WISQFozuP/BoyBvs3YXptAixl/CRz9i7aZGYZcKhrVKS3mNUfE9ny+UHQvPNnfzv
         00Cug15GqL6Zrtm2AHBM5wUlfQHMuB3fjz1APR95VYAzd6VWImv7n1qAHLTBoDKi8qP3
         rR9e+EqM7U/95VMM/nyU11uXr9BCH3JRmY79hF+BPITMsY4SA/r70s2vJKtEAE2kaGEb
         KaoX4baO6H3r2W5aorBlRh6KQTjK85hVY0p4lG9ffcuzF2YjBoYte3ficje3yHWuh9Zb
         Q4sW+Wa/t8Q5YNeVH+zoLx8qk+AS0/vEIASvFDZCGvfKKzkptm99EwC4nqEbyfbkHdw0
         niWg==
X-Forwarded-Encrypted: i=1; AL+hErELOiSj83zKX5OLVuRPxnvzXfcosj52HdfhY2WsFEFZK9D3hr23DZq7+8u1awhUp09i6MwdhSss6aI/OGjQ@lists.linux.dev
X-Gm-Message-State: AB4q+uFkATj6G/QE4v8MkIg9B02zhMVFWse5ACD8KuGS4EZcCDZdp2lG
	sECDYumTu7hHiiCfWrarD5xChlz9uVaJeroZrANWoLM/lZ5Y5r2r/Ewc
X-Gm-Gg: AZFdTZevSTiD1q20aBg7p/dMJDKGTKqx5hVTSw4qeOz2La4OeQ+tAGbEqHPUEROpbPs
	cZ92ayf1XhJR7DIqZPpaCP4VZQkETtUurjZ50BR1Kdacqt5qvOXwuXjGVN6/P8f+n2qbWg7Rm6l
	yE3qpgit7wtP04MgBoRG1CN7/oboaghBqpGhKV3263n0MpQUp2f0p860ufsJzfnVUemXjzv40c5
	9XsTM16WBNWUJ6s5iOLgUlHqSxmLBYeEwxLSfgXgH15DfZn5gfDmuqpmkTdq9S9JRaW94RkM0n7
	GGvusWMSdEU+KdSc6AspguSdb2I72KycxrvwxngjomBxd0jeG9zIoqoxoKaXdutYsjLgLlLtCSg
	r8n+xdviiLyixqSGZmNqrL9g29KPaV0FwgzhEbwEYVYmQyN6ubb930bG43TCiXTOJyw20Xq5n1P
	xCJ1gwTzbSjjT9RPq9FIFpXDJmfhQifLGm45RvntZAbh6j1H2+zDlyAAEehdAXDeWnjMlAFst7+
	pSpjHKr/g7Oa9UE36GBkX2X+Yp8S02UkyV+7LrzWNVfsw2yu8iT/2yat7Wqx27cnO60HTIMRF5O
	CpqzkosJHZYe/iqQb1YqCpUP3QrGknDK9+gQ2DCwM2FVG9xv+l9YhPWSLNdMBeK521dO+dnYYVD
	DKKIp6jabXeexIbccI91dois98cfCJUaahAVcL/2YUWMLnTyt+BQ3tUQ=
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr38752155e9.6.1797943190482;
        Tue, 22 Dec 2026 04:39:50 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm296568765e9.7.2026.12.22.04.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:39:50 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] staging: media: sunxi: cedrus: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 13:39:43 +0100
Message-ID: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Align multi-line function call arguments with the opening parenthesis in
cedrus_device_run() to match the Linux kernel coding style. Some lines
exceed 100 columns due to long V4L2 control macro names.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 .../staging/media/sunxi/cedrus/cedrus_dec.c   | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c b/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
index 9f8b0555b..48bcae4e3 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
@@ -42,48 +42,48 @@ void cedrus_device_run(void *priv)
 	switch (ctx->src_fmt.pixelformat) {
 	case V4L2_PIX_FMT_MPEG2_SLICE:
 		run.mpeg2.sequence = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_SEQUENCE);
+							      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
 		run.mpeg2.picture = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_PICTURE);
+							     V4L2_CID_STATELESS_MPEG2_PICTURE);
 		run.mpeg2.quantisation = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_QUANTISATION);
+								  V4L2_CID_STATELESS_MPEG2_QUANTISATION);
 		break;
 
 	case V4L2_PIX_FMT_H264_SLICE:
 		run.h264.decode_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_DECODE_PARAMS);
+								  V4L2_CID_STATELESS_H264_DECODE_PARAMS);
 		run.h264.pps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_PPS);
+							V4L2_CID_STATELESS_H264_PPS);
 		run.h264.scaling_matrix = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SCALING_MATRIX);
+								   V4L2_CID_STATELESS_H264_SCALING_MATRIX);
 		run.h264.slice_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SLICE_PARAMS);
+								 V4L2_CID_STATELESS_H264_SLICE_PARAMS);
 		run.h264.sps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SPS);
+							V4L2_CID_STATELESS_H264_SPS);
 		run.h264.pred_weights = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_PRED_WEIGHTS);
+								 V4L2_CID_STATELESS_H264_PRED_WEIGHTS);
 		break;
 
 	case V4L2_PIX_FMT_HEVC_SLICE:
 		run.h265.sps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SPS);
+							V4L2_CID_STATELESS_HEVC_SPS);
 		run.h265.pps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_PPS);
+							V4L2_CID_STATELESS_HEVC_PPS);
 		run.h265.slice_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
+								 V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
 		run.h265.decode_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
+								  V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
 		run.h265.scaling_matrix = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
+								   V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
 		run.h265.entry_points = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
+								 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
 		run.h265.entry_points_count = cedrus_get_num_of_controls(ctx,
-			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
+									 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
 		break;
 
 	case V4L2_PIX_FMT_VP8_FRAME:
 		run.vp8.frame_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_VP8_FRAME);
+								V4L2_CID_STATELESS_VP8_FRAME);
 		break;
 
 	default:
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400209;
	b=Qz/axZUhNUYrlkd8XjvU8sIVVE0H3GHHU1LwSmzo2DyaFg1QTNmjRAKBqIOV7eZxX5GQ
	 gVoMum/aSiZ7npFV9LLAXbTCyLX5jwa4ce6RK4vkPCRKXoeiPeUi/sGBimzw5jRocBq7E
	 /trsK6vQx+dj9DTNfmiq7OziCP0msa8MxP7BKEGR2ZlC7bBRiW29KSVjDWL9v01vVGHs5
	 Wo4FP65UAJlEe9TzSamP0phHEAQ+DU/nv0dr3eeweR3GN+IDxoAuI3dzR29ApUy4Qi5IZ
	 46fpxWo2w0MLrVOKAOXWAsqONSswqOv0kkUJ8p3am8IC/r4BXzHRh7Pr7alndmHFOrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400209;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=fJ863u0Eua7VHWCWryy91EzT09KjUi1usLQoUhoYZDo=;
	b=zZRy86G7UENnIfzfPsnaOq3YiloSDZxSOV6pTXSYqXbQwU9bXtADWV80Y+1Yy65XKkZ5
	 ipmtOJSeyea679+fJfe4ARy37yIbbrTWuOkXf+h0+4BvZHRvjwtxIGh+o4PeLOkBG34ey
	 3oCMpj6Ju4eFqZ4CusU3QUzNQbKB7qIb11uaxqeSCkttjxIwmM/vApD8M9V9ifQnim/Ws
	 o934NjjDMG6anx3/r8OLH7YVz3CCT4KFHGxW3Edmg8AhV/UTwkgBonwG+Qf/RXdoUp7q6
	 J0ApgS5iW/YxKiucTT3DCx338emZ5UqEjwZ/HtiG/9aLeqkyB1p3QblZsRvvHS0ZdGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U6MOw6gl;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F64606A31F
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 05:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U6MOw6gl
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:2404:16aa:5fc7:5f39])
	by smtp.qiye.163.com (Hmail) with ESMTP id 711b13175;
	Wed, 16 Dec 2026 13:50:04 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: andriy.shevchenko@intel.com
Cc: dawei.feng@seu.edu.cn,
	hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	andy@kernel.org,
	gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Guanxin Li <202635561@mail.sdu.edu.cn>
Subject: [PATCH v2] media: atomisp: Fix scaler descriptor leaks on setup failure
Date: Wed, 16 Dec 2026 13:50:01 +0800
Message-ID: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa27d6692a903a1kunm43fccd63218486
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTkhOVhpNHh9DHUpLHkkYHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQUlPS09BSk0aGkFOHRhMQU4dSE
	JZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=U6MOw6glFDfvzZotEuELSOL+isMItNEbWKdDbHCfWMXrZU8mku95I8ii4nO6dmpzja00F9tzIx5bHWun3gvWoEElQR18BbmJy633RtyPCrqZTr4Mqv7XrFxlkSElMwJS+pdirJYzyNCUbLCNau+vYcnm5kGDePbmQDNeVwV54Fc=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=fJ863u0Eua7VHWCWryy91EzT09KjUi1usLQoUhoYZDo=;
	h=date:mime-version:subject:message-id:from;

The single-output scaler descriptor is local to the video and capture
loaders. A failed allocation in the constructor leaves earlier arrays
allocated. After construction, both loaders can return on a scaler
allocation or binary lookup failure before destroying the descriptor.

Destroy a partially built descriptor in the constructor. In each loader,
route failures after construction to a common ERR label to destroy the
descriptor and clean up, and clear the capture scaler count if its
binary array could not be allocated.

Fixes: a49d25364dfb ("staging/atomisp: Add support for the Intel IPU v2")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
Changes in v2:
  - Route all three post-construction failures in each caller to a
    common cleanup label.
  - Correct the Fixes tag.

Link: https://lore.kernel.org/r/20261213082129.1503588-1-202635561@mail.sdu.edu.cn/

 drivers/staging/media/atomisp/pci/sh_css.c | 38 +++++++++++++---------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/sh_css.c b/drivers/staging/media/atomisp/pci/sh_css.c
index 4a182dc384ca..1d9be85900ac 100644
--- a/drivers/staging/media/atomisp/pci/sh_css.c
+++ b/drivers/staging/media/atomisp/pci/sh_css.c
@@ -4535,13 +4535,13 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 		if (!mycs->yuv_scaler_binary) {
 			mycs->num_yuv_scaler = 0;
 			err = -ENOMEM;
-			return err;
+			goto ERR;
 		}
 		mycs->is_output_stage = kzalloc_objs(bool,
 						     cas_scaler_descr.num_stage);
 		if (!mycs->is_output_stage) {
 			err = -ENOMEM;
-			return err;
+			goto ERR;
 		}
 		for (i = 0; i < cas_scaler_descr.num_stage; i++) {
 			struct ia_css_binary_descr yuv_scaler_descr;
@@ -4554,13 +4554,16 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 							     &cas_scaler_descr.vf_info[i]);
 			err = ia_css_binary_find(&yuv_scaler_descr,
 						 &mycs->yuv_scaler_binary[i]);
-			if (err) {
-				kfree(mycs->is_output_stage);
-				mycs->is_output_stage = NULL;
-				return err;
-			}
+			if (err)
+				goto ERR;
 		}
+ERR:
 		ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
+		if (err) {
+			kfree(mycs->is_output_stage);
+			mycs->is_output_stage = NULL;
+			return err;
+		}
 	}
 
 	{
@@ -5111,16 +5114,15 @@ static int load_primary_binaries(
 		mycs->yuv_scaler_binary = kzalloc_objs(struct ia_css_binary,
 						       cas_scaler_descr.num_stage);
 		if (!mycs->yuv_scaler_binary) {
+			mycs->num_yuv_scaler = 0;
 			err = -ENOMEM;
-			IA_CSS_LEAVE_ERR_PRIVATE(err);
-			return err;
+			goto ERR;
 		}
 		mycs->is_output_stage = kzalloc_objs(bool,
 						     cas_scaler_descr.num_stage);
 		if (!mycs->is_output_stage) {
 			err = -ENOMEM;
-			IA_CSS_LEAVE_ERR_PRIVATE(err);
-			return err;
+			goto ERR;
 		}
 		for (i = 0; i < cas_scaler_descr.num_stage; i++) {
 			struct ia_css_binary_descr yuv_scaler_descr;
@@ -5133,12 +5135,15 @@ static int load_primary_binaries(
 							     &cas_scaler_descr.vf_info[i]);
 			err = ia_css_binary_find(&yuv_scaler_descr,
 						 &mycs->yuv_scaler_binary[i]);
-			if (err) {
-				IA_CSS_LEAVE_ERR_PRIVATE(err);
-				return err;
-			}
+			if (err)
+				goto ERR;
 		}
+ERR:
 		ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
+		if (err) {
+			IA_CSS_LEAVE_ERR_PRIVATE(err);
+			return err;
+		}
 
 	} else {
 		capt_pp_out_info = pipe->output_info[0];
@@ -5898,6 +5903,9 @@ static int ia_css_pipe_create_cas_scaler_desc_single_output(
 		tmp_in_info = descr->internal_out_info[i];
 	}
 ERR:
+	if (err)
+		ia_css_pipe_destroy_cas_scaler_desc(descr);
+
 	ia_css_debug_dtrace(IA_CSS_DEBUG_TRACE_PRIVATE,
 			    "ia_css_pipe_create_cas_scaler_desc() leave, err=%d\n",
 			    err);
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904058;
	b=O/3kfcMl4CX8kVVowxsIqdfo6xPIGWcAZycrhWIXVzJTX5xV5VEcHOupE0VTfh+1+ls/
	 akMLEGoS7f9e22GnuscFomXy6RDKnjHAleeQi/W+/ATZtktSUxtqGfbf7QAzGdB/a0JCZ
	 0nNbbFQd5mrna1LO+yIjMvPJbZ0tAvfc24FP1Mr0twVpU3UQB5JI2Hu2WWI4no7IvGOBr
	 AidAom3aHBrfBVXygI7wA9IA5/SYWIN98RgD3oK098W7Quu0kgzs/aFb96LdStLmjeSp5
	 UPIBZcSkj8HSUqUOkt5W+rsl3paPV5NBBKaZtwdu9UONZT7JGoV+kuaT9hbvTQ6anEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904058;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=B7dihcTL2DnXlPGXcvFjui2QMPwakFekm5ajBrTcCTo=;
	b=3KZkj15cDRgXNh6dX/gLMn4OefCpM3JPInvm0v/k+SAD1RfR+uuG7Kws5kJ87HlisE+e
	 tDCumAfSjBKOWvc7CMCkUPjb/bBUcS9kgn5ICqFF8uHkx9w9rIzbK2f+4bFV2hIHfH2/d
	 o97bxkelIktv2+bb2EO1NFIGf4yehtwhFt7ZceYGkI+5HzkaknFNVTe+S89Dbzz4+dmZC
	 xPTQpaBPXzGEV2w/DixKa5WhXug0iNTZOeQnNzbc0jVdaXR1X/qEi0seUppkuv/SuOK2N
	 bE/uS9Y16AaDKDaMCaqmXjO485dJClptPRtKxo3/3PaYD02RQFB+LhLzSYWPHWUHLqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PuAwkAs6;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF5A606A336
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 01:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF5A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PuAwkAs6
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:849:2643:8365:5f18])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71c2a1d0d;
	Tue, 22 Dec 2026 09:47:32 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: andriy.shevchenko@intel.com
Cc: error27@gmail.com,
	dawei.feng@seu.edu.cn,
	hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	andy@kernel.org,
	gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Guanxin Li <202635561@mail.sdu.edu.cn>
Subject: [PATCH v3 1/2] media: atomisp: Fix scaler descriptor leaks on setup failure
Date: Tue, 22 Dec 2026 09:47:27 +0800
Message-ID: <20261222014728.2002253-1-202635561@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa29b6eafb003a1kunm6b4b2f3611a07b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHkJMVk5ITx1IQkJPGkhKGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQUNPQkFJTU9IQUNITU5BTh1KQ1
	lXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=PuAwkAs6xLohIKeN7zONcNuIu26pW7PkuJeDK+gzNpqPrXZtBmGpXNGEokVRAmXBLlUINlWtV6AYEuTP5cT67mdQXEZhm8EnPrDldoz6IN/mFeWsdxTf/2kGkIbrJ83fMnqoK1Jcw7csfML5iQpbQPUFQAGI3SoCYYhW/yqDyi4=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=B7dihcTL2DnXlPGXcvFjui2QMPwakFekm5ajBrTcCTo=;
	h=date:mime-version:subject:message-id:from;

If allocation of a single-output scaler descriptor fails, the arrays
allocated so far are leaked. The video and primary capture loaders
can also return after a scaler allocation or binary lookup fails
without destroying their local descriptor.

Unwind the constructor allocations in reverse order. Destroy the
descriptor on failure in both loaders and free the video output-stage
array first if the binary lookup failed. Clear the capture scaler
count if its binary array could not be allocated, so that the unload
path does not index a NULL array.

Fixes: a49d25364dfb ("staging/atomisp: Add support for the Intel IPU v2")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
Changes in v3:
 - Unwind the constructor allocations in reverse order and use named
   cleanup labels in the video and primary capture loaders.
 - Move the remaining ERR label renames into a separate follow-up.

Changes in v2:
 - Consolidate post-construction cleanup and correct the Fixes tag.

An experimental static analyzer flagged the error paths. The findings
were reviewed manually. The leak has not been reproduced at runtime and
the change has not been tested on AtomISP hardware.

 drivers/staging/media/atomisp/pci/sh_css.c | 68 ++++++++++++++--------
 1 file changed, 43 insertions(+), 25 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/sh_css.c b/drivers/staging/media/atomisp/pci/sh_css.c
index 4a182dc..195f8c1 100644
--- a/drivers/staging/media/atomisp/pci/sh_css.c
+++ b/drivers/staging/media/atomisp/pci/sh_css.c
@@ -4443,6 +4443,7 @@ ia_css_pipe_check_format(struct ia_css_pipe *pipe,
 
 static int load_video_binaries(struct ia_css_pipe *pipe)
 {
+	struct ia_css_cas_binary_descr cas_scaler_descr = { };
 	struct ia_css_frame_info video_in_info, tnr_info,
 		       *video_vf_info, video_bds_out_info, *pipe_out_info, *pipe_vf_out_info;
 	bool online;
@@ -4516,8 +4517,6 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 	/* we build up the pipeline starting at the end */
 	/* YUV post-processing if needed */
 	if (need_scaler) {
-		struct ia_css_cas_binary_descr cas_scaler_descr = { };
-
 		/* NV12 is the common format that is supported by both */
 		/* yuv_scaler and the video_xx_isp2_min binaries. */
 		video_bin_out_info.format = IA_CSS_FRAME_FORMAT_NV12;
@@ -4535,13 +4534,13 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 		if (!mycs->yuv_scaler_binary) {
 			mycs->num_yuv_scaler = 0;
 			err = -ENOMEM;
-			return err;
+			goto err_destroy_scaler_desc;
 		}
 		mycs->is_output_stage = kzalloc_objs(bool,
 						     cas_scaler_descr.num_stage);
 		if (!mycs->is_output_stage) {
 			err = -ENOMEM;
-			return err;
+			goto err_destroy_scaler_desc;
 		}
 		for (i = 0; i < cas_scaler_descr.num_stage; i++) {
 			struct ia_css_binary_descr yuv_scaler_descr;
@@ -4554,11 +4553,8 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 							     &cas_scaler_descr.vf_info[i]);
 			err = ia_css_binary_find(&yuv_scaler_descr,
 						 &mycs->yuv_scaler_binary[i]);
-			if (err) {
-				kfree(mycs->is_output_stage);
-				mycs->is_output_stage = NULL;
-				return err;
-			}
+			if (err)
+				goto err_free_output_stage;
 		}
 		ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 	}
@@ -4734,6 +4730,13 @@ static int load_video_binaries(struct ia_css_pipe *pipe)
 	}
 	IA_CSS_LEAVE_PRIVATE("");
 	return 0;
+
+err_free_output_stage:
+	kfree(mycs->is_output_stage);
+	mycs->is_output_stage = NULL;
+err_destroy_scaler_desc:
+	ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
+	return err;
 }
 
 static int
@@ -5004,6 +5007,7 @@ static int set_num_primary_stages(unsigned int *num,
 static int load_primary_binaries(
     struct ia_css_pipe *pipe)
 {
+	struct ia_css_cas_binary_descr cas_scaler_descr = { };
 	bool online = false;
 	bool need_pp = false;
 	bool need_isp_copy_binary = false;
@@ -5096,8 +5100,6 @@ static int load_primary_binaries(
 						 pipe_out_info->res);
 
 	if (need_extra_yuv_scaler) {
-		struct ia_css_cas_binary_descr cas_scaler_descr = { };
-
 		err = ia_css_pipe_create_cas_scaler_desc_single_output(
 			  &capt_pp_out_info,
 			  pipe_out_info,
@@ -5111,16 +5113,15 @@ static int load_primary_binaries(
 		mycs->yuv_scaler_binary = kzalloc_objs(struct ia_css_binary,
 						       cas_scaler_descr.num_stage);
 		if (!mycs->yuv_scaler_binary) {
+			mycs->num_yuv_scaler = 0;
 			err = -ENOMEM;
-			IA_CSS_LEAVE_ERR_PRIVATE(err);
-			return err;
+			goto err_destroy_scaler_desc;
 		}
 		mycs->is_output_stage = kzalloc_objs(bool,
 						     cas_scaler_descr.num_stage);
 		if (!mycs->is_output_stage) {
 			err = -ENOMEM;
-			IA_CSS_LEAVE_ERR_PRIVATE(err);
-			return err;
+			goto err_destroy_scaler_desc;
 		}
 		for (i = 0; i < cas_scaler_descr.num_stage; i++) {
 			struct ia_css_binary_descr yuv_scaler_descr;
@@ -5133,10 +5134,8 @@ static int load_primary_binaries(
 							     &cas_scaler_descr.vf_info[i]);
 			err = ia_css_binary_find(&yuv_scaler_descr,
 						 &mycs->yuv_scaler_binary[i]);
-			if (err) {
-				IA_CSS_LEAVE_ERR_PRIVATE(err);
-				return err;
-			}
+			if (err)
+				goto err_destroy_scaler_desc;
 		}
 		ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 
@@ -5257,6 +5256,11 @@ static int load_primary_binaries(
 	}
 
 	return 0;
+
+err_destroy_scaler_desc:
+	ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
+	IA_CSS_LEAVE_ERR_PRIVATE(err);
+	return err;
 }
 
 static int
@@ -5823,31 +5827,31 @@ static int ia_css_pipe_create_cas_scaler_desc_single_output(
 				      descr->num_stage);
 	if (!descr->in_info) {
 		err = -ENOMEM;
-		goto ERR;
+		goto out_trace;
 	}
 	descr->internal_out_info = kmalloc_objs(*descr->internal_out_info,
 						descr->num_stage);
 	if (!descr->internal_out_info) {
 		err = -ENOMEM;
-		goto ERR;
+		goto err_free_in_info;
 	}
 	descr->out_info = kmalloc_objs(*descr->out_info,
 				       descr->num_stage);
 	if (!descr->out_info) {
 		err = -ENOMEM;
-		goto ERR;
+		goto err_free_internal_out_info;
 	}
 	descr->vf_info = kmalloc_objs(*descr->vf_info,
 				      descr->num_stage);
 	if (!descr->vf_info) {
 		err = -ENOMEM;
-		goto ERR;
+		goto err_free_out_info;
 	}
 	descr->is_output_stage = kmalloc_objs(*descr->is_output_stage,
 					      descr->num_stage);
 	if (!descr->is_output_stage) {
 		err = -ENOMEM;
-		goto ERR;
+		goto err_free_vf_info;
 	}
 
 	tmp_in_info = *in_info;
@@ -5897,7 +5901,21 @@ static int ia_css_pipe_create_cas_scaler_desc_single_output(
 		}
 		tmp_in_info = descr->internal_out_info[i];
 	}
-ERR:
+	goto out_trace;
+
+err_free_vf_info:
+	kfree(descr->vf_info);
+	descr->vf_info = NULL;
+err_free_out_info:
+	kfree(descr->out_info);
+	descr->out_info = NULL;
+err_free_internal_out_info:
+	kfree(descr->internal_out_info);
+	descr->internal_out_info = NULL;
+err_free_in_info:
+	kfree(descr->in_info);
+	descr->in_info = NULL;
+out_trace:
 	ia_css_debug_dtrace(IA_CSS_DEBUG_TRACE_PRIVATE,
 			    "ia_css_pipe_create_cas_scaler_desc() leave, err=%d\n",
 			    err);

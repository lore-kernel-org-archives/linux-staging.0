Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904060;
	b=uMSs5QjU3rHrcM2pOr8BY3Gcph1NJw1MFCjncq6fg0LWGbhwN+gU8WkLQua0vCor1AqH
	 7ckJ6Ev2YyWdjdyhe6j1UxYr/fI6ZFciNQiI0bh+qGnaTColzLEiMlrM6TfaZ1aiiE4Vx
	 dhoKN95eyTHA1FBquB0DKYIRITfUvwLxJuL9Vv8NrUse57kpjdeRe29qM5OfAIzKwnpgC
	 2ydtdGg3EwPZQlLxw0pp8nypkaU6GATN/ECu5lDUwIPQcG2Qe8moSOOGvCcZwxHTSf95P
	 kDWCf+enisNMbDzMbxKn96+LmIuoynLLwyGn0NTKyXOllLw2+Hi+L8zuKBYwpYNfroQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904060;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/E6Nhcd2qx0n7lmEm/tOKusP7F5AJGEhu7OjIR4VZ8g=;
	b=Y3I4uDwd8jNF8vv0T/1qo5Mc9Zix7QpjqMaJJiUL9fPz0aGZbVbfORINXnSZzygNqoie
	 4Crahump+XHR4S9FX2R/E02j4zt8aiGUbhmsmz9n7BPg1ipjvv/xybgeuXrfCUnevmapS
	 hrFRyt1xXu4i2EHe+7A4SJlgU6JTnfPEo1PlB1metTJDNN9X0JFLV/FJVnU5mWSkxYCpw
	 k+QATwTQ4MfxBKApjonSZ/GCQ6luErtzlkuEElk8/jZ1YGDsVNeG7ntzrPAgP3MYWWTTm
	 ASLQ/VSRwiDuVgaf7sVT/IfLBahei7w0qBWQ2G8aRugeE05on+bRzzXXPnlKluo+etg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=SNAyaWlq;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634DE606A687
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 01:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634DE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=SNAyaWlq
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:849:2643:8365:5f18])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71c2a1da1;
	Tue, 22 Dec 2026 09:47:36 +0800 (GMT+08:00)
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
Subject: [PATCH v3 2/2] media: atomisp: Name the remaining ERR labels in sh_css.c
Date: Tue, 22 Dec 2026 09:47:28 +0800
Message-ID: <20261222014728.2002253-2-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222014728.2002253-1-202635561@mail.sdu.edu.cn>
References: <20261222014728.2002253-1-202635561@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa29b6ebecf03a1kunm6b4b2f3611a08a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQh1DVkkeTUNNGUoaQktOGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQUNPQkFJTU9IQUNITU5BTh1KQ1
	lXWRYaDxIVHRRZQVlPS0hVSktJQkNDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=SNAyaWlqI/ojLcSzI3l8APzRJWPPZ05P6JMy4g0FL0cWKeS1Z5fw62223CKDGwhrC6bcvhiRiLBkpQZaHS+00eipjwXjsgUht4i37n6kjsJv51cilCium57AUSK8aHwR0Tc9C9Jooaf94vvwvzWwZicvh7Ud8hCBAVawI8SFsrQ=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=/E6Nhcd2qx0n7lmEm/tOKusP7F5AJGEhu7OjIR4VZ8g=;
	h=date:mime-version:subject:message-id:from;

Several functions in sh_css.c jump to ERR to trace the return value.
The YUV post-processing loader also cleans up the scaler descriptor
when scaling is enabled. Stream creation registers a working stream
on success or destroys it on the other paths through its final block.

Name these labels after the work performed at each exit.

Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
---
Changes in v3:
 - New follow-up covering the remaining uppercase ERR labels in sh_css.c.

 drivers/staging/media/atomisp/pci/sh_css.c | 114 ++++++++++-----------
 1 file changed, 57 insertions(+), 57 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/sh_css.c b/drivers/staging/media/atomisp/pci/sh_css.c
index 195f8c1..54e47e9 100644
--- a/drivers/staging/media/atomisp/pci/sh_css.c
+++ b/drivers/staging/media/atomisp/pci/sh_css.c
@@ -1664,7 +1664,7 @@ create_host_pipeline(struct ia_css_stream *stream)
 		     stream->config.mode != IA_CSS_INPUT_MODE_MEMORY)) {
 			err = alloc_continuous_frames(main_pipe, true);
 			if (err)
-				goto ERR;
+				goto out_trace;
 		}
 	}
 
@@ -1672,7 +1672,7 @@ create_host_pipeline(struct ia_css_stream *stream)
 	if (!IS_ISP2401 || main_pipe->config.mode != IA_CSS_PIPE_MODE_COPY) {
 		err = allocate_mipi_frames(main_pipe, &stream->info);
 		if (err)
-			goto ERR;
+			goto out_trace;
 	}
 
 	switch (pipe_id) {
@@ -1684,7 +1684,7 @@ create_host_pipeline(struct ia_css_stream *stream)
 
 		err = create_host_preview_pipeline(main_pipe);
 		if (err)
-			goto ERR;
+			goto out_trace;
 
 		break;
 
@@ -1696,7 +1696,7 @@ create_host_pipeline(struct ia_css_stream *stream)
 
 		err = create_host_video_pipeline(main_pipe);
 		if (err)
-			goto ERR;
+			goto out_trace;
 
 		break;
 
@@ -1708,7 +1708,7 @@ create_host_pipeline(struct ia_css_stream *stream)
 	case IA_CSS_PIPE_ID_YUVPP:
 		err = create_host_yuvpp_pipeline(main_pipe);
 		if (err)
-			goto ERR;
+			goto out_trace;
 
 		break;
 
@@ -1716,19 +1716,19 @@ create_host_pipeline(struct ia_css_stream *stream)
 		err = -EINVAL;
 	}
 	if (err)
-		goto ERR;
+		goto out_trace;
 
 	if (copy_pipe) {
 		err = create_host_copy_pipeline(copy_pipe, max_input_width,
 						main_pipe->continuous_frames[0]);
 		if (err)
-			goto ERR;
+			goto out_trace;
 	}
 
 	if (capture_pipe) {
 		err = create_host_capture_pipeline(capture_pipe);
 		if (err)
-			goto ERR;
+			goto out_trace;
 	}
 
 	/* DH regular multi pipe - not continuous mode: create the next pipelines too */
@@ -1753,11 +1753,11 @@ create_host_pipeline(struct ia_css_stream *stream)
 				err = -EINVAL;
 			}
 			if (err)
-				goto ERR;
+				goto out_trace;
 		}
 	}
 
-ERR:
+out_trace:
 	IA_CSS_LEAVE_ERR_PRIVATE(err);
 	return err;
 }
@@ -3049,20 +3049,20 @@ static int create_host_video_pipeline(struct ia_css_pipe *pipe)
 		err = init_in_frameinfo_memory_defaults(pipe, in_frame,
 							IA_CSS_FRAME_FORMAT_RAW);
 		if (err)
-			goto ERR;
+			goto out_trace;
 	}
 
 	out_frame->data = 0;
 	err = init_out_frameinfo_defaults(pipe, out_frame, 0);
 	if (err)
-		goto ERR;
+		goto out_trace;
 
 	if (pipe->enable_viewfinder[IA_CSS_PIPE_OUTPUT_STAGE_0]) {
 		vf_frame = &pipe->vf_frame_struct;
 		vf_frame->data = 0;
 		err = init_vf_frameinfo_defaults(pipe, vf_frame, 0);
 		if (err)
-			goto ERR;
+			goto out_trace;
 	}
 
 	copy_binary  = &pipe->pipe_settings.video.copy_binary;
@@ -3084,7 +3084,7 @@ static int create_host_video_pipeline(struct ia_css_pipe *pipe)
 		err = ia_css_pipeline_create_and_add_stage(me, &stage_desc,
 							   &copy_stage);
 		if (err)
-			goto ERR;
+			goto out_trace;
 		in_frame = me->stages->args.out_frame[0];
 	} else if (pipe->stream->config.continuous) {
 		if (IS_ISP2401)
@@ -3114,7 +3114,7 @@ static int create_host_video_pipeline(struct ia_css_pipe *pipe)
 	err = ia_css_pipeline_create_and_add_stage(me, &stage_desc,
 						   &video_stage);
 	if (err)
-		goto ERR;
+		goto out_trace;
 
 	/* If we use copy iso video, the input must be yuv iso raw */
 	if (video_stage) {
@@ -3130,7 +3130,7 @@ static int create_host_video_pipeline(struct ia_css_pipe *pipe)
 		err = add_vf_pp_stage(pipe, in_frame, vf_frame, vf_pp_binary,
 				      &vf_pp_stage);
 		if (err)
-			goto ERR;
+			goto out_trace;
 	}
 	if (video_stage) {
 		int frm;
@@ -3171,7 +3171,7 @@ static int create_host_video_pipeline(struct ia_css_pipe *pipe)
 	ia_css_pipeline_finalize_stages(&pipe->pipeline,
 					pipe->stream->config.continuous);
 
-ERR:
+out_trace:
 	IA_CSS_LEAVE_ERR_PRIVATE(err);
 	return err;
 }
@@ -3231,7 +3231,7 @@ create_host_preview_pipeline(struct ia_css_pipe *pipe)
 		err = init_in_frameinfo_memory_defaults(pipe, &me->in_frame,
 							IA_CSS_FRAME_FORMAT_RAW);
 		if (err)
-			goto ERR;
+			goto out_trace;
 
 		in_frame = &me->in_frame;
 	} else {
@@ -3239,7 +3239,7 @@ create_host_preview_pipeline(struct ia_css_pipe *pipe)
 	}
 	err = init_out_frameinfo_defaults(pipe, &me->out_frame[0], 0);
 	if (err)
-		goto ERR;
+		goto out_trace;
 	out_frame = &me->out_frame[0];
 
 	copy_binary    = &pipe->pipe_settings.preview.copy_binary;
@@ -3254,7 +3254,7 @@ create_host_preview_pipeline(struct ia_css_pipe *pipe)
 		err = ia_css_pipeline_create_and_add_stage(me, &stage_desc,
 							   &copy_stage);
 		if (err)
-			goto ERR;
+			goto out_trace;
 		in_frame = me->stages->args.out_frame[0];
 	} else if (pipe->stream->config.continuous) {
 		if (IS_ISP2401) {
@@ -3281,7 +3281,7 @@ create_host_preview_pipeline(struct ia_css_pipe *pipe)
 	err = ia_css_pipeline_create_and_add_stage(me, &stage_desc,
 						   &preview_stage);
 	if (err)
-		goto ERR;
+		goto out_trace;
 	/* If we use copy iso preview, the input must be yuv iso raw */
 	preview_stage->args.copy_vf =
 	    preview_binary->info->sp.pipeline.mode == IA_CSS_BINARY_MODE_COPY;
@@ -3299,13 +3299,13 @@ create_host_preview_pipeline(struct ia_css_pipe *pipe)
 		err = add_vf_pp_stage(pipe, in_frame, out_frame, vf_pp_binary,
 				      &vf_pp_stage);
 		if (err)
-			goto ERR;
+			goto out_trace;
 	}
 
 	pipe->pipeline.acquire_isp_each_stage = false;
 	ia_css_pipeline_finalize_stages(&pipe->pipeline, pipe->stream->config.continuous);
 
-ERR:
+out_trace:
 	IA_CSS_LEAVE_ERR_PRIVATE(err);
 	return err;
 }
@@ -4925,17 +4925,17 @@ static int load_copy_binaries(struct ia_css_pipe *pipe)
 
 	err = ia_css_frame_check_info(&pipe->output_info[0]);
 	if (err)
-		goto ERR;
+		goto out_trace;
 
 	err = verify_copy_out_frame_format(pipe);
 	if (err)
-		goto ERR;
+		goto out_trace;
 
 	err = load_copy_binary(pipe,
 			       &pipe->pipe_settings.capture.copy_binary,
 			       NULL);
 
-ERR:
+out_trace:
 	IA_CSS_LEAVE_ERR_PRIVATE(err);
 	return err;
 }
@@ -5986,31 +5986,31 @@ ia_css_pipe_create_cas_scaler_desc(struct ia_css_pipe *pipe,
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
+		goto out_trace;
 	}
 	descr->out_info = kmalloc_objs(*descr->out_info,
 				       descr->num_stage);
 	if (!descr->out_info) {
 		err = -ENOMEM;
-		goto ERR;
+		goto out_trace;
 	}
 	descr->vf_info = kmalloc_objs(*descr->vf_info,
 				      descr->num_stage);
 	if (!descr->vf_info) {
 		err = -ENOMEM;
-		goto ERR;
+		goto out_trace;
 	}
 	descr->is_output_stage = kmalloc_objs(*descr->is_output_stage,
 					      descr->num_stage);
 	if (!descr->is_output_stage) {
 		err = -ENOMEM;
-		goto ERR;
+		goto out_trace;
 	}
 
 	for (i = 0; i < IA_CSS_PIPE_MAX_OUTPUT_STAGE; i++) {
@@ -6075,7 +6075,7 @@ ia_css_pipe_create_cas_scaler_desc(struct ia_css_pipe *pipe,
 		}
 		tmp_in_info = descr->internal_out_info[i];
 	}
-ERR:
+out_trace:
 	ia_css_debug_dtrace(IA_CSS_DEBUG_TRACE_PRIVATE,
 			    "ia_css_pipe_create_cas_scaler_desc() leave, err=%d\n",
 			    err);
@@ -6119,12 +6119,12 @@ load_yuvpp_binaries(struct ia_css_pipe *pipe)
 	assert(pipe->mode == IA_CSS_PIPE_ID_YUVPP);
 
 	if (pipe->pipe_settings.yuvpp.copy_binary.info)
-		goto ERR;
+		goto out_cleanup_scaler_desc;
 
 	/* Set both must_be_raw and must_be_yuv to false then yuvpp can take rgb inputs */
 	err = ia_css_util_check_input(&pipe->stream->config, false, false);
 	if (err)
-		goto ERR;
+		goto out_cleanup_scaler_desc;
 
 	mycs = &pipe->pipe_settings.yuvpp;
 
@@ -6133,7 +6133,7 @@ load_yuvpp_binaries(struct ia_css_pipe *pipe)
 			err = ia_css_util_check_vf_out_info(&pipe->output_info[i],
 							    &pipe->vf_output_info[i]);
 			if (err)
-				goto ERR;
+				goto out_cleanup_scaler_desc;
 		}
 		vf_pp_in_info[i] = NULL;
 	}
@@ -6148,20 +6148,20 @@ load_yuvpp_binaries(struct ia_css_pipe *pipe)
 		err = ia_css_pipe_create_cas_scaler_desc(pipe,
 							 &cas_scaler_descr);
 		if (err)
-			goto ERR;
+			goto out_cleanup_scaler_desc;
 		mycs->num_output = cas_scaler_descr.num_output_stage;
 		mycs->num_yuv_scaler = cas_scaler_descr.num_stage;
 		mycs->yuv_scaler_binary = kzalloc_objs(struct ia_css_binary,
 						       cas_scaler_descr.num_stage);
 		if (!mycs->yuv_scaler_binary) {
 			err = -ENOMEM;
-			goto ERR;
+			goto out_cleanup_scaler_desc;
 		}
 		mycs->is_output_stage = kzalloc_objs(bool,
 						     cas_scaler_descr.num_stage);
 		if (!mycs->is_output_stage) {
 			err = -ENOMEM;
-			goto ERR;
+			goto out_cleanup_scaler_desc;
 		}
 		for (i = 0; i < cas_scaler_descr.num_stage; i++) {
 			mycs->is_output_stage[i] = cas_scaler_descr.is_output_stage[i];
@@ -6174,7 +6174,7 @@ load_yuvpp_binaries(struct ia_css_pipe *pipe)
 			err = ia_css_binary_find(&yuv_scaler_descr,
 						 &mycs->yuv_scaler_binary[i]);
 			if (err)
-				goto ERR;
+				goto out_cleanup_scaler_desc;
 		}
 		ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 	} else {
@@ -6215,7 +6215,7 @@ load_yuvpp_binaries(struct ia_css_pipe *pipe)
 				       next_binary);
 
 		if (err)
-			goto ERR;
+			goto out_cleanup_scaler_desc;
 
 		/*
 		 * NOTES
@@ -6260,7 +6260,7 @@ load_yuvpp_binaries(struct ia_css_pipe *pipe)
 	mycs->vf_pp_binary = kzalloc_objs(struct ia_css_binary, mycs->num_vf_pp);
 	if (!mycs->vf_pp_binary) {
 		err = -ENOMEM;
-		goto ERR;
+		goto out_cleanup_scaler_desc;
 	}
 
 	{
@@ -6272,12 +6272,12 @@ load_yuvpp_binaries(struct ia_css_pipe *pipe)
 								&vf_pp_descr, vf_pp_in_info[i], &pipe->vf_output_info[i]);
 				err = ia_css_binary_find(&vf_pp_descr, &mycs->vf_pp_binary[i]);
 				if (err)
-					goto ERR;
+					goto out_cleanup_scaler_desc;
 			}
 		}
 	}
 
-ERR:
+out_cleanup_scaler_desc:
 	if (need_scaler)
 		ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);
 
@@ -8005,7 +8005,7 @@ ia_css_stream_create(const struct ia_css_stream_config *stream_config,
 
 	err = ia_css_stream_isp_parameters_init(curr_stream);
 	if (err)
-		goto ERR;
+		goto out_register_or_destroy_stream;
 	IA_CSS_LOG("isp_params_configs: %p", curr_stream->isp_params_configs);
 
 	/* sensor binning */
@@ -8049,19 +8049,19 @@ ia_css_stream_create(const struct ia_css_stream_config *stream_config,
 						 false);
 			if (!capture_pipe) {
 				err = -EINVAL;
-				goto ERR;
+				goto out_register_or_destroy_stream;
 			}
 		}
 		/* We do not support preview and video pipe at the same time */
 		if (preview_pipe && video_pipe) {
 			err = -EINVAL;
-			goto ERR;
+			goto out_register_or_destroy_stream;
 		}
 
 		if (preview_pipe && !preview_pipe->pipe_settings.preview.copy_pipe) {
 			err = create_pipe(IA_CSS_PIPE_MODE_CAPTURE, &copy_pipe, true);
 			if (err)
-				goto ERR;
+				goto out_register_or_destroy_stream;
 			ia_css_pipe_config_defaults(&copy_pipe->config);
 			preview_pipe->pipe_settings.preview.copy_pipe = copy_pipe;
 			copy_pipe->stream = curr_stream;
@@ -8072,7 +8072,7 @@ ia_css_stream_create(const struct ia_css_stream_config *stream_config,
 		if (video_pipe && !video_pipe->pipe_settings.video.copy_pipe) {
 			err = create_pipe(IA_CSS_PIPE_MODE_CAPTURE, &copy_pipe, true);
 			if (err)
-				goto ERR;
+				goto out_register_or_destroy_stream;
 			ia_css_pipe_config_defaults(&copy_pipe->config);
 			video_pipe->pipe_settings.video.copy_pipe = copy_pipe;
 			copy_pipe->stream = curr_stream;
@@ -8092,7 +8092,7 @@ ia_css_stream_create(const struct ia_css_stream_config *stream_config,
 			effective_res.width,
 			effective_res.height);
 		if (err)
-			goto ERR;
+			goto out_register_or_destroy_stream;
 
 		/* sensor binning per pipe */
 		if (sensor_binning_changed)
@@ -8107,7 +8107,7 @@ ia_css_stream_create(const struct ia_css_stream_config *stream_config,
 
 		err = sh_css_pipe_load_binaries(curr_pipe);
 		if (err)
-			goto ERR;
+			goto out_register_or_destroy_stream;
 
 		/* handle each pipe */
 		pipe_info = &curr_pipe->info;
@@ -8115,7 +8115,7 @@ ia_css_stream_create(const struct ia_css_stream_config *stream_config,
 			err = sh_css_pipe_get_output_frame_info(curr_pipe,
 								&pipe_info->output_info[j], j);
 			if (err)
-				goto ERR;
+				goto out_register_or_destroy_stream;
 		}
 
 		if (!spcopyonly) {
@@ -8129,17 +8129,17 @@ ia_css_stream_create(const struct ia_css_stream_config *stream_config,
 								   &curr_pipe->config);
 
 			if (err)
-				goto ERR;
+				goto out_register_or_destroy_stream;
 			err = sh_css_pipe_get_grid_info(curr_pipe,
 							&pipe_info->grid_info);
 			if (err)
-				goto ERR;
+				goto out_register_or_destroy_stream;
 			for (j = 0; j < IA_CSS_PIPE_MAX_OUTPUT_STAGE; j++) {
 				sh_css_pipe_get_viewfinder_frame_info(curr_pipe,
 								      &pipe_info->vf_output_info[j],
 								      j);
 				if (err)
-					goto ERR;
+					goto out_register_or_destroy_stream;
 			}
 		}
 
@@ -8152,7 +8152,7 @@ ia_css_stream_create(const struct ia_css_stream_config *stream_config,
 	err = map_sp_threads(curr_stream, true);
 	if (err) {
 		IA_CSS_LOG("map_sp_threads: return_err=%d", err);
-		goto ERR;
+		goto out_register_or_destroy_stream;
 	}
 
 	for (i = 0; i < num_pipes; i++) {
@@ -8164,13 +8164,13 @@ ia_css_stream_create(const struct ia_css_stream_config *stream_config,
 	err = create_host_pipeline_structure(curr_stream);
 	if (err) {
 		IA_CSS_LOG("create_host_pipeline_structure: return_err=%d", err);
-		goto ERR;
+		goto out_register_or_destroy_stream;
 	}
 
 	/* assign curr_stream */
 	*stream = curr_stream;
 
-ERR:
+out_register_or_destroy_stream:
 	if (!err) {
 		/* working mode: enter into the seed list */
 		if (my_css_save.mode == sh_css_mode_working) {

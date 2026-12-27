Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798381710;
	b=vki6g2DJ1BTHIa3WjAmgrereuSwA+z/yJFMZS3fEIuhybj5tHumaKyqX/80CF+GJUAbj
	 Yhnj0DLsjfdSKKtAJdzsrzCquWnOCAQ1R/qlfhoidqswwKLsYgJkxGVJ2AK5rZE//rve2
	 cKazMDa6mgLQLzzwy0QXD42/0Jjkwk1gj2KjGdbOgDsRVgijtop8bOPejqaGdQ5V9nwe8
	 FngT93xP2NZMDj9SH0v90545bmYmDfw0znmGhPt5cMmG800HZermBnm7NehrERTHVEJnP
	 JP6x/KeudX00lr27urVtxON8SPIaUDPGmtjUqyFpBDwNWJ1+fYkn9NZbCSZr96zzSqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381710;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WXAYHrVxyu0qXtUEuVpAbkTJw/BvOLGApeuPixsmnC4=;
	b=xhajNiPtAIM6HizKsRZHotdWquw1JW624bXtHSVN1EWUhzvSuZ4TGchRvfdKyG7WtC0Z
	 5+KXQyFLcw8FggVSXO4HYevDhxD6Y30TD9VaTkHdYKy0BkN3HY9yTyYN+/zXbL3ig11hD
	 xujri19A+bKX/NEjzM62+yPTIwEGcCejF4qKNqvLz3qp+DV0Q3skUlQVjLg55Bk7K4Z9+
	 MH+2RRcWp9g+1fddwsS54eicEINKdt9JgkwwT3Pba3HI5hLtXQPq6FCTtKAQPD8GU7CNX
	 ozbomgwrwMb4+khgtSORDq6dNgjp2FERdgv5TlB8Mq20s4OF70IXE+XQD09HFaMr4kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzBniaVk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60630606A323;
	Sun, 27 Dec 2026 14:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzBniaVk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798381710;
	b=WSeEWHwjVAzL3BzRvFfiwraJVdi9/lpyUkWfi6WlNQgsvtPmi2Q30LSTSW+ju96IVafC
	 OwJ5vl5bYGYW/FvqOTE+ozJdTZYrXp5LGyfL2PFaFF4SnfmKG7r9pfaBbfOVdwvyAGzqD
	 YEh9SMkMAWxOyRgWXBS72rMyhexd3PZYjF4wL6lZ68KLezlyL4SwAKxKRmnO40iCvvmx3
	 Pjfw2+G/uPWYSviprKG+aTnl9ounOmdOZ7j3W/66M3QNRbQ1JWFc1YRaFeIgYJEiwXXrc
	 mQOAN+yGtmQPku2YbQXIr6UFz/x17Ue/2rAmQ/iLRqVMhxnlu4wiruY82Trot+R4wxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798381710;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WXAYHrVxyu0qXtUEuVpAbkTJw/BvOLGApeuPixsmnC4=;
	b=HmY1iXYSKAbbt54nZuaSs+YHjYWYPVQbwuG3wPEOgmRhL8SrI4m5twdk4pvVVPxiH42y
	 ezlJmDNGtlT43WKdkLWlLxxVFOnNqls1k6Uzu0sEDs0urjLdiegwR/V/96Y2CpQtWFqTF
	 lACDEeTiOh0UVfegvl3U826WCRi4NNCQiOWIdTBS7alqtvAixhcRAc6uCuztWa7l9htLd
	 ItBjra6i0LHXPywW/BXwE6Q6R1blpLtbDXCId1Tjz189efZcL2v7N/2sD4Tbv+9wA9ywO
	 wv/dEDH0GGNhnAyfZD7WD+1bfZQXCkvyM+moj5iPclxWoyqRDUbKTkpLzuQKznURL0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5062E1F000DB;
	Sun, 27 Dec 2026 14:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798381710;
	bh=WXAYHrVxyu0qXtUEuVpAbkTJw/BvOLGApeuPixsmnC4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FzBniaVkaz/kmX4FAee3UqGjvvwUuFH15bHRiZWUIz+tGP6F1q4ZBiFMfP7Q/KMUK
	 G/vlGlUT0SmZmu2Y+YUQHM18L8BJKB+EzmwZo23SJIwewp0rHj0BIKTGf5+UEVHMGX
	 TQejAevVO7U5xKJQX6ZZ7KtVnpj10D3zQoBPqln0PK9FPOema86cBC6HMflhpsCMsi
	 wB7jFp9rtgY703YJ8hEMcb/cRjm0W+6ShzpsjbvZfj6jAJkTjHC4T8Iwh/i8hX7KUW
	 +ESemQtdVMzwlSvyqFRiuHHT8GFkanUX8Z0RmWVXDstUJ23WuRiq3c8tSX/cdpEkPL
	 xv3UIpDVPiHlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE43B580CB;
	Sun, 27 Dec 2026 14:28:28 +0000 (UTC)
From: =?utf-8?q?Jessica_H=C3=B6ck_via_B4_Relay?= <devnull+thedirtypanda001.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 15:28:18 +0100
Subject: [PATCH v2 2/2] staging: media: atomisp: remove unnecessary return
 statements in host helpers
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-2-da81acff33b4@gmail.com>
References: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-0-da81acff33b4@gmail.com>
In-Reply-To: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-0-da81acff33b4@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-staging@lists.linux.dev, 
 =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798381706; l=7172;
 i=thedirtypanda001@gmail.com; h=from:subject:message-id;
 bh=U2ly+u0Z5pxdetHrW+jNauKJqGxYc2ebeuAZdz9dD3I=;
 b=nwEAqWsjZUDk2lh2XBHDgnMapTPdCYM0Twsg3bG7fYku1t1N9rVSusUOg5e0fQcgW3MbVbZ1a
 a3gGahQ7x14B+8mhmSMxiJJOHrC1PGexJi34ESqMw2HEbL6qKWCdCQ8
X-Developer-Key: i=thedirtypanda001@gmail.com; a=ed25519;
 pk=r3RWSQDcZ1ZPSZzOZaryoWMxxfJPBDViV6zfaRNeO6Q=
X-Endpoint-Received: by B4 Relay for thedirtypanda001@gmail.com/default
 with auth_id=1840
X-Original-From: =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
Reply-To: thedirtypanda001@gmail.com
Content-Transfer-Encoding: 8bit

From: Jessica Höck <thedirtypanda001@gmail.com>

Remove redundant return statements at the end of void functions in
many files.

Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
---
 drivers/staging/media/atomisp/pci/hmm/hmm_bo.c                     | 2 --
 drivers/staging/media/atomisp/pci/runtime/binary/src/binary.c      | 1 -
 drivers/staging/media/atomisp/pci/runtime/bufq/src/bufq.c          | 1 -
 drivers/staging/media/atomisp/pci/runtime/debug/src/ia_css_debug.c | 7 -------
 drivers/staging/media/atomisp/pci/runtime/ifmtr/src/ifmtr.c        | 2 --
 drivers/staging/media/atomisp/pci/runtime/isys/src/rx.c            | 7 -------
 drivers/staging/media/atomisp/pci/sh_css.c                         | 4 ----
 7 files changed, 24 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/hmm/hmm_bo.c b/drivers/staging/media/atomisp/pci/hmm/hmm_bo.c
index 0a8f401a1ca1..4ceb8cb41156 100644
--- a/drivers/staging/media/atomisp/pci/hmm/hmm_bo.c
+++ b/drivers/staging/media/atomisp/pci/hmm/hmm_bo.c
@@ -483,7 +483,6 @@ void hmm_bo_release(struct hmm_buffer_object *bo)
 	__bo_insert_to_free_rbtree(&bdev->free_rbtree, bo);
 
 	mutex_unlock(&bdev->rbtree_mutex);
-	return;
 }
 
 void hmm_bo_device_exit(struct hmm_bo_device *bdev)
@@ -957,7 +956,6 @@ void hmm_bo_vunmap(struct hmm_buffer_object *bo)
 	}
 
 	mutex_unlock(&bo->mutex);
-	return;
 }
 
 void hmm_bo_ref(struct hmm_buffer_object *bo)
diff --git a/drivers/staging/media/atomisp/pci/runtime/binary/src/binary.c b/drivers/staging/media/atomisp/pci/runtime/binary/src/binary.c
index e9016d7775dc..8ee20947b20e 100644
--- a/drivers/staging/media/atomisp/pci/runtime/binary/src/binary.c
+++ b/drivers/staging/media/atomisp/pci/runtime/binary/src/binary.c
@@ -345,7 +345,6 @@ ia_css_binary_dvs_stat_grid_info(
 {
 	(void)pipe;
 	sh_css_binary_common_grid_info(binary, info);
-	return;
 }
 
 int ia_css_binary_3a_grid_info(const struct ia_css_binary *binary,
diff --git a/drivers/staging/media/atomisp/pci/runtime/bufq/src/bufq.c b/drivers/staging/media/atomisp/pci/runtime/bufq/src/bufq.c
index 0f0d16f4ce7c..51f7c9d6f378 100644
--- a/drivers/staging/media/atomisp/pci/runtime/bufq/src/bufq.c
+++ b/drivers/staging/media/atomisp/pci/runtime/bufq/src/bufq.c
@@ -176,7 +176,6 @@ static void map_buffer_type_to_queue_id(
 	}
 
 	assert(i != SH_CSS_MAX_NUM_QUEUES);
-	return;
 }
 
 static void unmap_buffer_type_to_queue_id(
diff --git a/drivers/staging/media/atomisp/pci/runtime/debug/src/ia_css_debug.c b/drivers/staging/media/atomisp/pci/runtime/debug/src/ia_css_debug.c
index 5113aa5973f3..9815eeca7db8 100644
--- a/drivers/staging/media/atomisp/pci/runtime/debug/src/ia_css_debug.c
+++ b/drivers/staging/media/atomisp/pci/runtime/debug/src/ia_css_debug.c
@@ -136,7 +136,6 @@ void ia_css_debug_dtrace(unsigned int level, const char *fmt, ...)
 void ia_css_debug_set_dtrace_level(const unsigned int trace_level)
 {
 	dbg_level = trace_level;
-	return;
 }
 
 unsigned int ia_css_debug_get_dtrace_level(void)
@@ -315,7 +314,6 @@ static void debug_print_fifo_channel_state(const fifo_channel_state_t *state,
 			    state->fifo_valid);
 	ia_css_debug_dtrace(2, "\t%-32s: %d\n", "sink accept",
 			    state->sink_accept);
-	return;
 }
 
 void ia_css_debug_dump_pif_a_isp_fifo_state(void)
@@ -364,7 +362,6 @@ void ia_css_debug_dump_all_fifo_state(void)
 	for (i = 0; i < N_FIFO_CHANNEL; i++)
 		debug_print_fifo_channel_state(&state.fifo_channels[i],
 					       "squepfstqkt");
-	return;
 }
 
 static void debug_binary_info_print(const struct ia_css_binary_xinfo *info)
@@ -386,7 +383,6 @@ static void debug_binary_info_print(const struct ia_css_binary_xinfo *info)
 	ia_css_debug_dtrace(2, "enable_uds = %d\n", info->sp.enable.uds);
 	ia_css_debug_dtrace(2, "enable ds = %d\n", info->sp.enable.ds);
 	ia_css_debug_dtrace(2, "s3atbl_use_dmem = %d\n", info->sp.s3a.s3atbl_use_dmem);
-	return;
 }
 
 void ia_css_debug_binary_print(const struct ia_css_binary *bi)
@@ -441,7 +437,6 @@ void ia_css_debug_binary_print(const struct ia_css_binary *bi)
 			    bi->sctbl_width_per_color);
 	ia_css_debug_dtrace(2, "s3atbl_width = %d\n", bi->s3atbl_width);
 	ia_css_debug_dtrace(2, "s3atbl_height = %d\n", bi->s3atbl_height);
-	return;
 }
 
 void ia_css_debug_frame_print(const struct ia_css_frame *frame,
@@ -526,7 +521,6 @@ void ia_css_debug_frame_print(const struct ia_css_frame *frame,
 		ia_css_debug_dtrace(2, "  unknown frame type\n");
 		break;
 	}
-	return;
 }
 
 #if SP_DEBUG != SP_DEBUG_NONE
@@ -823,7 +817,6 @@ void ia_css_debug_dump_sp_sw_debug_info(void)
 #endif
 	ia_css_bufq_dump_queue_info();
 	ia_css_pipeline_dump_thread_map_info();
-	return;
 }
 
 /* this function is for debug use, it can make SP go to sleep
diff --git a/drivers/staging/media/atomisp/pci/runtime/ifmtr/src/ifmtr.c b/drivers/staging/media/atomisp/pci/runtime/ifmtr/src/ifmtr.c
index 50b0b31d734a..9739ab25000c 100644
--- a/drivers/staging/media/atomisp/pci/runtime/ifmtr/src/ifmtr.c
+++ b/drivers/staging/media/atomisp/pci/runtime/ifmtr/src/ifmtr.c
@@ -471,8 +471,6 @@ static void ifmtr_set_if_blocking_mode(
 			input_formatter_set_fifo_blocking_mode(id, block[id]);
 		}
 	}
-
-	return;
 }
 
 static int ifmtr_start_column(
diff --git a/drivers/staging/media/atomisp/pci/runtime/isys/src/rx.c b/drivers/staging/media/atomisp/pci/runtime/isys/src/rx.c
index 9cfb8bc97e24..5d90587bac73 100644
--- a/drivers/staging/media/atomisp/pci/runtime/isys/src/rx.c
+++ b/drivers/staging/media/atomisp/pci/runtime/isys/src/rx.c
@@ -43,8 +43,6 @@ void ia_css_isys_rx_enable_all_interrupts(enum mipi_port_id port)
 	 * The CSI is nested into the Iunit IRQ's
 	 */
 	ia_css_irq_enable(IA_CSS_IRQ_INFO_CSS_RECEIVER_ERROR, true);
-
-	return;
 }
 
 /* This function converts between the enum used on the CSS API and the
@@ -196,8 +194,6 @@ void ia_css_isys_rx_clear_irq_info(enum mipi_port_id port,
 	receiver_port_reg_store(RX0_ID,
 				port,
 				_HRT_CSS_RECEIVER_IRQ_ENABLE_REG_IDX, bits);
-
-	return;
 }
 
 static int ia_css_isys_2400_set_fmt_type(enum atomisp_input_format input_format,
@@ -637,8 +633,6 @@ void ia_css_isys_rx_configure(const rx_cfg_t *config,
 	 *                INPUT_SYSTEM_CSI_RECEIVER_SELECT_BACKENG, 1);
 	 */
 	input_system_reg_store(INPUT_SYSTEM0_ID, 0x207, 1);
-
-	return;
 }
 
 void ia_css_isys_rx_disable(void)
@@ -650,5 +644,4 @@ void ia_css_isys_rx_disable(void)
 					_HRT_CSS_RECEIVER_DEVICE_READY_REG_IDX,
 					false);
 	}
-	return;
 }
diff --git a/drivers/staging/media/atomisp/pci/sh_css.c b/drivers/staging/media/atomisp/pci/sh_css.c
index 4a182dc384ca..5b12ff8ec32d 100644
--- a/drivers/staging/media/atomisp/pci/sh_css.c
+++ b/drivers/staging/media/atomisp/pci/sh_css.c
@@ -2928,8 +2928,6 @@ ia_css_get_crop_offsets(
 	in_frame->crop_info.start_line = row;
 
 	IA_CSS_LEAVE_PRIVATE("void start_col: %u start_row: %u", column, row);
-
-	return;
 }
 
 static int
@@ -3326,8 +3324,6 @@ static void send_raw_frames(struct ia_css_pipe *pipe)
 							    pipe->continuous_frames[i], pipe->cont_md_buffers[i]);
 		}
 	}
-
-	return;
 }
 
 static int

-- 
2.56.1



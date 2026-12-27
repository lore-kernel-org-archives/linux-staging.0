Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798381710;
	b=t8+6V5ssUPtAFgVjxyVr1qf4GLytk9xlsvnQqma85sWNfkMBPebn1XtcJwE/V6i0opWQ
	 EY/bCDt+takC9TXPtazHhuDspaJcUxbX/Wze9EO9sh0VI3SZJ52oO+VTCL9CsGhAJ4B2i
	 BX0WPT5I/XzA3A9wc6x+z4hprjKcCsLFX/Kg/SvZL7w9yeuPj7mFYVAMXdNrhyX/vrET3
	 mSbwlnkcNN5mF5BMZe6P8Cc7HG6FJG927K92Lut/OuLWehGB462Vfk0okL9VAES8IYgZO
	 XU7lAOuf6NmsRe2ed1Ea2ATzd+tcbzk/4djcCWpgZmnhaRx0oerfkW7aHabakK+Do3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381710;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=a5y+E3vfDUGNmbHwiWmZ2UtRzVJUDxVjpRXr839e3lA=;
	b=ySipikvCx/pneFZY1cVw4aaTZvD/OgwWvT7ein7qE5Gh1r+5e14JQiRUh5U80Q/FTzP7
	 +CSkyZMeS6cgTRFsCNZEL/Aulk7Eoys4IVZ2DKB16qIyZmy1x3gl3mnLQBb+FxZf6P+sJ
	 EOeJWcrkztkuntDQ4Z5gkYZowZ7LLrrptyY29UCXOm8Ul9e//TuaiCDnnXDLhZj2AU4cI
	 huH0G0DRzZvHFVTzJadYf/m1F16GKDSjOpl+3Ty0zeLUhckRX3fxbQ98ZHygNlWjpxwOJ
	 eOhZNyM+Ckf5tWyKu1K9HJM/W/Fm2J5Dr8rZ/6/hs1ixYvmmDTnE13RqTaFyy6MHbJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lizhvQHY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DAA606A31A;
	Sun, 27 Dec 2026 14:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lizhvQHY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798381709;
	b=yQS9TRtlpIwWitsSj9XAclIDO5EcdkKB6f6NOkK9/WmmxbXkReiJAkscLe2uSIcebaPe
	 WQpjCtakR/EhfDiYes/LB//7Thy8nfbV4ZEz1DtyomRrDpx0IsGslyuhJV9qJD03ggAUd
	 +mvMSr1QgKYeCLJqHN14JZxXm3b1yRy52ybVgtWlvt5oRQpNgUiyCa2WuXUr23y8GOfFt
	 9s+DuanNViPp/JATcGz1K4xE1arjmm8bRxXh13BMWQVQeK6F9moV0wxJy5wdmYQl7wjpl
	 +GCjCC/eAAFXVGr8fOW2Iq7PVd79ldtLTTTCpsk/T1+BSl85QZ/qCArvf9Kc7wA0kCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798381709;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=a5y+E3vfDUGNmbHwiWmZ2UtRzVJUDxVjpRXr839e3lA=;
	b=ls8P+EByA2m4SFVwWJX/HKGd4Rn50mJGZBjldM4kd1+OqQVzXB3uFalI95nLouSb+s7x
	 sfte9MH10QGCsTTL2S+VqiNLzeWrdlqBIyaT11sNicLV2DnRg/Er/a4c9LShWGzAo/ts1
	 ExxFWf76uwTHRvg9r4CvTdkFFgj2Kgh/76SGTqJ2EzWkAmPxE3qsyDwFXvTNWhlgjkGQE
	 A1eZNclxIqNqYIf/VffPraT/2YfGWsTUCWrXxXhGE3EkVF8iTO5umwIZnLBNtGW+vBpl8
	 l7p0AeMFRMQ5DIGRjx2bWd/r6uuPT3zGMVJeNwCyMC8x1YEXX5FrxiAzdYQWZn26tsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7D231F000DA;
	Sun, 27 Dec 2026 14:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798381709;
	bh=a5y+E3vfDUGNmbHwiWmZ2UtRzVJUDxVjpRXr839e3lA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lizhvQHY9NpO3P0cq5h7Ffs7dsfPz/hcL8IHqJKxyoywUjEq87ekQoukuufma0usa
	 Dppz8Aev1xDC9tZUnXG99LrUKWP6g2zyu7ZyZ5mzjo1aeq0VcJU0VMYNoTaC6FyDFl
	 A5vGLnqJfua58lWG0IspALsTu0H9i8hO4gtWZ8TfojyVECeLJ3xsCs5khFZDyZNFEn
	 vhh4b4+SRiawwLFLdI+moke3xr4nph6WReAClhhJvV+8FnJGwTrQjwXzbXWEZAI68c
	 7X+KLgK5vn2dv5vGb5Q/i/57BYBL8+mI+yk0NHXB/qpdqTAkwZ+rYB7KHm5fW0E0Gm
	 rk5AVKhJAErJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4782B580C7;
	Sun, 27 Dec 2026 14:28:28 +0000 (UTC)
From: =?utf-8?q?Jessica_H=C3=B6ck_via_B4_Relay?= <devnull+thedirtypanda001.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] EDITME: cover title for
 kernel-fix-atomisp-remove-redumdamt-return
Date: Sun, 27 Dec 2026 15:28:16 +0100
Message-Id: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-0-da81acff33b4@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAIAgMWsC/52OTQ6CMBBGr0K6tsY2hh9X3sOwGNoBRmlL2tJoC
 He34A1czbzkm3nfygJ6wsBuxco8JgrkbAZ5KpgawQ7ISWdm8iJLIaXgL/QWJ97Tm0N0hsLMPRq
 XMA+9GA0m5i0u3nKs4SprrDqQJcsPZ4/57JA92h+HpXuiirthT4wUovOfo00Se+4vcRJccGhU0
 4PQZdX198EATWflDGu3bfsCshDOWPYAAAA=
X-Change-ID: 20261221-kernel-fix-atomisp-remove-redumdamt-return-e8a428e7ba26
To: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-staging@lists.linux.dev, 
 =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798381706; l=2586;
 i=thedirtypanda001@gmail.com; h=from:subject:message-id;
 bh=XOvipDS0GJhOV/ywjFM4ffAiXsqA7hxUzrjlZoCoc7k=;
 b=3dpmYG75PwPaiCxmv/wpW5ZMK7dF8I1lQzD69OJ86yWctzQeWaTsHOpjpqiY+qz9Z38ovTRtE
 MT7l1IKvfVQBqJBZ3edfrelDzdP2A2LWlqq2bK9/B5HCkxW0+Vyd34p
X-Developer-Key: i=thedirtypanda001@gmail.com; a=ed25519;
 pk=r3RWSQDcZ1ZPSZzOZaryoWMxxfJPBDViV6zfaRNeO6Q=
X-Endpoint-Received: by B4 Relay for thedirtypanda001@gmail.com/default
 with auth_id=1840
X-Original-From: =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
Reply-To: thedirtypanda001@gmail.com

Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
---
Changes in v2:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v1: https://patch.msgid.link/20261221-kernel-fix-atomisp-remove-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com

To: Andy Shevchenko <andy@kernel.org>
To: Hans de Goede <hansg@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-staging@lists.linux.dev

---
Jessica Höck (2):
      staging: media: atomisp: remove unnecessary return statements
      staging: media: atomisp: remove unnecessary return statements in host helpers

 .../pci/hive_isp_css_common/host/event_fifo_private.h        |  1 -
 .../atomisp/pci/hive_isp_css_common/host/fifo_monitor.c      |  5 -----
 .../pci/hive_isp_css_common/host/fifo_monitor_private.h      |  3 ---
 .../atomisp/pci/hive_isp_css_common/host/gp_device_private.h |  1 -
 .../atomisp/pci/hive_isp_css_common/host/gpio_private.h      |  1 -
 .../atomisp/pci/hive_isp_css_common/host/input_formatter.c   |  8 --------
 .../pci/hive_isp_css_common/host/input_formatter_private.h   |  1 -
 .../staging/media/atomisp/pci/hive_isp_css_common/host/irq.c | 12 ------------
 .../media/atomisp/pci/hive_isp_css_common/host/irq_private.h |  1 -
 .../staging/media/atomisp/pci/hive_isp_css_common/host/isp.c |  1 -
 .../media/atomisp/pci/hive_isp_css_common/host/isp_private.h |  2 --
 .../staging/media/atomisp/pci/hive_isp_css_common/host/mmu.c |  2 --
 .../media/atomisp/pci/hive_isp_css_common/host/sp_private.h  |  8 --------
 drivers/staging/media/atomisp/pci/hmm/hmm_bo.c               |  2 --
 .../staging/media/atomisp/pci/runtime/binary/src/binary.c    |  1 -
 drivers/staging/media/atomisp/pci/runtime/bufq/src/bufq.c    |  1 -
 .../media/atomisp/pci/runtime/debug/src/ia_css_debug.c       |  7 -------
 drivers/staging/media/atomisp/pci/runtime/frame/src/frame.c  |  4 ----
 drivers/staging/media/atomisp/pci/runtime/ifmtr/src/ifmtr.c  |  2 --
 drivers/staging/media/atomisp/pci/runtime/isys/src/rx.c      |  7 -------
 drivers/staging/media/atomisp/pci/sh_css.c                   |  4 ----
 21 files changed, 74 deletions(-)
---
base-commit: 56a798102047d888d67c291556c659daff140593
change-id: 20261221-kernel-fix-atomisp-remove-redumdamt-return-e8a428e7ba26

Best regards,
--  
Jessica Höck <thedirtypanda001@gmail.com>



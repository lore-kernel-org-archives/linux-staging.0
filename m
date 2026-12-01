Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155968;
	b=LGa0CT3azMfPf4YcrrmCuOrLbTct/3yuYo1j7BYVYo90atk85SbfghDbJNe3uYQz4UhK
	 Mbdfa0vFixEDNpQa7xbvrXq4u8yhQzleSzRiyyK8DTnxUlmW1EEd5w49OoqE+jbusbhqW
	 +lSG+ezaK+GUg02rEuMxwOZaYjLy7srHAwEaWioVzK/53SE/2l690w+M3c1bZowOI7DGL
	 NgiIF/E//w/Z+FjbQ2ghG3/neQefVzguDNvXuyw8rrhqwOmgK9rAqh9w9TlLz4qaBZwXk
	 ANTxkXIabS/mbSqDMRY1Q1sMjhQHbMj8ZVXlwWXaaAKNViH+NTXDAZ+ooLeDLlwHn2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=92FNpLlmyKp9XaqojS4DpP/RzjznLq1qY0WxNyJXTDc=;
	b=dv7oJTXFJf45ZexJ6hjWGz3wNQ1Ay86eeGRi6qZ40VOQcEP6QCQ1+4qeFXX2VjHbPKbh
	 YqY2IJONdNeACtzcXcZdy/Gwfc8bLtud9i0F2ALLuJGFrYmi0NU7Eqk8n8y+q6CChhDfY
	 foRyv6mihsKadDajsxbBZid/ndUD6Aj4X6v+BcZLoUJLJqEgYp+BnMNwX5kpVtOGr6tY/
	 Os3ozqsWY5uYlbXZpDrkH2XAUScUN2JN5xf1jB8bl2DiEvR2fva5gxz+Y2tL0VemJlg+O
	 TAaKa4IPfzn4s6WXwo4eCxSrtWGayqsn5VR8GUWOjG7dYOPEFF8VsPJE02ykL3rP+Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=berkeley.edu;
	spf=pass smtp.mailfrom=berkeley.edu;
	dkim=pass header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b=Q4B9vpIK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EA0606A320
	for <linux-staging@lists.linux.dev>; Tue,  1 Dec 2026 20:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49EA0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b=Q4B9vpIK
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso6305230b3a.1
        for <linux-staging@lists.linux.dev>; Tue, 01 Dec 2026 12:12:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155967; cv=none;
        d=google.com; s=arc-20260327;
        b=ej9pkVEkmDFPi82BwBHtK4zN7pLBqC6eHx7JZjjEvcjY4pQwxY8vDNDxrLg1yj5PWa
         BOqELS578greLh11zyH2sE9rul1oPkBbloyT9Jp6P0CFYlqV016/p4gbW9bKuFHTHW26
         5XO+bynxs4vrJcM1gWtoEAVGhNMDMsRWLRd8QWDX/iU0B+EBFjWrGIBt2/vFe0WkGPNG
         e3bIHn3XCMUUYGeX5WNAKVZs5mkSdqYLSZmfqCvfluC74VI69dnLltmXObtXA6dGac1W
         66YsPutvKiRQ8Y3LaIUv2f5U/cQdNJUfQ71g5PFTXdbcrwR58nzCAn1MroXOnaEdKfdE
         jNNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=92FNpLlmyKp9XaqojS4DpP/RzjznLq1qY0WxNyJXTDc=;
        fh=6FSG3idc0i6e84k+ppH9NkQXNIutQUZwRwYdSAuCFaY=;
        b=r56q9sAhQsjdNKWElukQ6/FAG659OsN4Gsn9sB7NMtzQbBMUrHQKeOXgdfExuHnNz3
         qG9HyI+tfgcizBDogUrM+giIVwWGNQtPUGWMtbe2/oMNMN8KtC15ltyHDYM9Go8aVauM
         hcyci3XKv+Xasec0PmPtvXBbBr1eS6BZx55Pa3CS2AAz39K/gnaU6iRhAQuex072yEAk
         0h7kTeTSxiP5DFfJJAMx38tfi9vFNrEAQ8N+EbklL6vnqceidvbuwRlAQgBY3U19nVG2
         49miqMpl+fbOt0g3A8f7BJZMT2scTVWNEpA38eapu1o1vwBUGw6iQzjMhYFtvy+ZjWgz
         DRgQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=berkeley.edu; s=google; t=1796155967; x=1796760767; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=92FNpLlmyKp9XaqojS4DpP/RzjznLq1qY0WxNyJXTDc=;
        b=Q4B9vpIKUKiyP1DX0+pbqgjG+5J4CMK1e1VQ9hbvgiOJc0jZ1BgIaW/uiS6BIOAkQ2
         uNOBMg8ZEZS/4gMg+g77sii1pmtZu0Cc5cI9K/14s1xiGWVttr1p4WN4+rNHHkbbHyKp
         YtERSnxmiZzs0i2AnZVMEpefjqWMHCjmcsRQYl4w1POMMm+/4ju95qc1xf3e8Lkr1x3/
         uhfc/kts8BE5iHSQwoO3Qtii/Plg6U5lC3U7GyoOM4yem2IOzc7EZnbjI6nD8FjmbtuZ
         NaSj8gQB6DNCIiMGX4KRah+MHyIE5r8ejshmpCCp1ykfYnbliLxrAfwKGTB/6dQ7Omh6
         11Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155967; x=1796760767;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=92FNpLlmyKp9XaqojS4DpP/RzjznLq1qY0WxNyJXTDc=;
        b=blK6YjekKHB0VOwv0z7DJdrriGs2nLgy+ZK0Tk3+k18bDAI3P1BiOuwEfFLVHfD+bo
         vzBRdYtoyK21YUJWGUgitd7vnky0Ghv0IwQoaZfhDs8VGyCbRTrGP3ilTAiyubKcwgQF
         3oLpbukgc1vpspTlJgQhwK3J4MHBos0W5yLJiYQEdouZ6Xno2lrWXoXhzsFZZSQlOkrx
         9uyWw8G85DABteIGXQa+EnVel/E0Gn3ySWtwJYOFri0LezadU/FdtCX9K3Z56F7J3nHD
         9yTrU+YY+kqZimwaK0gQGTKXRYYm7iOHBfZ3VaFLBjpdmizq9W1RXz1Ya9cIqOK0ibWh
         MyCw==
X-Forwarded-Encrypted: i=1; AL+hErFkCnqFnSsbXKQco4kU6sRonH64qmME0N23fpNGCsIUd3+6iVfp4ZfPaU+zIYBAZ5buOF9UKyXGJPvrEdj8@lists.linux.dev
X-Gm-Message-State: APuU4Z+/pH+8gsPR60w4IaOf/A0ppN0UPuRMVGc2AP+izU2gTrePAt7V
	AdOKi5Z/L3VCBPmxuYTl5DWyqG8NN6kfoNZZMNOk4EbkBLcGHH1K95vBl2AY3Synr0YyEszSq+k
	lLfwkb+6+uR/lTHLHxtBqFG1NLm1ibR4WMPShj++kJ34gDO2VzipRoCrD
X-Gm-Gg: AZFdTZco451RlfuH745XJvVm5h/rtUDhseImVUO6uvzwSe3BAoZ5nAeSrJRh97dMLJ8
	ArbvVJRq7Nd/S6QepZGye3axDJ/dzTcMmoYvzJ8xaq6mx+TpxTFhUDjnya/5os+m8yzAgUEVeV8
	sdePSrxQEBB6acXYFMT4P7J1W0KcOrzAO179w+9LWAsFAo45O7pilMM9x2AHXpaSG5mdrJGBjA/
	CSRBlrcqhn2t3Naj8EhN1SyTx7lna+NzOM36XBA4NauQKZ69CeebGOKs8X8uohJxiDoblleHcC7
	AV1BCYHW5o7QE4H9cHT63NPuOn7JJmJ2pn/Oqg29JMSI/zrE/SoKBb8Ge36t/0N/kE+UY/k+l+x
	nxl+RDHvzu4SFGkVFKbA6AUbJMuRcmRmu1CxVMTkBMNbtZlV3RyCChN2PM4S6DjwQcUlMeK8EsF
	iUQRy5UxW3jS7DNYnQtCE=
X-Received: by 2002:a05:6300:218b:b0:3e2:5d08:3022 with SMTP id
 adf61e73a8af0-400aae3d43dmr31208819637.4.1796155965969; Tue, 01 Dec 2026
 12:12:45 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Farhad Alemi <farhad.alemi@berkeley.edu>
Date: Tue, 1 Dec 2026 13:12:34 -0700
X-Gm-Features: Aa3M54qaM3P79a0Jtw8yu7P377iWPkplJrWsr11WdmDf-z_aYkovopPSzqXaORI
Message-ID: <CA+0ovCje8GSjic0UWa0ahm6EvYuUB_7j7zv0eRoFjdwUt2D+tQ@mail.gmail.com>
Subject: [BUG] KASAN: slab-use-after-free Write in gb_operation_put_active
To: Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000515c2e066198261e"

--000000000000515c2e066198261e
Content-Type: text/plain; charset="UTF-8"

Hello,

We are reporting the following crash (reproducer attached):
Linux version 7.4.0-rc5-00048-g693c2e04e3f1
Build Config: UpstreamAppArmorKASAN (KASAN + UBSAN, panic_on_warn=1)

[   31.065785][  T991] BUG: KASAN: slab-use-after-free in
_raw_spin_lock_irqsave+0x8f/0x100
[   31.065812][  T991] Write of size 4 at addr ffff88801cd46068 by
task kworker/0:3/991
[   31.065818][  T991]
[   31.065831][  T991] CPU: 0 UID: 0 PID: 991 Comm: kworker/0:3 Not
tainted 7.4.0-rc5-00048-g693c2e04e3f1 #1 PREEMPT(full)
[   31.065839][  T991] Hardware name: QEMU Standard PC (Q35 + ICH9,
2009), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
[   31.065844][  T991] Workqueue: greybus_completion gb_operation_work
[   31.065861][  T991] Call Trace:
[   31.065865][  T991]  <TASK>
[   31.065868][  T991]  dump_stack_lvl+0x94/0xd0
[   31.065876][  T991]  print_address_description+0x55/0x1e0
[   31.065887][  T991]  ? _raw_spin_lock_irqsave+0x8f/0x100
[   31.065896][  T991]  print_report+0x58/0x70
[   31.065905][  T991]  kasan_report+0x130/0x170
[   31.065919][  T991]  ? _raw_spin_lock_irqsave+0x8f/0x100
[   31.065928][  T991]  kasan_check_range+0x264/0x2c0
[   31.065934][  T991]  _raw_spin_lock_irqsave+0x8f/0x100
[   31.065943][  T991]  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
[   31.065951][  T991]  ? preempt_schedule_thunk+0x16/0x40
[   31.065960][  T991]  ? preempt_schedule_common+0x7f/0xd0
[   31.065970][  T991]  gb_operation_put_active+0x44/0x360
[   31.065981][  T991]  gb_operation_work+0x7d5/0x9d0
[   31.065988][  T991]  process_scheduled_works+0x8d9/0x11d0
[   31.065998][  T991]  worker_thread+0x988/0xde0
[   31.066006][  T991]  ? _raw_spin_lock_irqsave+0x9c/0x100
[   31.066015][  T991]  ? __kthread_parkme+0x148/0x1a0
[   31.066023][  T991]  kthread+0x335/0x420
[   31.066032][  T991]  ? __pfx_worker_thread+0x10/0x10
[   31.066040][  T991]  ? __pfx_kthread+0x10/0x10
[   31.066057][  T991]  ret_from_fork+0x351/0x940
[   31.066063][  T991]  ? __pfx_ret_from_fork+0x10/0x10
[   31.066069][  T991]  ? __switch_to+0xbe8/0x11f0
[   31.066079][  T991]  ? __pfx_kthread+0x10/0x10
[   31.066088][  T991]  ret_from_fork_asm+0x1a/0x30
[   31.066096][  T991]  </TASK>
[   31.066098][  T991]
[   31.066104][  T991] Allocated by task 13 on cpu 0 at 29.949374s:
[   31.066110][  T991]  kasan_save_track+0x3f/0xb0
[   31.066119][  T991]  __kasan_kmalloc+0x93/0xb0
[   31.066128][  T991]  __kmalloc_cache_noprof+0x244/0x500
[   31.066138][  T991]  _gb_connection_create+0x1b0/0x9f0
[   31.066144][  T991]  gb_connection_create+0x7d/0x90
[   31.066150][  T991]  gb_usb_probe+0xfd/0x290
[   31.066160][  T991]  gbphy_dev_probe+0x20f/0x480
[   31.066169][  T991]  really_probe+0x267/0xaf0
[   31.066179][  T991]  __driver_probe_device+0x1e2/0x350
[   31.066187][  T991]  driver_probe_device+0x4f/0x240
[   31.066196][  T991]  __device_attach_driver+0x270/0x410
[   31.066205][  T991]  bus_for_each_drv+0x257/0x2f0
[   31.066211][  T991]  __device_attach+0x2bd/0x420
[   31.066219][  T991]  device_initial_probe+0x9c/0x100
[   31.066228][  T991]  __bus_probe_device+0x126/0x220
[   31.066233][  T991]  device_add+0x7ea/0xb80
[   31.066241][  T991]  gb_gbphy_probe+0x368/0x580
[   31.066249][  T991]  greybus_probe+0x5ec/0x840
[   31.066257][  T991]  really_probe+0x267/0xaf0
[   31.066266][  T991]  __driver_probe_device+0x1e2/0x350
[   31.066274][  T991]  driver_probe_device+0x4f/0x240
[   31.066283][  T991]  __device_attach_driver+0x270/0x410
[   31.066292][  T991]  bus_for_each_drv+0x257/0x2f0
[   31.066298][  T991]  __device_attach+0x2bd/0x420
[   31.066305][  T991]  device_initial_probe+0x9c/0x100
[   31.066314][  T991]  __bus_probe_device+0x126/0x220
[   31.066320][  T991]  device_add+0x7ea/0xb80
[   31.066326][  T991]  gb_bundle_add+0x1e/0x180
[   31.066331][  T991]  gb_interface_enable+0x58f/0x900
[   31.066340][  T991]  gb_module_add+0x1b3/0x3d0
[   31.066348][  T991]  gb_svc_process_deferred_request+0x8c6/0x1150
[   31.066357][  T991]  process_scheduled_works+0x8d9/0x11d0
[   31.066364][  T991]  worker_thread+0x988/0xde0
[   31.066371][  T991]  kthread+0x335/0x420
[   31.066379][  T991]  ret_from_fork+0x351/0x940
[   31.066384][  T991]  ret_from_fork_asm+0x1a/0x30
[   31.066391][  T991]
[   31.066392][  T991] Freed by task 13 on cpu 0 at 31.024497s:
[   31.066398][  T991]  kasan_save_track+0x3f/0xb0
[   31.066406][  T991]  kasan_save_free_info+0x46/0x50
[   31.066413][  T991]  __kasan_slab_free+0x70/0x90
[   31.066422][  T991]  kfree+0x18c/0x4e0
[   31.066429][  T991]  gb_usb_probe+0x1eb/0x290
[   31.066438][  T991]  gbphy_dev_probe+0x20f/0x480
[   31.066446][  T991]  really_probe+0x267/0xaf0
[   31.066455][  T991]  __driver_probe_device+0x1e2/0x350
[   31.066463][  T991]  driver_probe_device+0x4f/0x240
[   31.066472][  T991]  __device_attach_driver+0x270/0x410
[   31.066481][  T991]  bus_for_each_drv+0x257/0x2f0
[   31.066487][  T991]  __device_attach+0x2bd/0x420
[   31.066495][  T991]  device_initial_probe+0x9c/0x100
[   31.066503][  T991]  __bus_probe_device+0x126/0x220
[   31.066509][  T991]  device_add+0x7ea/0xb80
[   31.066516][  T991]  gb_gbphy_probe+0x368/0x580
[   31.066524][  T991]  greybus_probe+0x5ec/0x840
[   31.066531][  T991]  really_probe+0x267/0xaf0
[   31.066540][  T991]  __driver_probe_device+0x1e2/0x350
[   31.066548][  T991]  driver_probe_device+0x4f/0x240
[   31.066557][  T991]  __device_attach_driver+0x270/0x410
[   31.066566][  T991]  bus_for_each_drv+0x257/0x2f0
[   31.066571][  T991]  __device_attach+0x2bd/0x420
[   31.066579][  T991]  device_initial_probe+0x9c/0x100
[   31.066588][  T991]  __bus_probe_device+0x126/0x220
[   31.066594][  T991]  device_add+0x7ea/0xb80
[   31.066600][  T991]  gb_bundle_add+0x1e/0x180
[   31.066605][  T991]  gb_interface_enable+0x58f/0x900
[   31.066614][  T991]  gb_module_add+0x1b3/0x3d0
[   31.066622][  T991]  gb_svc_process_deferred_request+0x8c6/0x1150
[   31.066631][  T991]  process_scheduled_works+0x8d9/0x11d0
[   31.066637][  T991]  worker_thread+0x988/0xde0
[   31.066644][  T991]  kthread+0x335/0x420
[   31.066652][  T991]  ret_from_fork+0x351/0x940
[   31.066657][  T991]  ret_from_fork_asm+0x1a/0x30
[   31.066664][  T991]
[   31.066665][  T991] The buggy address belongs to the object at
ffff88801cd46000
[   31.066665][  T991]  which belongs to the cache kmalloc-192 of size 192
[   31.066671][  T991] The buggy address is located 104 bytes inside of
[   31.066671][  T991]  freed 192-byte region [ffff88801cd46000,
ffff88801cd460c0)
[   31.066678][  T991]
[   31.066679][  T991] The buggy address belongs to the physical page:
[   31.066687][  T991] page: refcount:0 mapcount:0
mapping:0000000000000000 index:0x0 pfn:0x1cd46
[   31.066697][  T991] flags: 0xfff00000000000(node=0|zone=1|lastcpupid=0x7ff)
[   31.066706][  T991] page_type: f5(slab)
[   31.066715][  T991] raw: 00fff00000000000 ffff8880134413c0
dead000000000100 dead000000000122
[   31.066721][  T991] raw: 0000000000000000 0000000000100010
00000000f5000000 0000000000000000
[   31.066724][  T991] page dumped because: kasan: bad access detected
[   31.066729][  T991] page_owner tracks the page as allocated
[   31.066732][  T991] page last allocated via order 0, migratetype
Unmovable, gfp_mask
0xd2c00(GFP_NOIO|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC),
pid 1, tgid 1 (swapper/0), ts 2636390459
[   31.066743][  T991]  post_alloc_hook+0x1f9/0x250
[   31.066753][  T991]  prep_new_page+0x22/0xc0
[   31.066762][  T991]  get_page_from_freelist+0x274a/0x2830
[   31.066771][  T991]  __alloc_frozen_pages_noprof+0x226/0x560
[   31.066781][  T991]  allocate_slab+0x7d/0x5e0
[   31.066788][  T991]  refill_objects+0x304/0x380
[   31.066794][  T991]  __pcs_replace_empty_main+0x208/0x530
[   31.066800][  T991]  __kmalloc_noprof+0x3b3/0x630
[   31.066809][  T991]  usb_alloc_urb+0x46/0x150
[   31.066815][  T991]  usb_control_msg+0x118/0x3e0
[   31.066821][  T991]  usb_get_string+0xa1/0x3c0
[   31.066829][  T991]  usb_string_sub+0x76/0x420
[   31.066836][  T991]  usb_string+0x38f/0x7d0
[   31.066842][  T991]  usb_cache_string+0x7d/0xf0
[   31.066849][  T991]  usb_new_device+0x2a5/0x1720
[   31.066856][  T991]  register_root_hub+0x265/0x5e0
[   31.066861][  T991] page_owner free stack trace missing
[   31.066863][  T991]
[   31.066865][  T991] Memory state around the buggy address:
[   31.066869][  T991]  ffff88801cd45f00: 00 00 00 00 00 00 00 00 00
00 00 00 fc fc fc fc
[   31.066873][  T991]  ffff88801cd45f80: fc fc fc fc fc fc fc fc fc
fc fc fc fc fc fc fc
[   31.066877][  T991] >ffff88801cd46000: fa fb fb fb fb fb fb fb fb
fb fb fb fb fb fb fb
[   31.066881][  T991]
          ^
[   31.066884][  T991]  ffff88801cd46080: fb fb fb fb fb fb fb fb fc
fc fc fc fc fc fc fc
[   31.066889][  T991]  ffff88801cd46100: fa fb fb fb fb fb fb fb fb
fb fb fb fb fb fb fb
[   31.066892][  T991]
==================================================================
[   31.066899][  T991] Kernel panic - not syncing: KASAN: panic_on_warn set ...
[   31.145657][  T991] CPU: 0 UID: 0 PID: 991 Comm: kworker/0:3 Not
tainted 7.4.0-rc5-00048-g693c2e04e3f1 #1 PREEMPT(full)
[   31.146672][  T991] Hardware name: QEMU Standard PC (Q35 + ICH9,
2009), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
[   31.147692][  T991] Workqueue: greybus_completion gb_operation_work
[   31.148317][  T991] Call Trace:
[   31.148703][  T991]  <TASK>
[   31.148994][  T991]  vpanic+0x241/0x6e0
[   31.149391][  T991]  panic+0xc5/0xd0
[   31.149763][  T991]  ? __pfx_panic+0x10/0x10
[   31.150179][  T991]  ? __pfx__printk+0x10/0x10
[   31.150613][  T991]  ? _raw_spin_lock_irqsave+0x8f/0x100
[   31.151123][  T991]  check_panic_on_warn+0x89/0xb0
[   31.151587][  T991]  ? _raw_spin_lock_irqsave+0x8f/0x100
[   31.152094][  T991]  end_report+0x45/0xe0
[   31.152485][  T991]  ? _raw_spin_lock_irqsave+0x8f/0x100
[   31.152988][  T991]  kasan_report+0x141/0x170
[   31.153419][  T991]  ? _raw_spin_lock_irqsave+0x8f/0x100
[   31.153922][  T991]  kasan_check_range+0x264/0x2c0
[   31.154382][  T991]  _raw_spin_lock_irqsave+0x8f/0x100
[   31.154897][  T991]  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
[   31.155473][  T991]  ? preempt_schedule_thunk+0x16/0x40
[   31.155996][  T991]  ? preempt_schedule_common+0x7f/0xd0
[   31.156531][  T991]  gb_operation_put_active+0x44/0x360
[   31.157032][  T991]  gb_operation_work+0x7d5/0x9d0
[   31.157493][  T991]  process_scheduled_works+0x8d9/0x11d0
[   31.158006][  T991]  worker_thread+0x988/0xde0
[   31.158536][  T991]  ? _raw_spin_lock_irqsave+0x9c/0x100
[   31.159068][  T991]  ? __kthread_parkme+0x148/0x1a0
[   31.159560][  T991]  kthread+0x335/0x420
[   31.159958][  T991]  ? __pfx_worker_thread+0x10/0x10
[   31.160435][  T991]  ? __pfx_kthread+0x10/0x10
[   31.160904][  T991]  ret_from_fork+0x351/0x940
[   31.161358][  T991]  ? __pfx_ret_from_fork+0x10/0x10
[   31.161857][  T991]  ? __switch_to+0xbe8/0x11f0
[   31.162298][  T991]  ? __pfx_kthread+0x10/0x10
[   31.162729][  T991]  ret_from_fork_asm+0x1a/0x30
[   31.163178][  T991]  </TASK>
[   31.163502][  T991] Kernel Offset: disabled
[   31.163903][  T991] Rebooting in 86400 seconds..


Regards,

--000000000000515c2e066198261e
Content-Type: application/octet-stream; name="reproducer.c"
Content-Disposition: attachment; filename="reproducer.c"
Content-Transfer-Encoding: base64
Content-ID: <f_mx54v24t0>
X-Attachment-Id: f_mx54v24t0

I2RlZmluZSBfR05VX1NPVVJDRQojaW5jbHVkZSA8ZGlyZW50Lmg+CiNpbmNsdWRlIDxmY250bC5o
PgojaW5jbHVkZSA8cHRocmVhZC5oPgojaW5jbHVkZSA8c2NoZWQuaD4KI2luY2x1ZGUgPHN0ZGlu
dC5oPgojaW5jbHVkZSA8c3RkaW8uaD4KI2luY2x1ZGUgPHN0ZGxpYi5oPgojaW5jbHVkZSA8c3Ry
aW5nLmg+CiNpbmNsdWRlIDx1bmlzdGQuaD4KI2luY2x1ZGUgPHN5cy9pb2N0bC5oPgojaW5jbHVk
ZSA8c3lzL3dhaXQuaD4KI2luY2x1ZGUgPGxpbnV4L3VzYi9jaDkuaD4KI2luY2x1ZGUgPGxpbnV4
L3VzYi9yYXdfZ2FkZ2V0Lmg+CgojZGVmaW5lIE1BWF9UUkFOU0ZFUgkJCQkxMDI0CgojZGVmaW5l
IEVTMl9SRVFVRVNUX0FSUENfUlVOCQkJMHgxMgoKI2RlZmluZSBHQl9UWVBFX1JFU1BPTlNFCQkJ
MHg4MAojZGVmaW5lIEdCX1JFUVVFU1RfVFlQRV9DUE9SVF9TSFVURE9XTgkJMHgwMAojZGVmaW5l
IEdCX1NWQ19DUE9SVAkJCQkwCiNkZWZpbmUgR0JfU1ZDX1RZUEVfUFJPVE9DT0xfVkVSU0lPTgkJ
MHgwMQojZGVmaW5lIEdCX1NWQ19UWVBFX1NWQ19IRUxMTwkJCTB4MDIKI2RlZmluZSBHQl9TVkNf
VFlQRV9ETUVfUEVFUl9HRVQJCTB4MDkKI2RlZmluZSBHQl9TVkNfVFlQRV9ETUVfUEVFUl9TRVQJ
CTB4MGEKI2RlZmluZSBHQl9TVkNfVFlQRV9NT0RVTEVfSU5TRVJURUQJCTB4MWYKI2RlZmluZSBH
Ql9TVkNfVFlQRV9JTlRGX1ZTWVNfRU5BQkxFCQkweDIxCiNkZWZpbmUgR0JfU1ZDX1RZUEVfSU5U
Rl9SRUZDTEtfRU5BQkxFCQkweDIzCiNkZWZpbmUgR0JfU1ZDX1RZUEVfSU5URl9VTklQUk9fRU5B
QkxFCQkweDI1CiNkZWZpbmUgR0JfU1ZDX1RZUEVfSU5URl9BQ1RJVkFURQkJMHgyNwojZGVmaW5l
IEdCX1NWQ19JTlRGX1RZUEVfR1JFWUJVUwkJMHgwMwojZGVmaW5lIEdCX0NPTlRST0xfVFlQRV9W
RVJTSU9OCQkJMHgwMQojZGVmaW5lIEdCX0NPTlRST0xfVFlQRV9HRVRfTUFOSUZFU1RfU0laRQkw
eDAzCiNkZWZpbmUgR0JfQ09OVFJPTF9UWVBFX0dFVF9NQU5JRkVTVAkJMHgwNAojZGVmaW5lIEdC
X0NPTlRST0xfVFlQRV9CVU5ETEVfQUNUSVZBVEUJCTB4MTIKCnN0cnVjdCBncmV5YnVzX21lc3Nh
Z2VfaGVhZGVyIHsKCXVpbnQxNl90IHNpemU7Cgl1aW50MTZfdCBvcGVyYXRpb25faWQ7Cgl1aW50
OF90IHR5cGU7Cgl1aW50OF90IHJlc3VsdDsKCXVpbnQ4X3QgaG9zdF9jcG9ydDsKCXVpbnQ4X3Qg
cGFkOwp9IF9fYXR0cmlidXRlX18oKHBhY2tlZCkpOwoKc3RhdGljIGludCByYXdfZ2FkZ2V0X2Zk
OwpzdGF0aWMgaW50IGFycGNfaW5fZW5kcG9pbnQsIGNwb3J0X291dF9lbmRwb2ludDsKc3RhdGlj
IHZvbGF0aWxlIGludCBjcG9ydF9pbl9lbmRwb2ludCA9IC0xOwoKc3RhdGljIGNvbnN0IHN0cnVj
dCB1c2JfZGV2aWNlX2Rlc2NyaXB0b3IgZXMyX2RldmljZV9kZXNjcmlwdG9yID0gewoJLmJMZW5n
dGggPSBVU0JfRFRfREVWSUNFX1NJWkUsCgkuYkRlc2NyaXB0b3JUeXBlID0gVVNCX0RUX0RFVklD
RSwKCS5iY2RVU0IgPSAweDAyMDAsCgkuYk1heFBhY2tldFNpemUwID0gNjQsCgkuaWRWZW5kb3Ig
PSAweDE4ZDEsCgkuaWRQcm9kdWN0ID0gMHgxZWFmLAoJLmJOdW1Db25maWd1cmF0aW9ucyA9IDEs
Cn07CgpzdGF0aWMgY29uc3Qgc3RydWN0IHVzYl9lbmRwb2ludF9kZXNjcmlwdG9yIGVzMl9lbmRw
b2ludHNbM10gPSB7Cgl7IFVTQl9EVF9FTkRQT0lOVF9TSVpFLCBVU0JfRFRfRU5EUE9JTlQsIDB4
ODEsIFVTQl9FTkRQT0lOVF9YRkVSX0JVTEssIDUxMiB9LAoJeyBVU0JfRFRfRU5EUE9JTlRfU0la
RSwgVVNCX0RUX0VORFBPSU5ULCAweDgyLCBVU0JfRU5EUE9JTlRfWEZFUl9CVUxLLCA1MTIgfSwK
CXsgVVNCX0RUX0VORFBPSU5UX1NJWkUsIFVTQl9EVF9FTkRQT0lOVCwgMHgwMSwgVVNCX0VORFBP
SU5UX1hGRVJfQlVMSywgNTEyIH0sCn07CgpzdGF0aWMgY29uc3QgdW5zaWduZWQgY2hhciBtb2R1
bGVfbWFuaWZlc3RbMjhdID0gewoJMjgsIDAsIDAsIDEsCgk4LCAwLCAxLCAwLAkwLCAwLCAwLCAw
LAoJOCwgMCwgMywgMCwJMSwgMHgwYSwgMCwgMCwKCTgsIDAsIDQsIDAsCTEsIDAsIDEsIDB4MDYs
Cn07CgpzdGF0aWMgaW50IHJhd19nYWRnZXRfaW8odW5zaWduZWQgbG9uZyByZXF1ZXN0LCBpbnQg
ZW5kcG9pbnQsIHZvaWQgKmRhdGEsIGludCBsZW5ndGgpCnsKCXN0cnVjdCB7CgkJc3RydWN0IHVz
Yl9yYXdfZXBfaW8gaW87CgkJdW5zaWduZWQgY2hhciBkYXRhW01BWF9UUkFOU0ZFUl07Cgl9IGJ1
ZmZlcjsKCWludCBpc19yZWFkID0gcmVxdWVzdCA9PSBVU0JfUkFXX0lPQ1RMX0VQX1JFQUQgfHwg
cmVxdWVzdCA9PSBVU0JfUkFXX0lPQ1RMX0VQMF9SRUFEOwoJaW50IHRyYW5zZmVycmVkOwoKCWJ1
ZmZlci5pby5lcCA9IGVuZHBvaW50OwoJYnVmZmVyLmlvLmZsYWdzID0gMDsKCWJ1ZmZlci5pby5s
ZW5ndGggPSBsZW5ndGg7CglpZiAoIWlzX3JlYWQpCgkJbWVtY3B5KGJ1ZmZlci5kYXRhLCBkYXRh
LCBsZW5ndGgpOwoJdHJhbnNmZXJyZWQgPSBpb2N0bChyYXdfZ2FkZ2V0X2ZkLCByZXF1ZXN0LCAm
YnVmZmVyKTsKCWlmIChpc19yZWFkICYmIHRyYW5zZmVycmVkID4gMCkKCQltZW1jcHkoZGF0YSwg
YnVmZmVyLmRhdGEsIHRyYW5zZmVycmVkKTsKCXJldHVybiB0cmFuc2ZlcnJlZDsKfQoKc3RhdGlj
IHZvaWQgaGFuZGxlX2NvbnRyb2xfcmVxdWVzdChzdHJ1Y3QgdXNiX2N0cmxyZXF1ZXN0ICpjdHJs
KQp7Cgl1bnNpZ25lZCBjaGFyIGRhdGFbTUFYX1RSQU5TRkVSXTsKCWludCByZXBseV9sZW5ndGgg
PSAtMSwgaTsKCglpZiAoY3RybC0+YlJlcXVlc3RUeXBlICYgVVNCX1RZUEVfVkVORE9SKSB7CgkJ
aWYgKGN0cmwtPmJSZXF1ZXN0VHlwZSAmIFVTQl9ESVJfSU4pIHsKCQkJZGF0YVswXSA9IDM7CgkJ
CWRhdGFbMV0gPSAwOwoJCQlyYXdfZ2FkZ2V0X2lvKFVTQl9SQVdfSU9DVExfRVAwX1dSSVRFLCAw
LCBkYXRhLCAyKTsKCQkJcmV0dXJuOwoJCX0KCQlyYXdfZ2FkZ2V0X2lvKFVTQl9SQVdfSU9DVExf
RVAwX1JFQUQsIDAsIGRhdGEsIGN0cmwtPndMZW5ndGgpOwoJCWlmIChjdHJsLT5iUmVxdWVzdCA9
PSBFUzJfUkVRVUVTVF9BUlBDX1JVTikgewoJCQlkYXRhWzJdID0gMDsKCQkJcmF3X2dhZGdldF9p
byhVU0JfUkFXX0lPQ1RMX0VQX1dSSVRFLCBhcnBjX2luX2VuZHBvaW50LCBkYXRhLCAzKTsKCQl9
CgkJcmV0dXJuOwoJfQoJaWYgKGN0cmwtPmJSZXF1ZXN0ID09IFVTQl9SRVFfR0VUX0RFU0NSSVBU
T1IgJiYgKGN0cmwtPndWYWx1ZSA+PiA4KSA9PSBVU0JfRFRfREVWSUNFKSB7CgkJcmVwbHlfbGVu
Z3RoID0gc2l6ZW9mKGVzMl9kZXZpY2VfZGVzY3JpcHRvcik7CgkJbWVtY3B5KGRhdGEsICZlczJf
ZGV2aWNlX2Rlc2NyaXB0b3IsIHJlcGx5X2xlbmd0aCk7Cgl9IGVsc2UgaWYgKGN0cmwtPmJSZXF1
ZXN0ID09IFVTQl9SRVFfR0VUX0RFU0NSSVBUT1IgJiYgKGN0cmwtPndWYWx1ZSA+PiA4KSA9PSBV
U0JfRFRfQ09ORklHKSB7CgkJc3RhdGljIGNvbnN0IHVuc2lnbmVkIGNoYXIgY29uZmlnX2FuZF9p
bnRlcmZhY2VbMThdID0gewoJCQk5LCBVU0JfRFRfQ09ORklHLCA5ICsgOSArIDMgKiBVU0JfRFRf
RU5EUE9JTlRfU0laRSwgMCwgMSwgMSwgMCwgMHg4MCwgMHhmYSwKCQkJOSwgVVNCX0RUX0lOVEVS
RkFDRSwgMCwgMCwgMywgMHhmZiwgMCwgMCwgMCwKCQl9OwoJCW1lbWNweShkYXRhLCBjb25maWdf
YW5kX2ludGVyZmFjZSwgMTgpOwoJCWZvciAoaSA9IDA7IGkgPCAzOyBpKyspCgkJCW1lbWNweShk
YXRhICsgMTggKyBpICogVVNCX0RUX0VORFBPSU5UX1NJWkUsICZlczJfZW5kcG9pbnRzW2ldLCBV
U0JfRFRfRU5EUE9JTlRfU0laRSk7CgkJcmVwbHlfbGVuZ3RoID0gMTggKyAzICogVVNCX0RUX0VO
RFBPSU5UX1NJWkU7Cgl9IGVsc2UgaWYgKGN0cmwtPmJSZXF1ZXN0ID09IFVTQl9SRVFfU0VUX0NP
TkZJR1VSQVRJT04pIHsKCQlhcnBjX2luX2VuZHBvaW50ID0gaW9jdGwocmF3X2dhZGdldF9mZCwg
VVNCX1JBV19JT0NUTF9FUF9FTkFCTEUsICZlczJfZW5kcG9pbnRzWzFdKTsKCQljcG9ydF9vdXRf
ZW5kcG9pbnQgPSBpb2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFXX0lPQ1RMX0VQX0VOQUJMRSwg
JmVzMl9lbmRwb2ludHNbMl0pOwoJCWNwb3J0X2luX2VuZHBvaW50ID0gaW9jdGwocmF3X2dhZGdl
dF9mZCwgVVNCX1JBV19JT0NUTF9FUF9FTkFCTEUsICZlczJfZW5kcG9pbnRzWzBdKTsKCQlpb2N0
bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFXX0lPQ1RMX0NPTkZJR1VSRSwgMCk7CgkJcmF3X2dhZGdl
dF9pbyhVU0JfUkFXX0lPQ1RMX0VQMF9SRUFELCAwLCBkYXRhLCAwKTsKCQlyZXR1cm47Cgl9Cglp
ZiAocmVwbHlfbGVuZ3RoIDwgMCkKCQlpb2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFXX0lPQ1RM
X0VQMF9TVEFMTCwgMCk7CgllbHNlCgkJcmF3X2dhZGdldF9pbyhVU0JfUkFXX0lPQ1RMX0VQMF9X
UklURSwgMCwgZGF0YSwKCQkJICAgICAgcmVwbHlfbGVuZ3RoIDwgY3RybC0+d0xlbmd0aCA/IHJl
cGx5X2xlbmd0aCA6IGN0cmwtPndMZW5ndGgpOwp9CgpzdGF0aWMgdm9pZCAqZXAwX2V2ZW50X3B1
bXAodm9pZCAqdW51c2VkKQp7CglzdHJ1Y3QgewoJCXN0cnVjdCB1c2JfcmF3X2V2ZW50IGV2ZW50
OwoJCXVuc2lnbmVkIGNoYXIgZGF0YVtNQVhfVFJBTlNGRVJdOwoJfSBidWZmZXI7CgoJZm9yICg7
OykgewoJCWJ1ZmZlci5ldmVudC50eXBlID0gMDsKCQlidWZmZXIuZXZlbnQubGVuZ3RoID0gTUFY
X1RSQU5TRkVSOwoJCWlmIChpb2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFXX0lPQ1RMX0VWRU5U
X0ZFVENILCAmYnVmZmVyKSA8IDApCgkJCXJldHVybiBOVUxMOwoJCWlmIChidWZmZXIuZXZlbnQu
dHlwZSA9PSBVU0JfUkFXX0VWRU5UX0NPTlRST0wpCgkJCWhhbmRsZV9jb250cm9sX3JlcXVlc3Qo
KHN0cnVjdCB1c2JfY3RybHJlcXVlc3QgKilidWZmZXIuZXZlbnQuZGF0YSk7Cgl9Cn0KCnN0YXRp
YyB2b2lkIHNlbmRfdG9faG9zdCh1aW50MTZfdCBvcGVyYXRpb25faWQsIHVpbnQ4X3QgdHlwZSwg
dWludDhfdCBob3N0X2Nwb3J0LAoJCQkgY29uc3Qgdm9pZCAqcGF5bG9hZCwgaW50IHBheWxvYWRf
bGVuZ3RoKQp7Cgl1bnNpZ25lZCBjaGFyIG1lc3NhZ2VbTUFYX1RSQU5TRkVSXTsKCXN0cnVjdCBn
cmV5YnVzX21lc3NhZ2VfaGVhZGVyICpoZWFkZXIgPSAodm9pZCAqKW1lc3NhZ2U7CgoJbWVtc2V0
KGhlYWRlciwgMCwgc2l6ZW9mKCpoZWFkZXIpKTsKCWhlYWRlci0+c2l6ZSA9IHNpemVvZigqaGVh
ZGVyKSArIHBheWxvYWRfbGVuZ3RoOwoJaGVhZGVyLT5vcGVyYXRpb25faWQgPSBvcGVyYXRpb25f
aWQ7CgloZWFkZXItPnR5cGUgPSB0eXBlOwoJaGVhZGVyLT5ob3N0X2Nwb3J0ID0gaG9zdF9jcG9y
dDsKCW1lbWNweShtZXNzYWdlICsgc2l6ZW9mKCpoZWFkZXIpLCBwYXlsb2FkLCBwYXlsb2FkX2xl
bmd0aCk7CglyYXdfZ2FkZ2V0X2lvKFVTQl9SQVdfSU9DVExfRVBfV1JJVEUsIGNwb3J0X2luX2Vu
ZHBvaW50LCBtZXNzYWdlLCBoZWFkZXItPnNpemUpOwp9CgpzdGF0aWMgaW50IHJlc3BvbnNlX3Bh
eWxvYWQoY29uc3Qgc3RydWN0IGdyZXlidXNfbWVzc2FnZV9oZWFkZXIgKnJlcXVlc3QsIHVuc2ln
bmVkIGNoYXIgKnBheWxvYWQpCnsKCW1lbXNldChwYXlsb2FkLCAwLCBNQVhfVFJBTlNGRVIpOwoJ
aWYgKHJlcXVlc3QtPmhvc3RfY3BvcnQgPT0gR0JfU1ZDX0NQT1JUKSB7CgkJc3dpdGNoIChyZXF1
ZXN0LT50eXBlKSB7CgkJY2FzZSBHQl9TVkNfVFlQRV9ETUVfUEVFUl9HRVQ6CgkJCXBheWxvYWRb
Ml0gPSAweDI2OwoJCQlwYXlsb2FkWzNdID0gMHgwMTsKCQkJcmV0dXJuIDY7CgkJY2FzZSBHQl9T
VkNfVFlQRV9ETUVfUEVFUl9TRVQ6CgkJCXJldHVybiAyOwoJCWNhc2UgR0JfU1ZDX1RZUEVfSU5U
Rl9WU1lTX0VOQUJMRToKCQljYXNlIEdCX1NWQ19UWVBFX0lOVEZfUkVGQ0xLX0VOQUJMRToKCQlj
YXNlIEdCX1NWQ19UWVBFX0lOVEZfVU5JUFJPX0VOQUJMRToKCQkJcmV0dXJuIDE7CgkJY2FzZSBH
Ql9TVkNfVFlQRV9JTlRGX0FDVElWQVRFOgoJCQlwYXlsb2FkWzFdID0gR0JfU1ZDX0lOVEZfVFlQ
RV9HUkVZQlVTOwoJCQlyZXR1cm4gMjsKCQl9CgkJcmV0dXJuIDA7Cgl9Cglzd2l0Y2ggKHJlcXVl
c3QtPnR5cGUpIHsKCWNhc2UgR0JfQ09OVFJPTF9UWVBFX1ZFUlNJT046CgkJcmV0dXJuIDI7Cglj
YXNlIEdCX0NPTlRST0xfVFlQRV9HRVRfTUFOSUZFU1RfU0laRToKCQlwYXlsb2FkWzBdID0gc2l6
ZW9mKG1vZHVsZV9tYW5pZmVzdCk7CgkJcmV0dXJuIDI7CgljYXNlIEdCX0NPTlRST0xfVFlQRV9H
RVRfTUFOSUZFU1Q6CgkJbWVtY3B5KHBheWxvYWQsIG1vZHVsZV9tYW5pZmVzdCwgc2l6ZW9mKG1v
ZHVsZV9tYW5pZmVzdCkpOwoJCXJldHVybiBzaXplb2YobW9kdWxlX21hbmlmZXN0KTsKCWNhc2Ug
R0JfQ09OVFJPTF9UWVBFX0JVTkRMRV9BQ1RJVkFURToKCQlyZXR1cm4gMTsKCX0KCXJldHVybiAw
Owp9CgpzdGF0aWMgdm9pZCBtYWtlX2NwdTBfa3dvcmtlcnNfc2NoZWRfaWRsZSh2b2lkKQp7Cglz
dHJ1Y3Qgc2NoZWRfcGFyYW0gcGFyYW0gPSB7IDAgfTsKCURJUiAqcHJvYyA9IG9wZW5kaXIoIi9w
cm9jIik7CglzdHJ1Y3QgZGlyZW50ICplbnRyeTsKCWNoYXIgcGF0aFszMDBdLCBjb21tWzY0XTsK
CWludCBmZDsKCgl3aGlsZSAoKGVudHJ5ID0gcmVhZGRpcihwcm9jKSkpIHsKCQlzbnByaW50Zihw
YXRoLCBzaXplb2YocGF0aCksICIvcHJvYy8lcy9jb21tIiwgZW50cnktPmRfbmFtZSk7CgkJZmQg
PSBvcGVuKHBhdGgsIE9fUkRPTkxZKTsKCQlpZiAoZmQgPCAwKQoJCQljb250aW51ZTsKCQlpZiAo
cmVhZChmZCwgY29tbSwgc2l6ZW9mKGNvbW0pKSA+IDEwICYmICFzdHJuY21wKGNvbW0sICJrd29y
a2VyLzA6IiwgMTApKQoJCQlzY2hlZF9zZXRzY2hlZHVsZXIoYXRvaShlbnRyeS0+ZF9uYW1lKSwg
U0NIRURfSURMRSwgJnBhcmFtKTsKCQljbG9zZShmZCk7Cgl9CgljbG9zZWRpcihwcm9jKTsKfQoK
c3RhdGljIHZvaWQgZW11bGF0ZV9lczJfc3ZjX2FuZF9tb2R1bGUodm9pZCkKewoJc3RhdGljIGNv
bnN0IHVuc2lnbmVkIGNoYXIgcHJvdG9jb2xfdmVyc2lvblsyXSA9IHsgMCwgMSB9OwoJc3RhdGlj
IGNvbnN0IHVuc2lnbmVkIGNoYXIgaGVsbG9bM10gPSB7IDAsIDAsIDEgfTsKCXN0YXRpYyBjb25z
dCB1bnNpZ25lZCBjaGFyIG1vZHVsZV9pbnNlcnRlZFs0XSA9IHsgMiwgMSwgMCwgMCB9OwoJdW5z
aWduZWQgY2hhciBtZXNzYWdlW01BWF9UUkFOU0ZFUl0sIHBheWxvYWRbTUFYX1RSQU5TRkVSXTsK
CXN0cnVjdCBncmV5YnVzX21lc3NhZ2VfaGVhZGVyICpoZWFkZXIgPSAodm9pZCAqKW1lc3NhZ2U7
CglzdHJ1Y3QgdXNiX3Jhd19pbml0IGluaXQ7CglwdGhyZWFkX3QgZXAwX3RocmVhZDsKCglyYXdf
Z2FkZ2V0X2ZkID0gb3BlbigiL2Rldi9yYXctZ2FkZ2V0IiwgT19SRFdSKTsKCW1lbXNldCgmaW5p
dCwgMCwgc2l6ZW9mKGluaXQpKTsKCXN0cmNweSgoY2hhciAqKWluaXQuZHJpdmVyX25hbWUsICJk
dW1teV91ZGMiKTsKCXN0cmNweSgoY2hhciAqKWluaXQuZGV2aWNlX25hbWUsICJkdW1teV91ZGMu
MCIpOwoJaW5pdC5zcGVlZCA9IFVTQl9TUEVFRF9ISUdIOwoJaW9jdGwocmF3X2dhZGdldF9mZCwg
VVNCX1JBV19JT0NUTF9JTklULCAmaW5pdCk7Cglpb2N0bChyYXdfZ2FkZ2V0X2ZkLCBVU0JfUkFX
X0lPQ1RMX1JVTiwgMCk7CglwdGhyZWFkX2NyZWF0ZSgmZXAwX3RocmVhZCwgTlVMTCwgZXAwX2V2
ZW50X3B1bXAsIE5VTEwpOwoJd2hpbGUgKGNwb3J0X2luX2VuZHBvaW50IDwgMCkKCQl1c2xlZXAo
MTAwMDApOwoKCXNlbmRfdG9faG9zdCgxLCBHQl9TVkNfVFlQRV9QUk9UT0NPTF9WRVJTSU9OLCBH
Ql9TVkNfQ1BPUlQsIHByb3RvY29sX3ZlcnNpb24sIDIpOwoJc2VuZF90b19ob3N0KDIsIEdCX1NW
Q19UWVBFX1NWQ19IRUxMTywgR0JfU1ZDX0NQT1JULCBoZWxsbywgMyk7CglzZW5kX3RvX2hvc3Qo
MywgR0JfU1ZDX1RZUEVfTU9EVUxFX0lOU0VSVEVELCBHQl9TVkNfQ1BPUlQsIG1vZHVsZV9pbnNl
cnRlZCwgNCk7CgoJZm9yICg7OykgewoJCXJhd19nYWRnZXRfaW8oVVNCX1JBV19JT0NUTF9FUF9S
RUFELCBjcG9ydF9vdXRfZW5kcG9pbnQsIG1lc3NhZ2UsIE1BWF9UUkFOU0ZFUik7CgkJaWYgKGhl
YWRlci0+dHlwZSAmIEdCX1RZUEVfUkVTUE9OU0UpCgkJCWNvbnRpbnVlOwoJCWlmIChoZWFkZXIt
PnR5cGUgPT0gR0JfUkVRVUVTVF9UWVBFX0NQT1JUX1NIVVRET1dOKQoJCQlyZXR1cm47CgkJdXNs
ZWVwKDIwMDApOwoJCXNlbmRfdG9faG9zdChoZWFkZXItPm9wZXJhdGlvbl9pZCwgaGVhZGVyLT50
eXBlIHwgR0JfVFlQRV9SRVNQT05TRSwgaGVhZGVyLT5ob3N0X2Nwb3J0LAoJCQkgICAgIHBheWxv
YWQsIHJlc3BvbnNlX3BheWxvYWQoaGVhZGVyLCBwYXlsb2FkKSk7Cgl9Cn0KCmludCBtYWluKHZv
aWQpCnsKCWludCBmZDsKCglmZCA9IG9wZW4oIi9zeXMvZGV2aWNlcy9zeXN0ZW0vY3B1L2NwdTEv
b25saW5lIiwgT19XUk9OTFkpOwoJd3JpdGUoZmQsICIwIiwgMSk7CgljbG9zZShmZCk7CgoJaWYg
KGZvcmsoKSA9PSAwKSB7CgkJZW11bGF0ZV9lczJfc3ZjX2FuZF9tb2R1bGUoKTsKCQltYWtlX2Nw
dTBfa3dvcmtlcnNfc2NoZWRfaWRsZSgpOwoJCV9leGl0KDApOwoJfQoJd2FpdChOVUxMKTsKCXNs
ZWVwKDMpOwoJcmV0dXJuIDA7Cn0K
--000000000000515c2e066198261e--

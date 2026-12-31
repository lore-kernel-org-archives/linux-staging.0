Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699748;
	b=XAg5H+UvE6ceGM1XL+WSin+ht4M29RJvddwm3SL09wnZd8PMJoLzIn/eL0UuQxBS2k2m
	 ySx87SuuTRNU5Apvxmp2GOfMaEJtc7X43hOvx99CkcJI+87Yuqqy4CSZsZsO6PM6BmYp4
	 5hnCMRDe15txsZ7LApLX2EoAckSGP/vWFMzSuxntkAaecD7u8XEkAjRFWOBRwx+EccVoD
	 jEZuZrszB/kpBf5YZ669LZZ88Mwe83VQE2xqKjDSlwalbkq3pBtfQTJvMRZ0iBvnurLM7
	 FjsEO+3v62MiFrZabpkVsQ7NSNBC3epgQih+tOhHuRwBmZztK5pNHoqkP9zqlxKvuiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CVeHLD8oUZkW6jQ1TAXrnOvNpgj/0guX3/PPpnn6sPI=;
	b=QJ5UoDfeutKLV2czz5zqPrus3EiljHvaoXN699RIGHWgkcZMnZKajAJ9Mvjr8CK9d4uf
	 54zVuZJiXtp9UJ96I/K+2PJWnJBq7wHRKfSYJR0xK6nT20VWBScLlGwoOCivRzNljcGDT
	 FgtI/ZGIq2TEZoOaIsf3sHRX6NR5T7edzcop72Elexq83oTIZjKQlaNSkLL2RxkaAuizj
	 hMfWRm0nS55epMKM1wb2ZkRMgrWLG8T7Z9bAIKrF3bz3jPfk+DoPQBsPaolNn96c2aXtp
	 8MAUSZngyM1WIakDX8TFeVjmvTzLMpK85C4M1bUxEehWnEs0CddjoW5OncESHeH5ikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSb2LCh8;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAB3606A6A4
	for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 06:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAB3606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSb2LCh8
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b324c772so4372016a12.2
        for <linux-staging@lists.linux.dev>; Wed, 30 Dec 2026 22:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798699745; x=1799304545; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVeHLD8oUZkW6jQ1TAXrnOvNpgj/0guX3/PPpnn6sPI=;
        b=fSb2LCh8ULik2BUFUh4aLvEo7hDQu+gcR3HHP/QrmG0GkgUcCIs7b9HVN5l3y6nQGA
         D/MGR8pmCLHQn5bdIUsaVOGa2VwkIeYtPt8sMoq8Cs2k8/5dnzNNw2AH0nHKsmgfGJwn
         0/2swkvtRO7LzW860P1ClX9aIoVrOl6tw26hwUoDiQvsPh07waCkAeDTH505J82+GdEF
         S9GZGb4i2G6L1NQX87G/adq/iIrnRG+AZmr/85mdtNi7w7JxsGYShaEj6MFe7BBUAB+q
         XY/A96YbjoNPijBOUWMIjSfFtPwVnfysVEvW0Ksghh6dLVdJQGNqxLBuTHj+a7RNIX+6
         tZMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699745; x=1799304545;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:sender:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CVeHLD8oUZkW6jQ1TAXrnOvNpgj/0guX3/PPpnn6sPI=;
        b=Z7WanPrfBVctmrNyEZyRShR9G9GEpCftAyO4/oT13WmUz1PeFqMvZoQxleod/S9mgG
         3CT5b+uhUImrAxAFvkjwI15FPQWn5QRF7839vrbEMAtF2IXZP9wYOdtn+Ol2lkn8shWr
         H7wwApwO3u1FDpr1TXLLA1IJeem60lbN+n+7GFQBeYXU0xCN8QEIHlt/cvkzRWydWuEu
         UuH23Z31uQGdzgEp6OuhVEcIvpgnE9Mkyc9yaufiQLRcff2K43RxEQk6tDE04/xiT/xY
         YnihE+nrNYXH4G6N0cu0gig08KskH4o/meD8stMV05TXUf50pVZH4fLs2I3lrrRbU1eh
         kb/g==
X-Forwarded-Encrypted: i=1; AL+hErFxGJZuSLvegOMGGGTx5HLnKdh1h10shmDr1PE47VJTavRkn8meo5/jy7tErCgU0vkjPQJAmzp5iX8MwLNP@lists.linux.dev
X-Gm-Message-State: AB4q+uF3ndCLPDjMZ6b7XFK2lpbc3Cjpj+oLzdJPruqJwYXovhqCbGNo
	dTpBq9jG3H7aop3kfv3bZi0MAgcw+U/HmPyQDBLxQBXRXCXLBejG/ALw
X-Gm-Gg: AZFdTZePsUi6ePUJJZdKqcqIbmQEwYJ62bVNyGbeAStSoBgEI794ozhOzQmPA43F6NB
	icVbkQ5/trs+jhhqJO0+7pUz8xXrkuY11sFfHdnCcWkxM78eQmcX7uGsu2/GTNgOdbnnWqWM+HO
	MsGBC3XPlNheUR5prWIaIszceNhEIxHKWWLNSiVUzv0J2Kjv7iYOFJrWJptDQCoHIMkBjHBw4W5
	c0pQovTqpdphymzeY2ST7Jwk2r7H6lvfWniySHcoPLR2glkOv7Yq/HY8qgnSYFg6SdIY/buZv8r
	uTPVAlXqXbVlObs9/z/2NIZ+hN48fwmjpdAhGTTIJkWCrHyWciv84C/GunZM3FQA+fVOW4/1/xx
	CN9E4FBV+2ayJrQ7yKdfx8Lw6sXXaCozf0ZZfMemTH77r7zGXk2roKHRFslRIrRwZTlkpDdnbKt
	Dwf9pR98stuLWG9NRUKMP6HXlyElY8cvUSmtufERfzZQj3+sHmr4ihf5IjC+ztGOz1zagMoXS3E
	a3DUBhQO4z9FMF367+mhR4MfCBOzzwP8uNLacFqCYtiQArlRBtQb8k678ysF8Njv2UZSH+W7OS0
	0+veT3RLW/fuYiZLNhtpUyYX9JsbEABfKG7AXJhS26FN4iA6mZ1XlCqCGcS3pdW2h2l3EV9q5Te
	lGoYc0/RVmWXwEwkvsmb2CMC8WBNojSFM5lEqto1H0SmxIjuc/2CZoG24NQ==
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr11370397a91.12.1798699744759;
        Wed, 30 Dec 2026 22:49:04 -0800 (PST)
Received: from [127.0.1.1] (n58-110-95-24.mas4.nsw.optusnet.com.au. [58.110.95.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm9564956a91.16.2026.12.30.22.49.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:49:04 -0800 (PST)
Sender: James Poulos <jamespoulos113@gmail.com>
From: James Poulos <supernitsuasnowpee@gmail.com>
Date: Thu, 31 Dec 2026 17:48:58 +1100
Subject: [PATCH] staging: greybus: audio: Add missing newlines to sysfs
 attributes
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-greybus-audio-sysfs-newline-v1-1-549d1bc93e4f@gmail.com>
X-B4-Tracking: v=1; b=H4sIANn6NWsC/x3MwQoCIRAA0F+ROTeQbi3Vr0QHXUcbCDdmsJLFf
 1/p+C5vAyVhUriZDYQ+rLyWAXswsDx9yYQch8Ed3WzdZDELtVAVfY28ojZNioW+Ly6E/hTPyYY
 5TNcLjOEtlPj33++P3ndPXAoPbQAAAA==
X-Change-ID: 20261231-greybus-audio-sysfs-newline-a4d5f1b6b398
To: Vaibhav Agarwal <vaibhav.sr@gmail.com>, 
 Mark Greer <mgreer@animalcreek.com>, Johan Hovold <johan@kernel.org>, 
 Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev, 
 James Poulos <supernitsuasnowpee@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798699740; l=4391;
 i=supernitsuasnowpee@gmail.com; s=20261229; h=from:subject:message-id;
 bh=MUmjnodcxLSWlVlpmg11uel/xe+Qqzo8SK2GiLq4Tzw=;
 b=K836Uc4c+o8OjbLz5Anc+JXGAsFa1z37Wbu2iFhEVs0RSWLsjQpAwGNR6NRigaTm2x3pI/lD7
 5JvMnDEqkVxCK1yKUz0s5aGjOvZsMP7fzCtDFZk9JHINddC0tcAPN3e
X-Developer-Key: i=supernitsuasnowpee@gmail.com; a=ed25519;
 pk=lF3AYHyqfrLglvR8YiBoxa9KJXPWHD/ZiyvRpjDBYE0=

The show functions of the audio manager module attributes (name, vid, pid,
intf_id, ip_devices and op_devices) return their value without a
terminating newline. Reading one of them from a shell leaves the prompt on
the same line as the value, and reading several at once runs the values
together.

End each value with a newline, as is usual for sysfs attributes. This
changes what user space reads by that one character. The attributes are
not described in Documentation/ABI, and nothing in the tree reads them.
The uevent variables are built separately and do not change.

The missing newlines were reported by checkpatch.pl (SYSFS_EMIT).

Tested on x86-64 in a QEMU virtual machine, with KASAN and lockdep
enabled. A small out-of-tree test module called gb_audio_manager_add() to
create two audio modules, and all six attributes were read with and
without this patch. Not tested with Greybus hardware.

Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
---
The sysfs attributes of the Greybus audio manager modules return their
values without a terminating newline, which checkpatch.pl reports. This
single patch adds it to all six attributes.

checkpatch.pl still reports one warning for this file: it suggests making
envp[] in send_add_uevent() static const. That is not possible, because the
array holds pointers to buffers on the stack, so it is left alone.
---
 drivers/staging/greybus/audio_manager_module.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/greybus/audio_manager_module.c b/drivers/staging/greybus/audio_manager_module.c
index 8a9f7e7d1766..2ec56f19b8ec 100644
--- a/drivers/staging/greybus/audio_manager_module.c
+++ b/drivers/staging/greybus/audio_manager_module.c
@@ -75,7 +75,7 @@ static void gb_audio_module_release(struct kobject *kobj)
 static ssize_t gb_audio_module_name_show(struct gb_audio_manager_module *module,
 					 struct gb_audio_manager_module_attribute *attr, char *buf)
 {
-	return sysfs_emit(buf, "%s", module->desc.name);
+	return sysfs_emit(buf, "%s\n", module->desc.name);
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_name_attribute =
@@ -84,7 +84,7 @@ static struct gb_audio_manager_module_attribute gb_audio_module_name_attribute =
 static ssize_t gb_audio_module_vid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
 {
-	return sysfs_emit(buf, "%d", module->desc.vid);
+	return sysfs_emit(buf, "%d\n", module->desc.vid);
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_vid_attribute =
@@ -93,7 +93,7 @@ static struct gb_audio_manager_module_attribute gb_audio_module_vid_attribute =
 static ssize_t gb_audio_module_pid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
 {
-	return sysfs_emit(buf, "%d", module->desc.pid);
+	return sysfs_emit(buf, "%d\n", module->desc.pid);
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_pid_attribute =
@@ -103,7 +103,7 @@ static ssize_t gb_audio_module_intf_id_show(struct gb_audio_manager_module *modu
 					    struct gb_audio_manager_module_attribute *attr,
 					    char *buf)
 {
-	return sysfs_emit(buf, "%d", module->desc.intf_id);
+	return sysfs_emit(buf, "%d\n", module->desc.intf_id);
 }
 
 static struct gb_audio_manager_module_attribute
@@ -114,7 +114,7 @@ static ssize_t gb_audio_module_ip_devices_show(struct gb_audio_manager_module *m
 					       struct gb_audio_manager_module_attribute *attr,
 					       char *buf)
 {
-	return sysfs_emit(buf, "0x%X", module->desc.ip_devices);
+	return sysfs_emit(buf, "0x%X\n", module->desc.ip_devices);
 }
 
 static struct gb_audio_manager_module_attribute
@@ -125,7 +125,7 @@ static ssize_t gb_audio_module_op_devices_show(struct gb_audio_manager_module *m
 					       struct gb_audio_manager_module_attribute *attr,
 					       char *buf)
 {
-	return sysfs_emit(buf, "0x%X", module->desc.op_devices);
+	return sysfs_emit(buf, "0x%X\n", module->desc.op_devices);
 }
 
 static struct gb_audio_manager_module_attribute

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-greybus-audio-sysfs-newline-a4d5f1b6b398

Best regards,
--  
James Poulos <supernitsuasnowpee@gmail.com>


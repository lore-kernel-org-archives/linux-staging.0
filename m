Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639687;
	b=vjwzk8pfoZ1BvYdT8t86ZsUIf21tjwDLExhA3sMCPtBy0y9gBPoNlHdB9yJtu/b422SM
	 OOoxQqpxEIVxi/jIQsYYYrraTMoDZ2UiCBW1p4jseDNHXGmE+U0i+u2zVRTbUFnng6lb9
	 i+uh7dWQhfxYAykEoa8iWu1CKRCRjb1wbs9KrSGa6jkV1a8aQEoomi5nD3FvHAWpgQr/n
	 hZcZDNLliGUIWcg2eJGHLv54QX4WbjDKxNrUv+rXx7JLKUMahJh7XEGzIsEzLsZpbRZr3
	 t8f/2vabp3k6XuQBRewiQ4aXMB+6ViEM6gUHsRHKKgysaDfRMHxpQB7JwMlqQVI3PsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=QLwxmQQqlKUxnLIPZczj1M4eNq/cnVlwFWnkEyD5sfY=;
	b=fJwku6A8Q2cuZIlfAVSR2D/c9vBHhC9IA47ovRmmF3uSNKsYUJFWA9iKenWCTkPqx9ep
	 Btaf+8UfCu2V7UeyrvaQ0X66RIO6BSNeZbk4UJZgWYgOModM6DoqiHC1PbOnY6L9WVWSq
	 2q8Z5vup3fZ+rxQhuLzTTUvbM+wtq5tqvhgLGJrPsJAOJMmIaKylwWjOeSY7yp9jRjIsG
	 01+edhs5AeW5yYsZY/AWwkE256Pjs7KfaI1FtxqrPCO40grFPSGf1JeM0uD6sbqkw5AJj
	 dn/aQn6buLZnFR8waOumSXmAqbBhXmT1cO+MCBUK6X/O4fF33yDImKoi/bTG8JtUIsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSyjhLKq;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108E8606A31D
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 10:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSyjhLKq
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so787872a12.2
        for <linux-staging@lists.linux.dev>; Mon, 07 Dec 2026 02:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639686; x=1797244486; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QLwxmQQqlKUxnLIPZczj1M4eNq/cnVlwFWnkEyD5sfY=;
        b=SSyjhLKqvh7+GvNS3kQ4Jr0bo67HBP/7sMoaRLE+spYNhiHF02Cf1b12EFwvsTgA7O
         BHcfK4D137LO2lINR2+TLXBNOHBtZbw/bIReJA8r+UsOmniUoVJOig6N2au9tR5si7Mv
         lV6sa8sDTyOMrVi0vE0rjyLGSGizeWJ/A7+0RWMBtshIOG0GcN4RnVtm0mFQe5XpK8aM
         f2bWXbQofeJlNMOnur6umeOPtSpYkdn+rNH2KpxeBdxRoD9qdoIMUQ7Zj00VRZnDflCq
         +E45YkhLUu3K/bKGj9eh2BdQFHeUkW5h19US/+1T9K/Pjx5dczeddI2BjPsARiyctPNz
         Xj4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639686; x=1797244486;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QLwxmQQqlKUxnLIPZczj1M4eNq/cnVlwFWnkEyD5sfY=;
        b=TryEhIW+vQY5ugkt/cdWIz7Rx9Q/x/5OB7J5zkWE0+I3WiQTJ3Ey3HkQXITR32Ye/R
         Spd5TeQ/o+fK1rxbP1lfp6VskgJ3So8SGINL6ujc8NMvYOcc1UhGIGBaIjwhpok3og9y
         7UE4ruktBjgxYodiKHUEEacQFp0keM+Muf/7rc6i5PoVcKoBVlNiJTv0eAsNfMCGpQ97
         hV35Vonb+yxXGtoMztdDXaGTek+UWql/hj/6MqBl+lnyzU+hdSEgBGPko/6IZ59GmJG/
         wsSuKKZoZU3SM98S2bLUpCN1Eg1HHl6pQETF0YeprgAodHP+yW/EWXR6f2nWK+T0fVrd
         8/Hg==
X-Forwarded-Encrypted: i=1; AL+hErHpCCFlLGsZNjfkQPdYlPUVCaMnEMBQJ0NKy2LqNQyCbn0Wya73BvoFl+jzQNYQ4hEHJgMzGhkUEIjZ99hh@lists.linux.dev
X-Gm-Message-State: APuU4Z+V1OYMOmYZ1ZQTPV38MNysab5dduYydte548wD3gNzXodDYUAX
	XA1nxaP4+/2S5QPYN2ohNHFbpIc6/mHegGVfiM4SQ1pG4Jpl9av/MydAdiaN2ghNciPsWA==
X-Gm-Gg: AZFdTZeSbj/BkWuY1G8agDles/2TLKbbZzyjELanfLm7ys5VnRh3jGulYvowi07urKv
	oRLuealSfV5d7sRi6quSutPCEskeAuTPoz3MSrmQMmwZMqW57pVFWkdt1AW3jGoa1MF3DsJTrMm
	DvsUjQcdCmJYqKw3XgxoJR5PjHmuA2SO9Y+PQSNXnB/X2Feuae4fxI93JdY66vuyRXwpv/0Jqmp
	sY7kF54Md6vhcGULGFUDjysaYPCBaxoLsz+LDtu7MlcbviMyb/XvJJ2bHInRPBZKC3sV0TCQy+E
	IOJHiY3RoxY9qr/DyC8LbHOILnFjgG6EJHb5ixsJsxw0cZKkayIZfHv00WBwp2PII+4f8Tveqk4
	2Jg40BCTJ7i8dRKDjyLbBuqBOG7Z3pInlYF+1J4cHWWRq8REgLIW9kTbki34bWq8kyhggH6AGUo
	mxUEzvDi9T0nOky/IHhNFJtBRyYansO3vkQnySbRE45l7dv2uRkk1+gGJsFHifZzPswX0TRXLVI
	cKq5VlM9AVn7RjDKNIykETNCdlVmIXf3RJvKvJwYcK67Gtt6OwIrggUWHkwrugSpQ6GVm8yNhDb
	n7Rs2EHBAX/vGzJOWD/7GJ27P8qpmwc8TMF/eb1rXu+wUQMwCvT9gz2PEAE2dYHMdlACsxTVdla
	gHPZX
X-Received: by 2002:a05:6a21:3b90:b0:3fb:5fb2:a4f7 with SMTP id adf61e73a8af0-41561939a83mr10228867637.34.1796639686212;
        Mon, 07 Dec 2026 02:34:46 -0800 (PST)
Received: from chandana.myguest.virtualbox.org ([27.59.62.175])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237b964dsm4919599a12.19.2026.12.07.02.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:34:45 -0800 (PST)
From: Chandana Priya Salva <salvachandanapriya91@gmail.com>
Date: Mon, 07 Dec 2026 01:51:48 -0800
Subject: [PATCH] staging: greybus: audio_manager_module: add trailing
 newline to sysfs_emit output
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
Message-Id: <20261207-first-fix-v1-1-1c4c61683355@gmail.com>
X-B4-Tracking: v=1; b=H4sIALOBFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMz3bTMouISIFmhm2icnJRkkZhonpZkogRUX1CUChQGmxUdW1sLAL/
 uB/FbAAAA
X-Change-ID: 20261206-first-fix-a3cbb8aa7fb4
To: Vaibhav Agarwal <vaibhav.sr@gmail.com>, 
 Mark Greer <mgreer@animalcreek.com>, Johan Hovold <johan@kernel.org>, 
 Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev, 
 Chandana Priya Salva <salvachandanapriya91@gmail.com>
X-Mailer: b4 0.14.3

checkpatch warns that sysfs_emit formats should include a
terminating newline. Add the missing newline to the format strings
so that sysfs attribute values end with a newline, as expected.

Signed-off-by: Chandana Priya Salva <salvachandanapriya91@gmail.com>
---
 drivers/staging/greybus/audio_manager_module.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/greybus/audio_manager_module.c b/drivers/staging/greybus/audio_manager_module.c
index dc90cc2d2..5737f2a32 100644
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
base-commit: 28a23309c8e40d651faf4cc3cc9b71458a11b987
change-id: 20261206-first-fix-a3cbb8aa7fb4

Best regards,
-- 
Chandana Priya Salva <salvachandanapriya91@gmail.com>


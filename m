Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338931;
	b=CLt4kAxxAjsodVRp6RO5hpKHEoD1DrSo7KO2HtwRlM0yzMYTCTgSNkaUAmAq4LR2qTCu
	 IYBKAaZqWgyu++9+o17GM/vFCfodAzf1BtcLTNOJrGdUdOLRpRYD2ORAkw9M2gBkz5e/L
	 Tx554F92aduof/TuQ0Gh101p0SiYyBBy+2YsxkrNmGqID9BhUjsDrZCAfFVF/bixLzwVY
	 YixwwxOIOIAlrek7kn1spHnBEO6Ys7KDHMpHN8DkfmkBzxtKEt8RReGir13CaHyO2ODOe
	 ueB1kVaDvlG8teBwdAJ1om06D05JNG+aM95qpZTcuRKi3oH8jV3Qyqlv3mw9NnrkO3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KNOm/qR86K/FA+ipy6HnaDJdJgtDS4qx6AD3f6d9byE=;
	b=oCZXvkPZBG63NlVD539YM8is2xBdJqT+3s8prz5PckL2DeJVFYEuy/N5Xe6VD1o9ICYA
	 NOq972w5PbSF0CUTo491oALGrjTXzUbaDY/c9XUpD3fVDP0l+fsrEs/xshu4/7ccyYl1z
	 Q9gr24u6rmnIQKILgVA5YkIx/0757kbtXNiNmCp7Mf9pk+fyHlFjGYAHYddTKPspEAyf9
	 07p4qgdRk7E5Q+hp8p4pm8Hz7yX9xKq4BsAYproHs92bA4TBErCsq4pRc4TYv/3rqoQXD
	 zSaOMMiyrWBSMhd0RKw5eKjgRH6fWNoBGZSsDgrJJuKbX+AVsZMHoU6FMbUknFXrjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIJBC+pw;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D87C606A324
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 12:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D87C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIJBC+pw
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso426544a91.2
        for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 04:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797338930; x=1797943730; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KNOm/qR86K/FA+ipy6HnaDJdJgtDS4qx6AD3f6d9byE=;
        b=mIJBC+pwZ9g+wKn2GlVW4vmk3OSfcVVtYKjI6MhjeyMDFm/gMzG+mrbhywa/0qvCcY
         7Xoo6rNn5+jBE5gW75zXuyzLyjlOU8ZTmkRr3I5uvAZyTpQaQFN0M/exdtDxRrsA/SOg
         2vWCgJGCtYm9Ay3iEz/y/+VJG7s2+OoKwcKDBeNCobZwsehPLf+kEJV2qFfXgPqmEtcQ
         dZS/2A1YMK0wcrq9ncS6YLBxKb6CwqTNKWYVfw4mnnOLYamhTObFJvDsHF9KVY9PwmHa
         OISX/p/v9oxQLA49yHbl5/NV0U6I7Dqy9WkiOR8v5/WQ63KDtBI27/SstGJwh5JZOfaW
         matA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338930; x=1797943730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNOm/qR86K/FA+ipy6HnaDJdJgtDS4qx6AD3f6d9byE=;
        b=GYQ190JmDbO3Av5B7X/Wc6FZmWpzeQoNuq4YbDpxSiVnPQWYp0S0kfk8wo7kwR1WvO
         iVMeb5t80/bcmfXh3N5MK2uBPoz3QWvSJFtSkavB1rlgjB940v73TZXWUYt9dCBqWBeG
         DD7yAeNI/fJeg5j86WRM1FPzw2lc7Kj8BbDNYHvROI+/UUVnLjMFjjwZ4jvQegQOcIUc
         +VDohWUFVk5MZR2FDtD0jOX7kJPFteMzwLJklDge30ZDrIxsojUDvIuAuFG6REKN3kK9
         iSFpyschWkAeGTNQDZ3NpBr4Pg9TDAeaSYkN0E9j65j6g7HvHJhKQgH0dQaFFR5jl+MX
         RFHQ==
X-Forwarded-Encrypted: i=1; AL+hErEeMqmkQhVwcI6IGPHfL+vOKEWZxKS4Vs0Hrf2ctbykHJuABCr2u47QfBPVdqT3bNhNjWdyzkClQbDVnCE6@lists.linux.dev
X-Gm-Message-State: AB4q+uGvIveiffXxwNODCjPfY4uCi7kv7hHfPnG4oCiC5S+y1ib7zO25
	CDPlXeh/l4uW9TDEJvDqHsR2z7qBXqKtO3uGgEqM70FA9XKg94p2ORzAMpdKP62l
X-Gm-Gg: AZFdTZf8Vb5N30QajZTQMMS3qd6X5X9++Q9Jp/koN3sOJpTS6/lITPQah45rUuCXT6m
	gO+Q4mRAi4bAWU004yytEDTyNr0q+hDyOkfHns3X36DZ7vqi99Oq6dUB2+b3MjT5+AnP47rTjz0
	UD4AbSQbFQSvYW0fhtg9sCJyHXCILvOeqvCYb+4lIgNhQSQ5v6Qtm16ALBtpt0RRdzLLHEtd3Ba
	vlWE4WUnh7lfHsfBqq0qFGwagXx8Xz6GCSPCc7CKUAOSrd2ulBcUYVJaYHEG40GCcOuXAFVT6Ax
	K/+z6UCZ+O8HSqUvp/FzC/Z6yIPbMF7iT9btj6l5IE+3RRWFjrE8w3jTYWnoP5H+xnn4+lqUChl
	8Sbl2i+VM7vqkg9ScKJEZmpI1A6NuRHZ0PJTzSA3nGXJLINbYi/2+NN0scn/nkttKCb0cTD4gXS
	VlI8hx7JwZpIBXRYzXL0hEALPuiQ1uliPAZrrVkY12b4+iESHm1u8PioNJyz6CfX55ui2yNwTJ/
	0CtU7sUbUMCUVZEMuRkxae68TA4Jq8tW2xUT4gQFyu4zKqdk9gl/9K5ImK4OA3rFAIwSbt4kw52
	r4mqOxe5PYIeGnByHc5RDm4xJzcqgk0=
X-Received: by 2002:a17:90b:5583:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b8e9fdd183mr7665746a91.19.1797338930359;
        Tue, 15 Dec 2026 04:48:50 -0800 (PST)
Received: from operator.. ([59.152.121.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm13917395a91.0.2026.12.15.04.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:48:49 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matt Wardle <matt@mattwardle.net>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH] staging: media: atomisp: put trailing statements on next line
Date: Tue, 15 Dec 2026 18:16:37 +0530
Message-ID: <20261215124644.41395-1-yadavxashutosh@gmail.com>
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

Move trailing return statements after if conditions onto their own
indented lines to comply with kernel coding style.

Signed-off-by: Ashutosh Yadav <yadavxashutosh@gmail.com>
---
 .../media/atomisp/pci/hive_isp_css_common/host/input_system.c  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c b/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c
index 68b0ad27615d..a9b493fb8ced 100644
--- a/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c
+++ b/drivers/staging/media/atomisp/pci/hive_isp_css_common/host/input_system.c
@@ -421,7 +421,8 @@ static input_system_err_t input_system_configure_channel(
 			return INPUT_SYSTEM_ERR_PARAMETER_NOT_SUPPORTED;
 		}
 
-		if (error != INPUT_SYSTEM_ERR_NO_ERROR) return error;
+		if (error != INPUT_SYSTEM_ERR_NO_ERROR)
+			return error;
 		// Input switch channel configurations must be combined in united config.
 		config.input_switch_cfg.hsync_data_reg[channel.source_cfg.csi_cfg.csi_port * 2]
 		    =
-- 
2.43.0


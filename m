Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667218;
	b=KX64T7kwXc/oW+Va6KbVw4e6USpkbgTc88YwX9c+RXTC0XULV3JOjhautZDDbz/8p/eg
	 Pyn9wx0bE8RNPc0iKlsHH07RXME0cH/wUeVJsFCbTOuooMYXzof0uMIAa/XepJ3NMbx+u
	 4kEfK4qdFpo9s7QcCebTHAud+T+V2rCH9NACx6s2AAimyduL32USIYn+aUwiiWAPJ06+L
	 qDKWmsFLSBJkc3JQlcIDYuxHNd1yMLozuGNVdo6oTgwW3zdiI/4y2GXv73h+89jzIQDLx
	 rIhwEF5uuAHkriF72mXM1uH9bC1i/27MdM4ob92KVO60y4bF1jtovBYqbI0DLhyRs/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Q7D0BHbjqKHGEwUd2gJbhqjwB3O3iJq4Nja3Uw8d6k=;
	b=iSjJZGlCW/EL2JUx7XRIeXeqPf1zhdqP6TdGGo0V6G83QLm5eVFb8j4N3TQEL9SMtO1y
	 xULp52jJleb577wiwrDu5pa/PRowhDa0gLoh1+cPNV0SIQwAnukqIC7SnEEWQEZgw7tJo
	 SwFUugbUqxQmuAqAO0ZuOF83+xJhLyf7R8rbmGeOVw7jWQVdTyxt8PZubKdJMqsiNQb8d
	 IoULaZkocu1yC/3CnjDEi5GDdE5bit/O63eSDzxDMUuJz7R8qu21kMx4YS2W33uVYiR0A
	 bQQ3OKPgwRafBYQ83jlW5+yxpHanG6cNmV73q8PveIw6j0WXs0gPTvOnDdOmRL7bPWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIRVErmq;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF59606A33A
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 18:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF59606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIRVErmq
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso3408344f8f.2
        for <linux-staging@lists.linux.dev>; Mon, 07 Dec 2026 10:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667217; x=1797272017; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Q7D0BHbjqKHGEwUd2gJbhqjwB3O3iJq4Nja3Uw8d6k=;
        b=lIRVErmq4gFs2RTjxvJFGDieFRzmdws6S54GHinpj0yRm3ymW3LXmLPYqy5eEpQC6M
         nxVPkUdwr29F9nXEJ2E3u4gvW4Jk2UkUAVNXHlzn8P5cdfO1tqp+BS+N61z6DXMdyqGj
         6VlVJiVuAGBUcohTsOIgdZ9wVgJXXh5Y9FPSDOdbLBxq7GvmTKo/qVa4xyfWeJGte3Ia
         Px6Ch7ZrlIxDO/U4McJ/MzYQSkKB0HCV/ef9ol/TuVWIjYeZqCbCMzaSqujObf1uVCKm
         vtGXOouXHF6MgqDUeLQ0XrZOJvwaWe4Tp3Pcn0Hxl8PTOnMVSChH1ssEni2uS3UBhdi4
         yj6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667217; x=1797272017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Q7D0BHbjqKHGEwUd2gJbhqjwB3O3iJq4Nja3Uw8d6k=;
        b=ocHffHUxLKFGV5XJCN9Y/cg8wJXpTTBDVSvwByOUDK/fxmGB3TvyHNxYgoW82XumFh
         a/gMG2fUY4EhMqiYZ5AsWVkm3TsUa2eO+Kr8BN/rgOE9tUlpwBwVZjOevfYBjI4Ejo4T
         04Nw4B1y9NBRPHRm6esvG7+baZhWHGmpPbDyGQoE01NvRsQSRtQGUuoJdgMNqdbJ1zZO
         GLjaGZlWsK5L3lfk6XWm0dwadb104hP75LieNr73P7bHvuVbU2z506o81Oz8gIA3nNRs
         hLWDwnOtJIUFcafvHikWrImBHcCbGqdA4QuRRKQaVdILEalITdhhmKPNU+x5q91ie9Wq
         T9eQ==
X-Forwarded-Encrypted: i=1; AL+hErE23u9l7gDxJQ/Qlv+GHkoXCqPY6THBVNTUwqoFZjqBH/MYhLOhi93rotGO+NVj8YX7X/p8zKSNvO8nXkIm@lists.linux.dev
X-Gm-Message-State: AB4q+uFNEaPv+HNe1Anz2K+GN9Sv5BOrq7UNcas/6oi3B8YRm6PPx7WM
	LuyUgR8qJSfs0kRayDzcq/1fK0km7qjQsFi7zaZw3ji/JRDH/Ai8264s
X-Gm-Gg: AZFdTZfwM8lvUibZIhOBXQcwF4N8uhCyJOPymyEfdI3mVmGpczF/Rj/CSx8MgKSZ5Nk
	+AOoa/5P/JtCH4ezHq4fC3/k7Ky20u2To8FUdNzrPaBIxaA4KwSbHXOITUzPe3xleDn0q5m1kZX
	UdsNvIbhNAJieGdcq8si9RnQWg9TI4ETkhynYPQEFEukBKqHmU+uryiabvfetzgVACXeuNsPSIn
	5a8n3W6NbvViOWKKME9Y6wNihM5ZV3hNPE/eXW28JZyDTpmPIMEwyyUMfTF4mRWkcLqqECbFueF
	EtEdApdgAH65G4okHaTMSvPoD0rtLBs0Xur6lS4IXjkHf+YaRqiixuzPsEUVoPlUVv7v8CtEG2I
	ksjaJ3KQBRtjbOihMbdclUJz6ZX+VIkP5A2yQoqMmSbH82uKeDtTVDpSsPwrZEX8CfhXVmhl0zC
	F/tCdZXg+NpzvFskrAvQ6hyUzDuG99NGLp80GHb8Wutzzz7tajYv97GfluXWC9+74RudX5cEbYY
	cLjGLM/PINC+r0VQbfwoPeZVANBIojyxqW10k4zn0vbdzLSHqpsLrNuDv8Lh6kLFnLM23reK3VI
	L4WjjRbRH1Mnizxu
X-Received: by 2002:a05:6000:2308:b0:4a6:9f2f:414b with SMTP id ffacd0b85a97d-4d1ea1d5dccmr25196118f8f.32.1796667216560;
        Mon, 07 Dec 2026 10:13:36 -0800 (PST)
Received: from q ([169.150.196.161])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc422sm2264613f8f.37.2026.12.07.10.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:13:35 -0800 (PST)
From: Egor Rzhanitsyn <valtrec2@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Egor Rzhanitsyn <valtrec2@gmail.com>
Subject: [PATCH] staging: media: ipu3: remove unnecessary blank line
Date: Mon,  7 Dec 2026 21:13:01 +0300
Message-ID: <20261207181301.308355-1-valtrec2@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Remove an unnecessary blank line before a closing brace in
ipu3-v4l2.c to fix a checkpatch.pl check.

Signed-off-by: Egor Rzhanitsyn <valtrec2@gmail.com>
---
 drivers/staging/media/ipu3/ipu3-v4l2.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/media/ipu3/ipu3-v4l2.c b/drivers/staging/media/ipu3/ipu3-v4l2.c
index 61fdefe78c3d..550dd8aa78b4 100644
--- a/drivers/staging/media/ipu3/ipu3-v4l2.c
+++ b/drivers/staging/media/ipu3/ipu3-v4l2.c
@@ -753,7 +753,6 @@ static int imgu_fmt(struct imgu_device *imgu, unsigned int pipe, int node,
 		} else {
 			fmts[i] = &imgu_pipe->nodes[inode].vdev_fmt.fmt.pix_mp;
 		}
-
 	}
 
 	if (!try) {
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538080;
	b=xgsu0jraP8gnfyQh+MZcA+LTP//cke0WhOu64+1TTnhUD+U0WmKM1rs7DV1F9IUnjIjh
	 igsgVuGnnNTRZnAPVlWRKXaQQw9I4uBvQJ5uieB8LC18pAnkzIejh+oH1EBln3HW9s7I+
	 SAtUZPwPYYSlaqiFOOf9NkVbGfdL9qEi788xdo/L0skCy8SR49t2rCm1+vzBVaLKoOKQ1
	 /Sgx5EWgJ/mjHWt/mhcX47WPBVXDYNMnDYv82FoPRChqTzN/aBCJiPHQpe+6dusDUgGo5
	 k5fEI44YRO7TQIUGRRCQUPMKGfBjRYc4wbJ/2Ku9XjIIUBDhSRLYdI0iSvnqI6BSWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
	b=lkv3JbEkZ7ifbJrkZ2z3Myju6brboXAE+36CdMnq2sugiQ6kkKfO1suoae/uMBRZd9pl
	 6PCY9099cxzYDSUw3g5pmrP1F/RWYd2OgxJlYIhbpV252qpmsMpsNOYrSiKzDYWA/FNUg
	 d5QYYu7BNkGSPKYEVxX2tWKJVKtU/5XbVGIJyLouPJOtrrj5drzNyjlvyDuKyQ5uYBV8U
	 a0PD+gEMrf6fDtFOiTtLK+Vz9YGfYQA1Bv/TLSEfcOOK0OBGMtb5d6AIWC4bfTD/na6xm
	 b2BD11/tIXPr1fwrY1KQr7w55y19UL4t2qJNMwiWLe0mgFjiIzRZuAmVMDQXdPI3lfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sffb1xnu;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE58606A323
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 20:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE58606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sffb1xnu
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so683477f8f.2
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 12:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797538078; x=1798142878; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
        b=Sffb1xnuIeelva0IvMMRki9k/yCAPMm9JChBbaFVXbau36ZJLZzOhnTJbEwNIPk8PI
         UgRXymAjIO7vO21/lioFbJfa8Cq+/DBNukWvs7rHQS8AdL02Lg39SJGXy8Bo/wR/6L/9
         cA9tdic0oIj4XEaYObaA8fUozVIXBgrNVR/YlFXnfMfu5eZ2E/LdJBhi1NrbjHc0CeCE
         1ZPfgdzxXVa4LtV7D4qgaMCwHaGLpyrkIbjkuqp7ywNpwBXsz2DWFJLcDWKEwmicCwpH
         p8OpIrfNtgkl4JrG4pwnfXlLoLIHW88/s61rcpzOZzqP8cIR8AnLf7hJyO1hYj2sVL33
         7WEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538078; x=1798142878;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
        b=CXLMWezSTZWyxxTukg4h0kEzHO0q4NucszF8f8d69yUlKT2fwysEASrXy/2c7t0v2K
         RlV3fespWdBn9FFX8Fm/6iJxNiJzl2kLXxXoUeAD/0yfByWrMtELMjEx38hzJcFYkPOm
         TvDtwx/fCe+pm+1bCDhC85HRnrZ8ahzJUGtcqAhR4mcmTqF/7udEHNO/UNN1cmOwx8nw
         iSSjfoL2AZVq417CjuUntQbPwyMLYQGY+8zkR+YaRbY1ShQuDfJTYvi837xpHm0zegoR
         Jz2xxmYTG/hTUIpem6f5/B/Ahbt5H6SLaeaInyobirpuecDfo2N/qj1mtUo/uDm+SkW3
         bmzg==
X-Forwarded-Encrypted: i=1; AL+hErHi4F90AMPZ4XHo4EWljCxsigf9LZwC3Ulw1yEHjHjEtDZ9yRMeN2Bp1eOmE2YNe7Ol6cLxAzevDoIp9W98@lists.linux.dev
X-Gm-Message-State: AB4q+uGvXaWHkcKhFF46F+dePnhqMGrZcmEVwzCHhFie3UhNLSnjmNJD
	UT17jTFhX5LN1I4wKHEaBfB72qNtMpGW0i83hG46MZvAtdj7EDFVDuVO
X-Gm-Gg: AZFdTZeZKfJKi8qZ6PERqvLAr1dzxoBhfD1YBZ88RtfJdHSn6fQbcKJ9zM+x0uZWKz9
	oCTjvClreGoYT3F3FRtSYoVKWjwoSA3nfb6NAU1D5thLx8ouJaZgCpJXFvout4AXzfmRwUvC3JN
	/oSCObYn0I5mblfiT5KHssSNm8Z69K4vZHHjzmea4aUOHIZfFPWGNKLUJsSfpocRenIQVIUH2kf
	zp1zCN5RDcJFTJ/TerAW4tXwlxg8n+RTQ8zJw4Tp3/zvXAhd4NyDRqB3ZXaC3fNMMxnDJlTPVo9
	JmJjT2lF/uwaNSgjvJCcZ1qLkEgNMv2S5VQy6bDB3QvLmoiI9WCGQ9pzbgquApw49CUCAwrv+Nw
	i66st2eD4JpZIuFt0huJeHfIwIWJtO54cvTpCPaNc8nF2hUKNab3gfN9qqkNjURXDFj3t/gqDLg
	3KfhNflftBkCtWeu1r5KZb4lTcGNubVJwXvLBju9cUYgQfGaPx4bBXhgJh6drUmuMMtzY/9fkB5
	wf+7EHcQrf+51OmVHFZAppELJdO8ODuAnHwJeDrYIRXYx7M3iR3eF7kpiIsoHdQoKeenqaHKoVz
	lYhLWqaK+w4a58unDnwUCZWb4ozF1OYplFKN3nFUNL6G0VgRjOjonroUTHPiXZ/4FHc=
X-Received: by 2002:a05:6000:40c8:b0:4e3:a4e:4370 with SMTP id ffacd0b85a97d-4ec1f1aa4bfmr5846352f8f.34.1797538077912;
        Thu, 17 Dec 2026 12:07:57 -0800 (PST)
Received: from Matej-PC (Cust-249-48.Ada-Net.cz. [95.140.249.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7a7sm15060544f8f.17.2026.12.17.12.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:07:57 -0800 (PST)
From: =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
Subject: [PATCH] staging: fbtft: remove excess gpios kernel-doc description
Date: Thu, 17 Dec 2026 21:07:15 +0100
Message-ID: <20261217200715.71375-1-matej.pacl@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

struct fbtft_platform_data no longer has a gpios member, which causes a
kernel-doc warning about an excess struct member description.

Remove the stale @gpios entry from the struct fbtft_platform_data
kernel-doc comment.

Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
---
 drivers/staging/fbtft/fbtft.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 9a9c68b70..55878231e 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -122,7 +122,6 @@ struct fbtft_display {
 /**
  * struct fbtft_platform_data - Passes display specific data to the driver
  * @display: Display properties
- * @gpios: Pointer to an array of pinname to gpio mappings
  * @rotate: Display rotation angle
  * @bgr: LCD Controller BGR bit
  * @fps: Frames per second (this will go away, use @fps in @fbtft_display)
-- 
2.56.1


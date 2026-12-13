Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797191194;
	b=fZ4n8GmvMAkYQE1HJRcZldu+elNyP+xDTevPankPkFXSc/oF4p4NiIkXlzLk6hZU97MI
	 a3BdAqyYtOiWRlZnqbvKEWJO7OdN87tDAFD8iWh4HLungaEuZvSpNGpDQsbWlycSjltTT
	 /SQT295ZH3F4SV1/sjJjmb4iNTHv1A8UobZkEOIUKRwlp+md6FXEziY45YOKwe+l1VvAd
	 RvqJGjk6XFhpR7uQKJ9Ou7vIv9IXNMk14sm7gV2NVFe4bgjSNPFs/nHuuyOuVtXUtU7tA
	 k4VyTOobtBecte6ym3WLtlbY+6qgtDhvXSIoiL1ODaHAfnlLPBvRs1CL/o1Yvq4MhWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
	b=R0FSDB3iA66Q5PHbhdU29PU0f4dlvRm6ouieXpAd1o/6qyFDxOhCwnF2eixuUADfJQj7
	 hb6o5tVGBdE6tyCsI0L+pqyIyA3CofLA39gbYYUeFGfAUdRaPe4VVNLiANeK67uNf/Fvn
	 CTY2io2+R3qPYVIGMA2I3TbCwxgY1eXTi9lRrHD2nJGL60OtSZm8NSDytumhT2dIX0VhL
	 lCg2BcfRDafBCGu84LbMJxrbKFGLxWURSYJTa6rwWCVwF6nnrk7xGpM6/xHYHy6hJbEzu
	 D1ub+7CX3WvKimctSfzYYtkDeE551IIsY84etctcNUuS3iEs2XDEsbZ3zUiptsuhFwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fya5wYRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A55606A327
	for <linux-staging@lists.linux.dev>; Sun, 13 Dec 2026 19:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A55606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fya5wYRV
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8451a619da7so1695240a34.1
        for <linux-staging@lists.linux.dev>; Sun, 13 Dec 2026 11:46:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797191193; cv=none;
        d=google.com; s=arc-20260327;
        b=EXag4IRVD50nINzj1ZyysI+AxhBej2XGdy9S/aVSx8GdGje4TfwfVggesy4aEIG/L2
         meGNz7FkZ9VMY3nGfhUzaNTeC/lGe2LbI1rR/nBpvV57cBYqC+QsLzzUjMtrUYzrsF2V
         sp4LFLz6dl9oAfcNjhsOUXidveKDc2hWQepRWNb/AnXKkC2iNyVe25+xA/x3Z8//4Apx
         7KRjQGUm233/WVkn0+Ye+EbY1JZG6JGDc3I8u21eDQ7wf2oelLvCDX9vA9UxkGifI0Ww
         /51QEKIQCIu0gJJDw6r1bWPasqZeeYSFVJxFbI04yQGXkhc8p48Gtf2sSrDoxzpeT7tu
         gAdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
        fh=IGfSOjbMcxLvF1NNpKRVGBVzhScj4NamtZ/CMncbhx8=;
        b=F8wkGqLxGNd4M0Q+KZJCEgUKaRzdMxBrJ5hmjVHiUMZCjxV4Rks1hq1FNIWHvFc1T/
         y7fqU3teXouPxGb2z2S+0xe3V5sZ9pk3e447V02t917nGj7l466anGhAolY66p7rCbNn
         ZC1/m6U4SQrMmW5tWT+E8J7yAHt31g9lgVCcHHLF3gkc4EuQ5nK8uMR5xnMvcKKbn8op
         dCfwhpMCZmmHm+mU8/vkQoWh+f4pvikJ3/ZoX4hOUdJJ0NjP0Z4fB5OvU6Eay8a2x+5C
         MCP7BHcKP572O57T7Bbxp1x9HyNHvmmxXCUGmoDtHtK+w1O0rgCMuyLsGSGVb7Zzn+d7
         Zm1w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797191193; x=1797795993; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
        b=Fya5wYRVNY1DTL1DjryJpFgjHyYJW+Gk/IWchxVOFKAwVYou8keun5S/By9K7lOtMj
         hDRsCjdc+DDYlp1cIPhdCX6F8bEJ1jJi+y6hAieWQrkY27LGWUE/M28Zh5NjLYiXZYFX
         mQHhnQeUyCdeYQaeneHKT281qio7/FWwxUVFG4e0iSyj5ZkpWr9j60r4TAGHxcwRTnh9
         OfvQGVVO8zw1puSwatsvLsKNLr7B4wtScK/mz9scyq+Lkp59EGF1WSnxtI4TJBSocEmZ
         KIwN4+lQHCgLeIFckesLcQaxSsnRT2h4chVCncVfciwuK6yHIke18v2/6z0isfN9o6Db
         bFBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797191193; x=1797795993;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
        b=0tnWHaJguMbHMt0/9AR0udlRbH/XaKS7pBBPoLe8C68PrBDU6d+bUJ/Jc302Vpm8s+
         zMeG931/jRMPdCig0b07DopQxK7hnYnkQgseo5WKb+ZL2AXdsMvF8+aDmgYG5fmjXcjZ
         Of6P/S5XTwe4E4vg8GhqRk+DVbnOOCUmp3ZY0IzHB5x79n0DmOTDgAkIUD0+RayvoIKN
         Mh/azd8+mBuYhH9UxoujT94B0/3v1HNNZT/Ls3AEYAMB/V2R70LPqDxQX48TpQBjRlep
         SgpwLejTgwX/cPxVplzM7JAuGv5U425GZwysXk7165XC5zolg+jWJ0ZKJtRVK4sF8wEe
         FD8w==
X-Forwarded-Encrypted: i=1; AL+hErFNgnXmGKiZBZOg0TyWelA1ygp9MJa3ePB864OagdQ74U7Z0TwQq2FzoyHkP7M0ajZfJt0GEtFm7EvGfqZc@lists.linux.dev
X-Gm-Message-State: APuU4Z+XS2IDSX2jMiFGQeACOEw4g3hiRGM1QpnJaCN4er9hybL22sJO
	olZAKWGjnKXMR/xpDuroSc6KPQrkG0lFfmWZeh8IfQsC2I6oEgxyoTQ7mciVKUC83AZoO9mKNFD
	jh5z0KGDuMdQhRW4Ann0Fl2uzC+qJRt8=
X-Gm-Gg: AZFdTZebM3ZZsQN35dlHoBqWkwUX8Le/CRB2KX2P3y6aw2iyqGJq3XQOPQZtA9gWTR6
	9zmt1WM0VDNGxHzhSeq/Z8onQMAc/LjrITIiXUO25dYAxNt0HroVQqh8DGbMSsrs0EUE24ZYaBY
	o8B2n7uDu+Dca1LuGJOhVXkfD5erL69c/RPp/Dunt0Z9mDqwL2hD4wtShAgLYnPIdATWumam/U4
	83QD/42r2pHHqfAehd/D/xNS12uF+Ca8LEDMcfGMOOYWEw64U5pgKsTop77QaKsCgKaFhs7/J30
	HLuOxm0rwEB9aH/SSFkd0QW347hDQDPih0NBy/9rpKlA5CKf9sbVYt8PyZEEljPg3YQshM9YPqI
	DjlWpae+hfvaGVJ/8P9H1zb4Ov7hcxtjvGSSP9A==
X-Received: by 2002:a05:6820:998:b0:709:529a:478f with SMTP id
 006d021491bc7-71c623cefe7mr4346237eaf.60.1797191193007; Sun, 13 Dec 2026
 11:46:33 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Mon, 14 Dec 2026 01:16:21 +0530
X-Gm-Features: Aa3M54r4EzLXRtW4VMkNxIbJPnM3NNhVoRsbECPGLSTyYbfBhLyPEQw_ohMaSZc
Message-ID: <CAGLmz9J5c+w4mmTmvrQUTT7hT+oX+w2wuTfLYkUHBnR5pVjjSg@mail.gmail.com>
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: dennylin0707@gmail.com, cenzhang@linux.microsoft.com, 
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Andy and Greg,

Just a gentle follow-up on this patch.

Andy and Ellian have provided their Reviewed-by tags, and I wanted to
check whether there are any further concerns or whether this patch
could be considered for staging.

Thanks for your time!

Thanks and Regards,
Himanshu Bakshi

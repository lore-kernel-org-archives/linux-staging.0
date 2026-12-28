Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798456210;
	b=hoeqTkhdYmLDJJJSXN2TvyOE+HPCHPz+ZX2yW45GPXGgVbEjGryrRobTu4XQjl6lCOvp
	 fFH9VsFxx03+fvmuoeJM3iVJrAu+mQHvKgqmKs8EPfq7cn1/s6lNJEr/ZvOzYQLcWvsYP
	 yPUv4AhRh76vkgEalEsSRSFlCkwgcSJrKzSOlt0LKO9aM6l1qGpVDLSfN2f4N+6KhEaNj
	 WWbiiqB+PUSvqYoETZPOZvAQGnmhmiUPXsxehZXZHUeDWqhA7OXaekzEmbyIES2sKpoXE
	 eGVUUIsSxmts3k2rMH5KwbAmbePA3Y+g9Svfd0FITRqxJLKzaUK72MjLDKNzBhjXFtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
	b=qVCTfw1saTjhMqZvP0eNoBSVusL9WmJQUqi7hSslnaSE3OpuNoyAV6cirEttWIPrIS76
	 Zg66pR5N4W1ecKSIBS3aEGtV+UaxBUs+8fQ3gyJS7DZZXaUEM0R7KXad1UVnl5211GERH
	 j0WRMpzMlqzz6jCHlyTKiYZNDZcWfAQ+NGvXqVnO/Hr+X2kJTI8HF8rVcXabzTiy+pKMT
	 ezMDrvgLSRiW1qOFZoypxiV+tlVik8LOSnTDVwf1DXxVLP/FMcTRxnkiNH/Xd6OcxBVOx
	 N0eHiNbxWwdZ0R7/Z74QEWdxfll74RB/jIYg/2TlcDOapPKQ6jmUf8Ztgvr0RHthfpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0tKOhVS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F90B606A697
	for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 11:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F90B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0tKOhVS
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c3506ec257so33314391fa.2
        for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 03:10:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798456208; cv=none;
        d=google.com; s=arc-20260327;
        b=aOamX7VfDTMaAFjeu98EXqR7DYUabaAQU2A3eF0EniX5hV7695ncbig+KjlHmBl+Bg
         zGFC4U02DF7nYy1jvmWXO5Us1G3cc+EjRpjshgWykrzyaKqhxcVNk3AhNU5ggno/Cp38
         59VIdEoL4m4wkHkHIAto2lpAMIN/XCvfEdbmJdjWwABMZqqqU8TdNtRd4vYIUvC0Si5F
         E3QK8Os3EUhfAE3AKsRhVaSKQc1Kn0ZlGMDKbT676B6tQie3Rv+n8grZBi8Qjj48G5Sp
         vmT/ahs48EUYV7uHfsf7cclsnbl4+o06w3IFSTw/Ryhrz+eekoMFfBXj8R1X3XWZkdMy
         x+sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
        fh=53jwF2dhoVBlpT2IhKUbEafWROqZ1f/X1jqREcurhHA=;
        b=Qa/s01zdTF+89vRGjeAEKyl1NKMsHWKNlejJjUnLU3emL/Ge7h0pvFri8d52fh4LvT
         H6qn1gcWBxJ0JqrkYSo+XotpzFR5s03i2UpLcGQuy1tlst9modmbMP+Z0lVLSWW9BwzS
         Df7WWNgeaWuwNT2MI7xrnG2UsoJtiMv6JSEATpT/IRc1yWRJ5v9Z1gpp8sNKKRTDzypA
         h0c953QsGeCHpPaInWvLhHVb/HDpVgTEnDp7B+fc1GVCC1zysTiMTKv5H4KFklReDpM0
         VjKbBvhcBKL5zou3CcuCPk36uaEWYtHzY5x0YOlYr/fNLtnuw2vG08nHnSr1WxZvd8AP
         toDw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456208; x=1799061008; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
        b=M0tKOhVSqDvK6m7cZGHi7vXJ2bDAJ+j72AMuGlkt5JuTb6HkGO5uBrL5shDjxAs+Ud
         VZ3WTAeGgLZUHtfXnbgFoutadSYX+DwVDHL0dCjwjmpF+uEhYNL44ThJ4gbr6ZeVpMjz
         G1nCqe+CYxpmarch9wJnD51Bs19CmFrHbQM0VTIzbup8nVeset/OBPRtB5Z/ZFolMX8L
         lr8Ccpwlg4jRxcDn5IYo7w+MQtu5CDVfk75i0WTvmICcSPvSyJ2MP0LI6YnYh/oFzDxx
         5PzI37mO3dt2OZTdKcnjCrJvZ1mbV18Vb+GiBUmYhNwcDrZoCmV5UtR2Hhyuz5Ioxl3H
         6DBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456208; x=1799061008;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k1E8CazlzOFkxT0EPw9LVepmF5jqN4g8AKKQugvv6fo=;
        b=PnqGPHlAS+ZWHTLawhywxgWH5ny/7gcLy0gWgulKNLtnBYzbnRSe+fnZt3Wy/tWIvP
         rNp4Ysc88VhLMhlJ78sTiSzhco5JeoTaSPX9VFzxBUVx5Mg+JoAbGd3G+s7l/B6r8Frl
         hPnqU/HXaf3DTK8uObqNIYHj5EzarIZ8jAxxjClBAVh/ok75psRXsL1+et1oC1oDTsZ5
         4ysA8rYN7FTxmqI34iv4UWkLwHRT16Rdb17948/ftIlbW9w/kwp246ocf8JdMkXTL2t7
         wwuhKPrp88pJCswL5+Ly3Y5e2r/by0SrUSHTYMB9V2MJzex/9Z5pRLr6R4aJT7rKm7Em
         RPtg==
X-Forwarded-Encrypted: i=1; AL+hErFySo3wsmorNlpD4xvIZd+ih0FAZOClaVRRo6yaQRidbWY78IYgUARx6U6H2cestii5963fyMDa1fJ1JHBi@lists.linux.dev
X-Gm-Message-State: AB4q+uE7oOouDwNSJ/tEzoMi6JbJHHQ+Qb+4bZQ/gnBRNgz7dsbBkDtb
	JSfJI3CQvInyyCzKi/i0ZFw/ow3fWuFyuhb3kvBtNe/2Gitk+esSls7nnCMKHnA/oWRYFjEiGrn
	sHPqVrbRPQfBEcMvCJvib6kp9uWG4KQ0=
X-Gm-Gg: AZFdTZfhx2pb7O497Kp/Oiv6dV4pkuyWyvZhhWRSoudLIaJbgbVvlpXfEvM+er+nN+0
	nb2QEcnbKCbDf9aqsXyD3kMbrAdJjV37te7H8SG13hUr2AkCT9UkbyPJ7sIUm9Ts3WYgz0mlu7C
	ALhpreqcBwtZdUotfTcKbML1dpXrP39Mn87E+VA3xf9HqW5yB0uEOHeA0zsjmAIemQv5xOCJ/rs
	2TNt2PZmqbPoA+tUWR+7+BIxfXxw724uRzmYNm6wAro9YxjFL/R/0JlaPuX6g3YSpaeIyIVrM2r
	5VmOUPOgVx2QwdFo1ozNYyGN41oeE4Gs33lMIcOjKKmBhjC+NgHTTApFMKxIxmm0+i8R9GpVrXJ
	kMFBCzX/Uas2UVs4yHBY4gvdEXQEBrqHKq63vPqFSo0bJBmk0B3nzMIlryDVEeBCLj8T3QtxBZC
	C3JgonBli88GiP7prWlcE3oln/Fz2liVVI7MkcLyhNiIllVB/yZbTC2xLCs1lhy7DMxlzTh4R24
	YRiBX7b3t7B72WT6/eU
X-Received: by 2002:a05:6512:251e:b0:5c5:c293:931b with SMTP id
 2adb3069b0e04-5c5c2939486mr3803458e87.51.1798456208249; Mon, 28 Dec 2026
 03:10:08 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
 <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
In-Reply-To: <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
From: Yash Dodia <yashdodia.work@gmail.com>
Date: Mon, 28 Dec 2026 16:39:56 +0530
X-Gm-Features: Aa3M54ptEBwMLxrXvnKgskW66m2-_w770yu608un_ZU5lXZmBkD2SnHWlm1i_TU
Message-ID: <CAMB3tSmidmoHUT5es3Bu3og7sY05b2ewU01Q9BU90B6Uzg7ZZg@mail.gmail.com>
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, linux-staging@lists.linux.dev, 
	linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy,

Sorry about that. The first mail was rejected by the staging and fbdev
lists because it had HTML in it. I sent the same patch again in plain
text so the lists would take it. There is no code change in the
resend. I should have written this clearly in the resend mail.

Thanks,
Yash

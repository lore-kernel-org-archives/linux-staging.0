Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798570006;
	b=t2HhnnbcuIAe3hpwVyZGXnIKLmXDwXAfXC3JoFw3XNoYgA0U0OBcA/OPHxjNWtVSTfF+
	 NbcnT8+zyiHV+mDrbgddEacCW+0/Pk/fMU+2zeggRNv4aycjgux60slDXD9a6cubjQ5mb
	 2/wqeTtyizdMF4BspVGhLWo6+kIhRKYyQYK3cB8gpmuRiTl6bQsO7PMDbb1IWAcVW16w6
	 RGn6djQ413hVNY/YH0Xp84YcdN1FKkA288/jsvgbwCgvdMQkfkMYqLp+V31+bePB9cUgG
	 bX6gR+NtP/FaP/eLh22KQUx5l7k46F3ytkm9j0fBSY6f5ez/cmI13tZEPiRslgkYH8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
	b=Hb9Hjiz3KK/kNDNHUHNCwcNQ9TjdTvyVUcWrmPhOd0S0s2oa2bh5SLkspyPfEM/l7yVR
	 LInBO0Wyer5F1iAgm5sZ3oQwbQOauLiNJg7mwT13MBMFALySfiNd6v2vsrpLowdur3NsR
	 kBdAaqw534hggQiyfIoJOZnHaB6TAo3c6EYqElk5WKrDIlfa3uSg4JFTa3K+/1gKLU3X4
	 CfN4562Lnwl0Famlosr3siFRgHOOjpDrKlvLkutcdL0m7knpZMSUBIT1sRAWZtsvv+An/
	 XWaMZpICkh/8sRLrQKa4xCVdGlFbys0p5b00P8pw0CYGdeAHSkuaNIX0Zzul+sRBPbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P5g/MDVz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1611606A695
	for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 18:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1611606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5g/MDVz
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b921bd4c31so53845177b3.2
        for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 10:46:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798570005; cv=none;
        d=google.com; s=arc-20260327;
        b=swrtl+F1Yx93Q+fJ6SJGsi6B+PY5QMiqpJw5zUuIK5JtNu3ZfZks49k4GV4Lf2MlO1
         2ol+yJk2g/EugFm+BG96mSlOrp0d3f+1r7ChHCLhb84OGgSmMxyIZF5LAG0B2SSSo7a4
         1HHhBGo1OxcTLPNUMIxh2dZ5T2aMidJVxmJuQYK/69SuUeke+7QppxdolsHQHkNJBeq7
         3NJgqnAq37g0YmkyqAgMQdprgI68IlQa3Glcrirhv/HhE89VmurvGR/5Nzz1N29PWKFH
         mXGsGDdrL4vwgwCRPOzF/DFLY3WD44twCQygZ/SToU9Z2XPiaJ8gcnCnPpgluYRtI8Xw
         7ShQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
        fh=rsstIB0O4HFzf5Hooqq5uEx1s20nq006YP1iphlXJRI=;
        b=fTOE2ECHZFBO581kh3NR7Yp6PCMQZZ3tYRp3mWAU/UQWpa2FC9vMGGy8Bd6wJGRk6V
         gAwBL01Fn2Ekf9SXSrpOcPXivdxJ95tZbRUBDoyLrLUC7p5C5y0SevBAMQNrEh7CCXst
         Xe8xxO4jHT3R+TcKp2j/LwJjXBqT3YET9hNuxG15T+zZVXOEm0OUwTmSDPMkscWYcePu
         eURi/tOwcf1qVnlmL5UMZ01y1zQIGTvXY1u8fzTl9S1ilG92pZoBICWfIDGXAiXwcpFl
         b3d/CCpqMyysMvnrzgvsa1FAGt0yBSl26Z4vbfU+rmzdOedrS9wtxf/2rUpvbNTeQpWZ
         ZPiQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570005; x=1799174805; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
        b=P5g/MDVzffSIaRtZ/3R0o0/TrqQc8dgsRI7cgjkS7Ws0ZLWRci4hxSCrQbPayMCyuh
         k9BJyYWIiGVorrct1gAqqLMkLLvlIILuPOekb1W/oF6ant9O8W9cZk8h0jLDmt45PDFK
         pFQZciVE3c4vJLKmnhvJEiBrusWI3UKRv4nEpaEnQ8MPNRTT5ZLPiJSpNAvIYDs7UMX1
         KJUAjNv22jVW5nnam6frUWJYm76YUilGTDnEp4f3kffRBMEQOAs4M17JDmWqTNOoDLYd
         8YzSCzJ38yO6Xl6qTvJ1zniy4VG8B+jLv4ThO+aSYg/TVgoOEbYroFlWhryijgMLcMQi
         V0yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570005; x=1799174805;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
        b=Y52GSpcYO/+KUv38K8jUWUrCpuGwLrDXBxkEZxEY9Beej9oplwUjhq2a/cPGBpgJnl
         lfUrOlCKX7hqKpMgqV3zTEAaJsos+V74E7621ncc2B4yFukSzRsj9qFvw+9slIrq6+QD
         R04v26YZeiiPdQg+uD3FkVAihJzR+VBNPgHWMSOub1TpZDehOybBqO+JnTh2LDwBcof4
         idAksBGm4QsUIbDoc4RIWaL+jbwW55YkbDxg4JJDT7eacrED+gQX7ZSZ/rz+xt7fMZkZ
         +OP0y8iTy5FeEt1nesoTY9dL/ZxBqcGT98TwYaPRjZRbp+CEnyXhYWRkOuoNBIjVE+ua
         7zhg==
X-Forwarded-Encrypted: i=1; AL+hErEDcUnd9dScLse0r8APmmmPoApOvxUJ7ohJI32lSkwfEd3ZLCF8KS1iubDZXyGEu6GPBjO9GazxVMbs0NQN@lists.linux.dev
X-Gm-Message-State: AB4q+uFFdW1JRIsNDNVus6+6ljmyIozjXUhbGhFikpvWszypNox6M17c
	22vw6Q7GrEM0NFQTQWNs6sDnBProF5M41hCl/syHu7O2afqjWO7zwkP0YQ6HuMzG2cPPbfbfBIW
	HxKmWZUnSLvf2yloMMb8j23VJbWIHs+cSnGwwMBU=
X-Gm-Gg: AZFdTZfCPuRifATYw7zFknpUxek/XGaaHdMuFBduWrEQpj7i+y0uoDWYI3HSJxpv8c6
	qIYtzncP5v0WtETUzNn6txUy2b1pTaJtEnFWHPm7vbhLwt5mi3DSNLRkSULM9VpBbqMVbFfUcu9
	ahUyKTsXJIrrbZRZws2uO0d13tlr38ysyxNOhA4WY1LDXlyZmPEZIivraI5G2bQPoS3g88B4Am/
	iCYIIThWtm0fxT1TePnzTmpPTRLTIRPazSkKoLf9iwrIbZJEt5xMekkrt7mS2YWmzTC2o6FMnqK
	MPoqxd5J0fSU5FF6LtwXjkQ20EUr67r3b5mHEALO1q5XYsV47qdVPRNpfU6azS0mOta0sM2FU7x
	3QeTuWoQVSvkwPdepJAoKKShLzkQ71m2MbX5pyxx4IFNkZquarRZM4zmJ9MKFpN8TrgsI9RToBo
	tGaYtEC2gMDl8u+O3E2TNDY1s15/M5U5OxPewAlASJ293hliKmIVRmB71FuiJAmSy8uMV+kSBfA
	pb66ZOYDn5Dd5g6OTyzjFHLgM6k0VDmmt0FlLSzTrjPkZiehFji/5XWMyvM386BEwtn4GAI0lpA
	L2PrN7aw
X-Received: by 2002:a05:690e:b8a:b0:67b:ffed:e1c9 with SMTP id
 956f58d0204a3-6820eb22068mr7879893d50.37.1798570004981; Tue, 29 Dec 2026
 10:46:44 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261229163630.17610-1-teganjain527@gmail.com>
In-Reply-To: <20261229163630.17610-1-teganjain527@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 29 Dec 2026 20:46:08 +0200
X-Gm-Features: Aa3M54ppCfqTTo6cT2spNL0HPjGBK6mwBZSSiLOMx5QfX5YQgPaF4TTs3HujIks
Message-ID: <CAHp75VfXFAwvYTbSrZdPUb9HDH4soXyahcB7MNeCEv7ekmm2CA@mail.gmail.com>
Subject: Re: [PATCH v2] staging: fbtft: fb_ra8875: fix newlines in dev_err() messages
To: Tegan Jain <teganjain527@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, 
	dri-devel@lists.freedesktop.org, linux-staging@lists.linux.dev, 
	linux-fbdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 6:37=E2=80=AFPM Tegan Jain <teganjain527@gmail.com>=
 wrote:
>
> Fix two missing backslashes and one missing newline in dev_err() messages=
.
> Reduce an extra exclamation point in one of the messages.

Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko

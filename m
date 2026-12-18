Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797629418;
	b=AE1lFiF2v7k2aIQITNOwCA0pXkAtSfs0yyogcq5Dg7my+MX5Ek1/9rMZHtS48P+91joq
	 nZUaZIjkVkK9ev144TEctcDcbkK4QzdQQZnys3jV2sjEKuXax/4VhbkuoY07wdkjgsZLB
	 vn5wbH1+1MatVdfjhFfw95PMd2jEgUreFcRpfEpjrGLGCnbhxSyIlEv8qhzD66NxIBam1
	 WfJpO8Q2S82Z3DMmrBYrIxF5qwSoSK1wsymGO4jyS94EchBhh+AP3FcZ8cx3QyR8r8rH0
	 Cwq8WNg3E3rrSDMahw+Zu/HMRcBNDRa7twVgPMiSpeOu/ed3I4wGsxcASaKc7AFCtqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uGBLXLUGXa62svarPIHCQdp3C595d1OKN7RsoFaALGQ=;
	b=4CjE3GWbizwLmkCTSUmIXDqoMUfuWahLDeeiTJgYmfDNQQmautm9nlRIFWHhp1P0HviE
	 Wc4xUspPrdApxr1AzOE0IXwKxCxQpQu8PnssNQ5T2RoeDK6YdVOJ4M+VCZKIyRRHuuHq1
	 e82bjRYDUMkDZU5afp4/V13URxdtOWFcL12ftrJ+mg/KspSzoOClOFdfKCPUI/mTF0t18
	 +Iaklt85QHenp22cWTNduEqqetsERiDxpirkhukBSU2zwKflhz4A2c+cdQypuG8mMQQwv
	 YebeUCqfEWUWNh1nxzbbdCCk66lS8m4Shpdw8TV2v2vnE2BlYDjYpn3ryPYhGN1ZhHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqavIUMU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BD6606A339
	for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 21:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BD6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqavIUMU
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680b4095ddaso2509351d50.0
        for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 13:30:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797629418; cv=none;
        d=google.com; s=arc-20260327;
        b=cbzAxBba0HuQjk+fVJIf4LMgMcC037Totmdc0LlBGp4aX1bzByu4yedWAyUApcMmHl
         cQ1lA23X95qKtz3DfBpeTk171dM5CcrqhXo116WQKe6CZiPuMf/YqkmGIWc4sPIkYz6Q
         n2pKTgrfkkMP3VFAL8WARIHMK7KG/9yDuj47Q5H5RuSiXSfguVP67gtW0EEe//5tPHqx
         +dZu9GCjrr+6ca0afR1bgwowMqt8wyyErPNjLfB7ThZwXnaNnyO7yxiEcEL66nKIEthL
         RymVweDkL4PBTa+fXsWtYdpZiNFnSh1wjuNONTMxTdDMv/tlWtqNFyyTF3bTdIzNwuCe
         /ofg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uGBLXLUGXa62svarPIHCQdp3C595d1OKN7RsoFaALGQ=;
        fh=VNWTFWY2baWAObXpUVJHPAt8FvHwU7mb+UyRqdM3xDk=;
        b=Mk97kqcT4qTMHI9M0zXADLaTDNEdJedK6F8eFcltwrffPz1OWIZSJeiBu6mgPSyiUt
         Z4LQNM+4LBzJ5kYsVPR9bE/Sjgi59xUB0tGVfW4uhQig2jzhqKK+yLTXYvAg/0X6ge6t
         0nSGpbJ+942Uzmqf4fjJuWDWPNb7LDyIRGoC/HCaop9ijRkh6McX5+ScTwE0/VSOqwF5
         eJu2PRMIllYg1SzcRtLhDmV79nyK18KmNWd1IwNjQvKnJbXnzHJIZ3qTPPlRkn8RSJyb
         YMdYsZGDSDGMJj7pq6XMe1xR90U8ui8z3S5XktXd0gfEmri3R8TPFojnif0NqrVHhipd
         aGMw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797629418; x=1798234218; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uGBLXLUGXa62svarPIHCQdp3C595d1OKN7RsoFaALGQ=;
        b=QqavIUMUWVKfH82Fy3JB//92BxLZ4kcJyQwFqXHVTF8JOzsuDdN0A1LvTjouFnxp2o
         ua0kjBhR5Ae3wDX70/wRb3CLlXlBnAhAGxxaJksC29SdXXcT/kt4jX+wRtuiHQDqDn9U
         sDzXmt6ABsiolhkzMo4HDUvKjds4R/G43sQVHxQqAIJJn8iidnscmv6ufLm8bcI/vlAT
         tNAT/6RrtesrYtFh+n0raGJjbkkljNmXW0EOLhrVv2yoa6addiJ1kALYBuCklvulCutX
         v+XyLuZ+vOR1nQ/8KK9cwto2qPjJofTfyUtxnQcsd4dAMjQhwAnmpk2sCBQc7UT0BED2
         y1HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629418; x=1798234218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGBLXLUGXa62svarPIHCQdp3C595d1OKN7RsoFaALGQ=;
        b=F/iJ7FN6vhCnYr0HhG/kmWNzW6XNK8RFxFbZqoiTUl0mbggRNiWAuh9MfqsgNlRvjl
         jA8BZYtKO7q0VgW34l1yjFVeQPyt8bnj2PLxPhLJuL2mjR29vAddGlftrCaIqxvrnXpL
         ghBh8oKnAgNvpSF98v82jrEQ4XfQelvQ1alzuDbjmnMj2Y5Yo73aQRdDL3eK1IugGjIb
         R4Dk04n9PI5mlizTHgi65l7Rx5gVzQ5nv8Krim0I6FSazmttLYUZ3Nx4ygXdMcxZVdfO
         keOmuNXJvPI59fZ7PAEQU8sW4mimeTK/279kjiHytURfT9qoWz40qghl+gPsV1hD7G/m
         RaoA==
X-Forwarded-Encrypted: i=1; AL+hErEwPzp4j9/8NSMm/PfrxOqO+ha8kHohoHiHq3jrx5GELkadBcxp4+Qt08jbjJOanWsrjf8+BDMu+SsJdDuL@lists.linux.dev
X-Gm-Message-State: AB4q+uF8oBz637WwcW8i4fiUcKZ1ll6NIjmAv1YzFDa0unsOKwcYpCcf
	bKzcamA6NQaQLBHbVpf8OBo6y/xp4e8lPUPIn0vRialRj3McNXM3aAkXDh3ejUUtw3jN0n4Rqug
	cVxlWDrghibJ9ecqd5D1s7UjIFjldo/w=
X-Gm-Gg: AZFdTZdOuP6qOlTL+xx5BxmMjn66xKn8TNoxSJdSlAAnEyY1r72tTGPkx9XRuj7Y7G1
	Zz59zAMU2j0dPPv1XTD8YP7wOBwaQT5geoI4RpobjXriuaobOi/Q/3GsOigHpyVdLB7Ovmp1Cm4
	95D0zLyZJRnEkainNo4M/9g+yukM5UVrRRv61mbmVCFvfbXO4F0CXThH/6TtiK2nU9Vyh2L+alP
	8NU0JvcLcEFyjgoxS605gwAyZzvvUv7jAnlpHfKDs+Bbx2XgyMf9sO6Px2SxFuKohcI1sJollfj
	WmKrpm3xTaUIptT7pGc4kNkzntVH+EmlZYNj7e0RjiQO3+q3qFjKknYOb5WvggvWx54JUpGRMl9
	omxL4MC4aud88cBLFYFlwEcgWzZJ/rQLEpnBMe9jdMHdBPt3ChwO/+a9lIV5Mbq7CsWmu1muppK
	GVJKHche6A6quiK4zbWbRUiRuFkZ/BoLUT7VrjboLEAq3pAsy89VRUnsZXwlXLzGVLlI0h3RICZ
	VTw1VVk4F5YryllU2Q+Njvz26NP3rx0FmaUt36+jOcV3CGTVErfW/M5AlJ9OFDUHZOjTq5bkQzW
	NNgL3pQ=
X-Received: by 2002:a05:690e:118b:b0:67c:3484:f8e6 with SMTP id
 956f58d0204a3-680bd5c153bmr2887986d50.38.1797629417532; Fri, 18 Dec 2026
 13:30:17 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218164814.3544462-1-sashal@kernel.org>
In-Reply-To: <20261218164814.3544462-1-sashal@kernel.org>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 18 Dec 2026 23:29:41 +0200
X-Gm-Features: Aa3M54q_e7Hp08Em_XySQi_p3oEiVvbDrgFe5l2QcDqDxWWKYeaBUpYvNxNLUvg
Message-ID: <CAHp75VcNykwi4vycfyuX=kg5tBbuUB7C3gXXZ=_AqMtfYsByEg@mail.gmail.com>
Subject: Re: [PATCH] media: atomisp: Fix deadlock in mmu_map() error paths
To: Sasha Levin <sashal@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:48=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> mmu_map() holds pt_mutex while mmu_l1_map() and mmu_l2_map() fill in
> the page tables. Their error paths call free_mmu_map(), which calls
> mmu_unmap(), and mmu_unmap() takes pt_mutex again. So when
> alloc_page_table() fails for a new L2 table, the task blocks on its own
> mutex and lockdep reports recursive locking.
>
> Make free_mmu_map() call mmu_l1_unmap() directly, since pt_mutex is
> already held. As that rollback now runs, make it undo only what was
> mapped: return early on an empty range, which mmu_l1_unmap() would still
> act on, and have mmu_l1_map() unmap only up to the start of the failed
> L2 range, as mmu_l2_map() already undid its own part.

Thank you for the fix!
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko

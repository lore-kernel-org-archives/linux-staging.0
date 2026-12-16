Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433089;
	b=nMAGh3l4le5/vjTHioX7q8geAqK+2kKrgrTKWYQ6tdVqKC5Thg8eb/+P/exvZZcpATML
	 5iS8A68ACSHGuCzfUzmvGYa77SNhKOjzHL7B/0e2KA/W8RpB0H6Fe0P/jOt6/FQFPFHtY
	 nq1rCN3SEeHmLM1WPXYsjvBwyzmSujtLJ+gzkQWIdI52rm7FWM9DHSTIf3tZ2KRdXxBUo
	 35pMtbHOEIlI4LC0G9Ia4Q1hq6gGRzVTkEwlIkSLHSqWBMCfLNiMMx07tZpB7vSrSVk9S
	 3aNspYLxkzuPTdfcK1tGY6dzcRut9fHsK+gmVhCFixEUKvFt0LSJOZP20Zli2zoreYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433089;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kk9BeNlxCyezs00AGl2GxTeLJN1EMarsKWJaxYTCJGc=;
	b=wGKM9yKAM6/ixqfPunhdlyT6xtOp6Gyj8BwzLDw65sHmk7KWb+tmRV+SP9lZS3mmskin
	 heAF5gWtEZy5PiyFw+w56GphEvydQ6DBaAF8leo3kFE+8uLCemXJKQmAQhJnVs0PpCxKq
	 8uvh95xcelu1ykrqnjHQ6JfolTZnLegavDaEFXhGxa+Vd21iQWDro03yCVfbhkI9HOEiK
	 EF3f9ulvZO2Bu+mR9+2DG3vcTFgTdnYiVtdm3dPfpLVdII9xUrb9ZeMg8rN5cY7eqOYWo
	 P3+5SlzPw1jgO+ORV88ukIAnSGq5+s1bop93sLY48xvH9vQGCv6Q+jidKMVD3DMXvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=ZJ2EJqdA;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85691606A320;
	Wed, 16 Dec 2026 14:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85691606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=ZJ2EJqdA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797433086; x=1797692286;
	bh=kk9BeNlxCyezs00AGl2GxTeLJN1EMarsKWJaxYTCJGc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZJ2EJqdAYvaEjV1Jk4mmpH7JnzYqbKklOesnXqJGvPfoGKZvWrnG4Yg6weHz91Mnm
	 T/1sDFGaXTaDFYLtiqUE0ffq1gcjqu2cnkVgCIhu9pVhCxqlF5IIqdok2DABV47WQi
	 JvQRnVhK5NNRNcDC9YplUwW0yqKetwL7lQbkzO/e8lu/xakMjejhZeS3ybhnPiOGQl
	 NQYpN3ywFrkWc+w+pE/90/b7/0v127wUDcKvdb014Ts/yOgLR8cD3PDd3tTcKeJ91p
	 LRRffhr1gFuDEFlUjhoTZ5kDBbidZc66ORe0GO2lSJ4zh6Gxva0nXgKnb52oCf8ixp
	 O9OSKiklEAdqQ==
Date: Wed, 16 Dec 2026 14:58:02 +0000
To: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, andy@kernel.org, hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com, gregkh@linuxfoundation.org
From: Feng Ning <feng@innora.ai>
Cc: ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v4 0/3] staging: media: atomisp: use kvmalloc_objs() and drop redundant OOM messages
Message-ID: <hJsjct8uKjt_k5D8QCtv-ehNFlwZBuNa6jN2XRATHaddC-8jg0knSrcF834j0vhtOAmqOhYkEADxbl8knwuk_I1bZOUcc3nR-oTLIr5L388=@innora.ai>
In-Reply-To: <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
References: <20260714225235.47134-1-rodrigo.gobbi.7@gmail.com> <a848c700-f1b4-4975-8c80-27b8c81160ec@gmail.com> <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai> <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: f5725888f7fc5d01c45469735f110651fd57e043
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 12/7/26 20:48, Rodrigo Gobbi wrote:
> Please go ahead with the rebase onto the current media tree and the
> v5, if one is needed. I'm fine with you taking the series from here,
> as I'm short on time at the moment.

Thanks, Rodrigo. I'll take it from here. I'll check the series against
the current media tree and either resend it or send a v5 if it needs a
rebase, keeping the existing authorship and tags.

Best regards,
Feng Ning


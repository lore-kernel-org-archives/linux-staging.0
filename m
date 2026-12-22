Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947826;
	b=nxNtwrd7p7l45vTOg1ntsidx5ir5KAD+UCgfpKzNaOVvHyCM0Hs3tptwzL8t474xIrK2
	 1KRdb+s52zOL7TyQyj+IGGmiDLqoKIm7XvHRMXmgHCZ+kT9iIZ/c5FnXV++PTY8F3g3tk
	 4+OBQ4JM1JLGMwKoUcDa5BQXGRaQ+inhv7W4ViipEIRwP3m3WFa+uQXcVVq1tsbwPkJ4Q
	 a6XllQ62M/6kPqt762CPj7yVn9r3b7QV7OgqeM5Gna1MpdAL5rlMLQLNiYdPaVB29Bra+
	 gBR0v227b+FTtE765ConUbfscvfo8i4GGDm+U0T1ZY3N24AlTCGRWyigm8ynIJPPWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
	b=YCQnyZhakAHAuf6aY/CJO3ZEroFEy2ouPyjS1jYT5rYAri+pTv7MeiG/pNPFRIQuVJfq
	 PxDZw2nckWVfEbtjOAsNnh3Zu/jiVYbHzBaajVB9PPN3gQu4eIUM3iP7abFJUEvYrX5Q6
	 3bsRjYfkuccZLCqBB0UwblkiNPc5qe7bwuetfVa+w8kWv3+eZf/lUdS7dLoMsbG3kxTKp
	 pXvM33KEWCiEhQeRSrnryPeoW9hQmZzBqQ3RvLMSgUXGHFgbo3bNiEquq9/dUQmrKswvU
	 w2ylNiWY7Q6i53o+kefVnQ5Clrnau1gF/gN00W5ZV5n5RzGKlhKi70o6XN/Iz1I8nMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7XhWNll;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0AF606A31A
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 13:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7XhWNll
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso484579f8f.0
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 05:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947825; x=1798552625; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
        b=U7XhWNllTb7jWOBNPXep/cJp/XY9/MfE431IICeZIWRYPAwU1ieoAEOFzG/Xf3JFX6
         7he3u49NePr6QMpMxXHirxauDurh2Uv5i4GYFxMyCL/k/urngQNENWzfutGAdiQxj9LX
         xe5ZdNjHd6qUKlvzMQV0sPPOIAfbiV7O52uN5DmYrPN8jLla+NTx13kR44TxPbsLuX91
         Z0sDwFRrwichl7OU8enHMiDS+tl5mwEdmyIuIQUzQJ4rpd54z2sw1e2n4O/1Tk8rIQHW
         IcEruvhsLLWwfctOjA09kBe2Vyc1aPyIqihoXJlVUFuVZWmSC5wqIRwREI95bBpZApL6
         gwNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947825; x=1798552625;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
        b=rbCDSC6Eq1GXKre1TB8awplU7ohkBmE1Zimsuq5PXWTV2FcpTEpftBvpKaZ9cFUUEc
         qonAVnsekFiQHkA7FbNyy4Mz0hZtkpd1f3gSE2c2GhPZO15W//hMfPQzQn82DZ8NiRaD
         XLOqZ5I6+ZlLnNEt4m6y4kQnYpVLj78vlRGA7kmGFsyxvUrWiJigfnjrcRZC/eZs+K96
         U7ujlW2Ru3T6aN0JZJytZsFbI8eNlPgfbYYm4GS7SlM+6ArkaMHgYU7m924BKCkkN024
         hHb47a33MeW7OH1Pzsk6YmEBM1jVSUsA6yE4S/Chz4r0RUDl8HvjNvTytpAcItUrYrId
         JeYg==
X-Forwarded-Encrypted: i=1; AL+hErGjppjeWrbso5UHslVNm1hdSBGeU4mO0fO5ZRmcRLSZGK0yYyiwWpcTiXQoCYkZKgA0ywP9Fc6s84MvZlFn@lists.linux.dev
X-Gm-Message-State: AB4q+uHzjBfHuaOFTkYLbq0sRTbpNzgFIjlIRfJLyJ32jsSQSYrJF0Hq
	Yq/fTsdXClGHBCHitAgXFLYjqUmxP9cOKWoaII6Co805JqPlKmxeLUJw
X-Gm-Gg: AZFdTZdLFlaEJmEGO/KLlsw9S5j7oRQLr/qBU2d8SHaVM8+cl9rOTdvrwV15Ebx4JuN
	bVVqvFcSYBTNCjet/0N+RKg9SdKq71rb8bG4F25gILrJGCKm79MrSQq1ieWbri5e1gZaWVRE4mc
	oHraVVwQtibMO9Wo+JM/NrhJZ/J4mgCCAF3/5Qx/33Nu/JhJ9bHoQ95GSySxUY55TWCbR4WtFYh
	3nJthThuBVD+Xx5RPcaXIjXUgVeW3sY1BECU3awKdyWNYOJ1J5BbBDFhZ2FeK39rLGe8i1MdDEI
	2oWbTQOPTZ7q0tAp1fZXMKElM8Va9IUjjYDorTF2fHCutSSuPHrD3xkhAfq0uT5KetaNLtpNtbI
	CXgHACSDiPVkxuLne+5n6OCAJmjHMAZgCXlC84VU8J3kpIecahvFPqIWW8swYkH64cVQeerr/tJ
	/61xu/HoZcZQpAVQ4n+V7so6a3zfIPfWHMVIvFLdI+8geEaODcgshv+jlwced7jjhDP5STyRer5
	jxaQrsVtJN0l9uFAQqSPvj9YdVdaZNQNSgwVc0WtbRaTJdfC2XsTjj77vOD8tVun8OpUGDVe4To
	aSC86rQH/AVhS+L3RFPRSsI/IY115NRd4p+lcbHatWflHim3D2Q9qpHs8B+Gjkny50kDyNNhxcp
	QqnlT+X4NQPNcpoqsZvjMQ+3Xz0cl1/K4RZTQlQzBAkiqmviGd1+uU//e1b/Z3DfhxzQbiC2uxu
	hL9h0PiSrobweh5OR1kzc7Dt/ztw3DOaxljg==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr3614933f8f.4.1797947824819;
        Tue, 22 Dec 2026 05:57:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm3112547f8f.55.2026.12.22.05.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:57:04 -0800 (PST)
Date: Tue, 22 Dec 2026 16:57:00 +0300
From: Dan Carpenter <error27@gmail.com>
To: Paul Kocialkowski <paulk@sys-base.io>
Cc: Lorenz Barta <lorenz.b.barta@gmail.com>, gregkh@linuxfoundation.org,
	jernej.skrabec@gmail.com, linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev, mchehab@kernel.org, mripard@kernel.org,
	samuel@sholland.org, wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayqBrJuBQRDeLm5u@stanley.mountain>
References: <ayp0xSla3hptcnmS@stanley.mountain>
 <20261222132249.54344-1-lorenz.b.barta@gmail.com>
 <ayp7tLLkgjOO_1Ai@collins>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayp7tLLkgjOO_1Ai@collins>

On Tue, Dec 22, 2026 at 02:31:32PM +0100, Paul Kocialkowski wrote:
> Hi,
> 
> Le Tue 22 Dec 26, 14:22, Lorenz Barta a écrit :
> > On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> > > On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > > > Align multi-line function call arguments with the opening parenthesis in
> > > > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > > > exceed 100 columns due to long V4L2 control macro names.
> > >
> > > So, you're just exchanging one checkpatch warning for another...  The
> > > original was better.
> > 
> > Hi Dan,
> > 
> > Thanks for the review and the explanation. That makes sense — I will
> > drop this patch and avoid trading checkpatch warnings in the future.
> 
> Yes honestly this was done on purpose. The single-tab align is a lot
> more readable than parenthesis align.
> 

Of course kernel policy is aligned, but when you can't do that like
here, then I prefer two tabs.  That way it's aligned by itself instead
of with the surrounding code.  (But obviously I'm not going to get too
terribly bothered about it either way.  Just saying it because you
brought it up).

regards,
dan carpenter

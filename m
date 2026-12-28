Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473261;
	b=xJrvTnqwwFfxd0fzcSwYFAjMp4LRrRuFmH5L5TRWkuu8P4Q7l2VF7sUw01T7sa4EE5Pp
	 G2ljZXzUxiiDuMzQEsXX9q8gwUJEnco1LK0EB+OyoDRjZb2OkCy/RUl6B/rdQcewF0smR
	 3+okFCUVi73U35tpwhvI9myOu/KHFXi8DgQY9YnSkBxS4MO+w0Cu27u0iwEWQ9Agb4rMD
	 ZKfNh9w39epimKbXCxwRgExrYXGpLDMoIKE4WeIn6c/unGdTFw4XQlEfnDYHJbZXLMuDi
	 mEFO2bIGoBS8AMCm1o22b60xOR0iStC3iS7xrx4E24s/au9r1JjB4sojEXA3he6EPuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OQ6kTIxpzuNOlbQlgjN7YXsUbtOVeE08GaXWGxz01+k=;
	b=JJ26C36nDj9Tw91qn+yUNhv5jCqaxJ5QzyVh9qnytsKxWJzSDxhlos72NmHMKKKwiMcT
	 VuWNl8zD53Z8a8QnqI49SAcc/4nLbPnl92Jlr+ptd+vCi6Rf/CRsTH1KYPFJ9iB7tjqXd
	 WgSCaMcJTMD2Wx7tN/aDX+/H2cW6lloA/mChRw8vtEeOm69gJvy7BqyETjdx+U8I3+osC
	 Hd6hQB8pR1jVN0qn+yetMfG3fXEx3rNoUHjkGfDgX/RAWPQee+XU8lSItBwO2PRZdWLSY
	 L9RhkXx4uybHaqrIjg76m9ls11Yh2lcHXK6dnKMAKvpm0viX/pICZ2YZSxk/DA0wXCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDn1DA09;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3DE606A682
	for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 15:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3DE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDn1DA09
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f738ca2b60so28257695ad.2
        for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 07:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473261; x=1799078061; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OQ6kTIxpzuNOlbQlgjN7YXsUbtOVeE08GaXWGxz01+k=;
        b=CDn1DA09aEnkDcornwyatOLjwjSkUG8ikergAbc9XDRHT1vAgNH3RpD4zE266n95JX
         pb3ffgnsMifefbd12/9hQTRQ14IHqKU6Y24irm8C81Tl7W6C9KSmx7QnsCagiQrkWRUd
         HRW4wwxCl4W8MQjJXm06G6JSbfGLuTvx8V5eXffxDn6jvJCt3lD5IAcKwTGmSZ+7JnQR
         nfgUekDK2poYOR/mVSf71r/4z/q4WhTd7AYqIInUPu00s1wNZlq0jl8fn380+rJcxLDC
         RCyRw71L9L9weYA1D63T0QuEfNoBe6w4MRYtTU3u23d1D542ydR9oi/vo6tqGSJPcpwy
         Y/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473261; x=1799078061;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQ6kTIxpzuNOlbQlgjN7YXsUbtOVeE08GaXWGxz01+k=;
        b=w7XslpMq1XLuBTisWIWuqmyDc4LIw2nOPGjVUZfzYXrwEWSCEb8qcTe+rJ+gvFFqn/
         kDVVQyaXGQFqHTH/lP7JWccS/EtbGiYg8VdCYF1/lHxgBmqKozxJfD13z0kvzGvsMB6P
         /JeB6n39FpoPayZ4viyMrBwxuGusYFvsmRoVkRiWTgrBKLDXYaaXAZjmqnF7gKe41A4I
         ndgf+WwEsNWDagU2BoaDFR4UrfscDCBfqkDOroyUJnrh1R6yYiyIwZuiamgGtk3BxPrI
         htKJNAONd4O66XDgMmmPhPXrZwxb46Y+3p+3Iw07jHPUh+SOswbq72jNu6QsYdJbLq70
         gq9Q==
X-Forwarded-Encrypted: i=1; AL+hErG7j20ErtLFYF9I49YliTnN1DX0hwYLEz5yAGRNiT7It/UTsqRg4VcGo0XU7FMrZEfVuIhjxp0Q7lHKlYLh@lists.linux.dev
X-Gm-Message-State: AB4q+uHdtPC3QV8IqNiqIzNLlFikydCKzZ8st1vPTMmq030XEzq24zGN
	2TRqu6a93q1AWkp/eoh8T8cUkLMEvJAZzNxSKFqmTcH5t46X63djaYmC
X-Gm-Gg: AZFdTZcAetPkRBmFLfFZDRoV7SDFRtzyBSYYqoXel/Vqt7UmwAW15phPZ4kX95WSys/
	DOYpQFFudFdElETP9akiij7LYp2mKBZ+ett2DSH1WQQzhws9PylylQfxPqK1DXZqWgScefDCB1G
	3AMUDmrtBqPCU59wRUoDHu4RR/clV/XspewnalHyhkvBKLC8JfVnAy6qcDBBDw2KB/yTNs18hNM
	uH1UsEXXbCmkit+ggtILQu2HSaiWgOMp6+JoNRp6dv2xj2+rDZOrMX9uDa90nbkKqeYORCpNFk8
	DEXA9yuwSHYWxzjdCvZyD4ztmYocsCOsx0+R4vtAN4gV56UR2xQbQ9eBn508n/PxVEE1FaCWl1x
	6CLW2yqb1ctCvjI7E/9GWOfIasZ9ZU+vJz9Vu61hmhKgVMKRLvG4Luf9GfRL5qQAUeV8pVx5YE1
	ctD8lYwPchDye1xxcAkmfIwLI9K/2JcBVlEizvPaBS+xWuDYyIm50ebjYoCPxsWTfHZSr1P4wYW
	9G3jEATSNgpOn24NnyDD1ZLzmPXtdeXp+pxqpDCUzuPyYsbyJCu5MHEpPZoDR86ygA3hIw2UIZg
	uOWRUyWAZKq7mMdyW/humdl6JvrGQoJTpg4a9OcBE601eA+p/tnd5ntms29jyydndV4T99C0+x5
	sDCnty9n2oFWdL2yXyQ0mZedioNeZ/gf0bMUzOOwCFWF7RxOcvJmFxT1cYZkcSxZeIx2ihw/ovw
	==
X-Received: by 2002:a17:903:2c7:b0:2f7:2041:54aa with SMTP id d9443c01a7336-2f772394c06mr157680245ad.26.1798473260492;
        Mon, 28 Dec 2026 07:54:20 -0800 (PST)
Received: from prim-reaper ([2401:4900:5f75:c22a:2caf:4661:aa2:ff2e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm162411625ad.57.2026.12.28.07.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:54:20 -0800 (PST)
Date: Mon, 28 Dec 2026 21:24:10 +0530
From: Tegan Jain <teganjain527@gmail.com>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, 
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: fb_ra8875: fix newlines in dev_err()
 messages
Message-ID: <azKFeYb9sT76o_a_@prim-reaper>
References: <20261223195533.698589-1-teganjain527@gmail.com>
 <CAHp75VdhUMBy-KNPToDjfEOv3Q1HxRh1TQH=kNryOYiqRisjLg@mail.gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHp75VdhUMBy-KNPToDjfEOv3Q1HxRh1TQH=kNryOYiqRisjLg@mail.gmail.com>

On Mon, Dec 28, 2026 at 11:03:43AM +0200, Andy Shevchenko wrote:
> > Fix two missing backslashes and one missing newline in dev_err() messages
> 
> Missing period at the end.

I'll keep that in mind in the future, thanks!

> > -               dev_err(par->info->device, "display size is not supported!!");
> > +               dev_err(par->info->device, "display size is not supported!!\n");
> 
> While at it, you may drop at least one exclamation mark.

Noted, going to drop one exclamation mark. I'll have patch v2 ready in
24 hours, thank you!

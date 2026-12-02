Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238255;
	b=IgtLaG+659FRrHOBClvH0G6bAiVQnc6cnbUbvLDGwdgI7XbKTVa6K/Yk+FPP7eISwNlK
	 BCHJb9KjwhATHqkeXfIOs2wR1qC4Nk/D46oduvdrYDHkOKxNBI6aLytSSIGPpQLkcuwhK
	 ngmT68Cg6wNSG98Edmq94tepsbv+mTdO7zBYufp1KL6+9I70cfqK6MzLU9XSNRd96acuB
	 sYcanQo8g0pSzlKKr/kUEM6p8R2C1i7RjBPbfLWMQ1y6esdK2KhS56lTd9C+KcNTR9qSI
	 CS4xcx6izTujSIs0xENIIEJtT77nxOuSB/rqbhptO9fCh/HAdb5HrLpFdl/MYTQRwug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ApdPhCCVkulUoJu8fpwXdpnlMkfPEzOhOtGvpA81v3A=;
	b=szN+29pbPIxr7owdiJZriVapFBVnNXjgeBn/z5DPribiE1y5J4exZRw8lfIEWUTSbKNs
	 qSCt9VfSbAlUKIN5xQFU9s+vjFJpkFN3A3zlFQZa/fvLuEHO0ah6IqPlIsXZMYFJXAsa6
	 rUh239WxGH7JUi2+ERNTMDrKHxxg3yKF1DyPptzvq2oxiC7JHXRzYfck/owgdyG/Nq9aM
	 kHia3U6FIJUCMMkabxOE/Pv/W2Z7Q7iL53SWZgRRfsbPquNW9oGsmUzK6dku+53bh7ibB
	 9sfVHF/iMIQI5/y/rN4zdfcwcCr1iRCI6aUxiUyj20oNwOKXJRvWNDzYfBn4GpMidHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HU0K03bM;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6F8606A32C
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 19:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA6F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HU0K03bM
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so108117195e9.3
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 11:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238253; x=1796843053; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ApdPhCCVkulUoJu8fpwXdpnlMkfPEzOhOtGvpA81v3A=;
        b=HU0K03bMkT3fZnUrC8fU7LqIC9GXtTC6jFKwSsMTsqGqppoDy7NHcRTFw7steXg4AK
         keTzt4clswYe3vCaYS21hdTVnWsya4UzZwDiDDxsOc94EWZKeYahmjw6DY0K6es7Y9Q8
         F10i75018Lir8JGupK9sA3Ve1ZYpkB/ib5PYh7A6wl7eMdT5mo6HRM6dOsHwA0Zrkw8w
         P8vpmnjEVFPYuALR9e4niE6sCVpbrxc0FZ8Og1gkaqsAhDsWLH+kR5d7+KPc2yTFglsR
         zyyu2Z+UYetq/yDlwPwEt0ZOyh28OFZPVlhtr3hh03x/JKFnuUgEm0H2DyDfjwkcoB0/
         jDyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238253; x=1796843053;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ApdPhCCVkulUoJu8fpwXdpnlMkfPEzOhOtGvpA81v3A=;
        b=otls0vTQHWW61LXJmGYskufqNWiNr0kRE9rgn+FtcZhrVhvgrhbuTzDax9aJCnarGT
         VDMxKnBmg25SRsfgQ7uo189GTw5J068DqeoOKLRJGGnQ3AtQqSSiIbrs/Tb5sQjqVvSe
         NEwy2DVTgibspvUAYdoS7ke6sb3Hb1YsayL5IXSpYUg9/dDe1L17zC38ty1LDcIih8Qb
         csuPh3OAWpbmdXqKB8v3hF3LPG46h5HE9Paik22QEebI5i+wvYeiLtfqpTcCZJB71WDl
         uQpfbtY4TEc+HE5wAN6u1U6UXJoKgOwegNxLtHh1ShfoMsOc4CUMnQ/2BYOQcKEV32sE
         4ewA==
X-Forwarded-Encrypted: i=1; AL+hErE6mfL48LNSJAaIhJ2vM6375cM5km3Vc9PKuFgvc0sEF7VRJ6z++FtlirYBLokMoDAaSaGe7J2f/SEP2z3J@lists.linux.dev
X-Gm-Message-State: APuU4Z/sc6v9VZvFAlzmWEctHHlM0/CYr1mtrfi26lKlqehdDKVQ8goa
	Qoa/hRGnocHf2paJdNXldvcEyXy//ytuvDlQ7OWuVjgkLSWq0eNwNAZ+
X-Gm-Gg: AZFdTZem2pbJJ99ViFkMBaoBBQi9B21e9b+Bur2D6nBW7qLez7Hics3mOtGa5qlX0XP
	/fEX1SaGclKvOeQ9PdAIzA8EcyOCrP4kJnWIZ56dFPdNJZBLoq4nSZWvvUkx+jQrDw7yQ+x1Qkp
	VOsPbDOarS5ml14HC1OVRG99A+INhyusPA9G62qOK7c4CBwfBsGtUskNEfNMUxMNothDwUSiryu
	Uhn0VfxkXzRa1dOEDAAeImOLY6USuv5bJ4i0dn4YFK4WuwPeTVZidzwWkPE/IeUalnNYuAUQ//2
	BzqI9TmG8kbDGYJ+H0edf6bZPhG3J1dYte7KqT0TAtXXnXPrzbUQaH7GtoaRz1Tkwwlus63DcD8
	eNwQB8SNop+D44cPpBrPIHg9MYvuqZcMqXuetsZ/43wgjexGtFkf5DsZ2p2NplO7ZNtVM6Ra8Fe
	Xxw/ABZB2xTYKBOHquPxf0hTFmiv2Xv7FLH3IU8sU5Ow0foFY4zIo2eSjmgREFEcJaDbFmq369+
	OQ/Dxp0lwmkZt+D27zeuZzy8/PPAvnfoUb8qfcUlHtjgNMwXC7deH59N9fBZ4zmvkVrVu5Tcx90
	sVjmfo686SZfr9vU2u/8RjCgMQeuBKqftlFlaEuXx2WLpA/Jtc6RL1Sm5Sv4rypJHYh0bKJcHgX
	52kVI2JspddKJLTyL9Q4/re3Cy4+zg1u1T8dSYxrUltqWWVDlVZNp420CSkfp6nKqjQ==
X-Received: by 2002:a05:600c:3b98:b0:4bb:7033:c92f with SMTP id 5b1f17b1804b1-4bb88826810mr818171875e9.11.1796238252562;
        Wed, 02 Dec 2026 11:04:12 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm641550325e9.3.2026.12.02.11.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:04:12 -0800 (PST)
Date: Wed, 2 Dec 2026 22:04:08 +0300
From: Dan Carpenter <error27@gmail.com>
To: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Cc: gregkh@linuxfoundation.org, vaibhav.sr@gmail.com,
	mgreer@animalcreek.com, johan@kernel.org, elder@kernel.org,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: greybus: audio: add missing newlines to
 sysfs_emit()
Message-ID: <axBrqKIPIisPtqZT@stanley.mountain>
References: <20261202190048.30966-1-andrii2014hatsuk@gmail.com>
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
In-Reply-To: <20261202190048.30966-1-andrii2014hatsuk@gmail.com>

On Wed, Dec 02, 2026 at 09:00:48PM +0200, Andrii Hatsuk wrote:
> Sysfs show callbacks should return values terminated with a newline.
> Add missing trailing newlines to sysfs_emit() formats in
> audio_manager_module.c, as reported by checkpatch.pl.
> 
> Signed-off-by: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
> ---

Nah, it's part of the UAPI now so it's too late.

regards,
dan carpenter


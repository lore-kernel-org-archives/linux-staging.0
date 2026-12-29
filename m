Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798542695;
	b=QC/VSoMK9gP1u5b0Kni5ZXFB/4JxC0sgT4GBYk5YptFdNOKeEa3F+X0zq1Wniw8qNr+l
	 RpxrQvbWQ8St3XRbmHFvk+gAGtW1pRtWFEkErBX9oLNzn2KvkXMDM0NFyCaBnYoJzPfLn
	 q7obbPD/xXxXEF+zGjxl/rYomgVyb1qDGXY2zl86sdndYKXa5YUv21ZQLVl4MoLITx0UA
	 Nmc6fH+h3767ymMBvSNYouvMtLRj6YpfuRvhOcyjIc8zVEe97uiuY9xsMo8KqA8lThRij
	 Q0eFb2QelWRbZYdekN9ZYvAm6It1kXuksHJnZn6k2LjBBfm0Y8y9hmZ4x+9cImLYwRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
	b=NbQyuUtr+jYzP233YlgwLuI8LoORdfQN+v2/A8KxsVohtvWLCKQ63XpOF8rd8ad8tKn5
	 eb4ZboQpaQ3YHY+Vwgmw76nOMO8hJraAPOIC1NJ1pWkb3C3cORR6BsQ03LebZJDr3BOLT
	 jbwHXbT7nQDUykG3FwvKITFPW9vJlkL3c0r4dDi0AxFcoB2mON86NjOdaMmNTOD/bbKaA
	 0jXt3ZH0QZ/G+IVSD4haDJYnKexC705wAtc7wAaaoeIfOE5La2pcWpr87ReeWzg8RjhdJ
	 bGcE70me91gOsjYg778MscYtzrhXMUsjzt2PkDUol5PnZX9ZNaijNSmaoJFqYnUtEyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uP+BjuCu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA5D606A330
	for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 11:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA5D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uP+BjuCu
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5c9d325d1so4160195e87.1
        for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 03:11:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798542693; cv=none;
        d=google.com; s=arc-20260327;
        b=OrZScoDgTQgSrHnxy5GZCmzGDHEmaegvMk0yVxWAvra28GYSaa2xERRVKEDgfGQAKl
         NxbK2uNBUIDMbw6ZIEB2XwOwDbd8vlM1pDElfW3og/kaY4w44i+kXeZpm1X6olLldEZX
         Epa8gOrNx573n2zH9JpSh8FYCcBDSUeRZUlqR7pkox1EdrgKZA/zh+gcKnY7sPy7qliF
         JsaMHMmm4p8YGzCqObs/3LG97YWaqvP7IpsBoGkS8PSc7tnLz2+ktDq/Yiy9g8/syEg8
         /6Uy3xERZaDIkTwn4NhIHD6EGyhgwB1R1RbInmjFaPk0Opds/HrjQYtHu6KWs7CShTH8
         aSmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
        fh=h7PwiUz6i8RyVCz17URc9pde4YR4w9BQmAu1by8czGk=;
        b=iYcSW4ollXJkwbT4nGfEGYr3FF+JVbOW5q3bP3uuA4u9gNMalvR5J90qYnkf1jjwxr
         e6C4HUWYB8eWLXU/lY0Zk2QQeHvzGBpujeXdkiF1om6oCHZ/E8y0FA7je4pLgeeUX1nn
         C4JEsLeqM63bcgubYbfUTEiuFwidti62H5/uEkSzrTPtPi6BnuBtmbtXddsO/H+71eH0
         B/TPZChWyPEQx/KXZKpP5IHaPj8i0fQqYK2Fxt1CX67DNVRLqSzB0d6Y+WQ5vn7H0+6F
         JxS+8dSEABex8/hdy7sawYn6e9IsEZhTK3UR3zmahzbDV+eb2n60cYcDlIPZrY23qkyZ
         J7pw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542693; x=1799147493; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
        b=uP+BjuCuga2vaPoHbhm6S9QsKldhtNL48KfWQnloQ6mwy9YD9eNxJSvL4bs9AeuxRg
         /zWXmRmEa9iOaC2imTRkqarNp+XCj9sWA1U9T2xROrhbG8rrDPqdRCnJ7jeMB3YGgEyZ
         AbwgDdr+XGpudxirD8M8OZeHXWDs4QIPcOg0V2CEVnqtdQLdYFFah/qe+cb7Hg8g5WUd
         qSMEnoxsy2byJUgBXUAh/1E3CeApTIqCjrEZnXMyMu+scVSKcbEXlEe45MdMpW9HdmmP
         QF9JQ8r4LFHnnImmbAbaQhkfJLaQvXkUnUim0jktbL8Y6ApEpiwzVNCs9B+a/gk8sMux
         qRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542693; x=1799147493;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
        b=h2agZxEm2rc8fjxNgBTogH7xhUoxCXXrdU3f6iz5J23k0/zTObL6Espee1SW60tp+A
         zovVOZDtUANuVLSe3S0WWizdXrW6DZdilK9uWFKGe2wTHgZSm3QSqS+JnD9/aXpJG7Pt
         JXL4PlCnBXtvVLpTkgkdqevKvJ4dPDxhQ0AJ/WF+6XIMB0OvOkj+a36tVH8CmrX/0HL8
         6xgnIfrnI1F1HCf9w7JL2cJol6xzhWvANzptk0m+d6qsnrPLmTnZhYdj8khuVBc1a2HH
         7xDNJ9d2G6oZpcS2Su+6dzkhXO2x1FY9w+egWONk14aIWN21Go0OOVJiRPwCa+1OJUuY
         2Xnw==
X-Forwarded-Encrypted: i=1; AL+hErGwt7k5gB34Y5D0H0Va69HYzpgmMSaXr0o6V3bXpgfvR/TcrtDd0F7EJzt+uGrYkFsXekylgFtet3abvndL@lists.linux.dev
X-Gm-Message-State: AB4q+uEgk1AACC31DQLC7cA/X07zctmKCGKtQtabjTEflrAeXUxkVehL
	ZgOyNO9wIBYA1yLvJKVsnouSWuQdW003QUJmipZQUmS9BxM9uMUMQ+618na4hi+IgpCO0tEB2H6
	jwhIKr8+gH1viJJpohiR7UJQO69oWh2lU5w==
X-Gm-Gg: AZFdTZc+OR+2XMiEFGsFiTjqH03ez2cbQ/ZAHIlsr1aG2zXnX3OTKwsb3CxrdBCopKr
	LzuwcLlhHsLcXrdywiAwXYKv8uRjSL0sFCdKcTIZVryVEncup7EsDUzjM2V+2zGk9zp16LC3+Ac
	6ZJ5R0kygoZ4MNw/AEdG86vDf6a18A2wJHAeDYWgZnwsaVniroFf/Yj8WT9fg0dMUHNrkh9GU0t
	5jzAJ9Hk/kEW4hUm0FAuu0zyJb6KEWKYo0qYFgzX3y0JIPU1HaW++tw4hbzRgHymhKiWQ2JVdDx
	rHCskh1fOwSAf9d7xaHEKi1dlCaNk7TwwggTYdV83WrFr/+ZRPrj5WHHZXTS3ZwTyD49MnEYQMo
	fMros1k9jtXg1XAKveY5Bsgeih4KV4H98pd5nmjZiAQMriMztAIzYXTtcovj8N9gN/BuuloqQuE
	dFJzQ2PNCSs7v5Tm0Fjw3eExoofG/m//QrwallWiYSuMVNuqRvvpG2jSi+8iGsOc9taWeNgh1O+
	nIYbxoOzcg5Bpw6FvROjrA=
X-Received: by 2002:a05:6512:2356:b0:5c5:c370:a456 with SMTP id
 2adb3069b0e04-5c5c370a4e8mr4367093e87.46.1798542692659; Tue, 29 Dec 2026
 03:11:32 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com> <2026122914-styling-yelp-798d@gregkh>
In-Reply-To: <2026122914-styling-yelp-798d@gregkh>
From: Yash Dodia <yashdodia.work@gmail.com>
Date: Tue, 29 Dec 2026 16:41:21 +0530
X-Gm-Features: Aa3M54oWM1vQaH_IaDkuXWGlf08P4C8MDY5Mv7RKLsOE225pljRPIJKw3AlotWA
Message-ID: <CAMB3tSn5J_7PAS+59S6aJiyb_Tt3FJ9ik4oNGFdTuAT6kGJxTg@mail.gmail.com>
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: Greg KH <gregkh@linuxfoundation.org>
Cc: andy@kernel.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy and Greg,

Thanks for review. I found this while reading the code, there was no
hardware failure. I rechecked the loop. The extra value is read into
val, but it is not used because the loop ends on index check. So this
change is not needed. Please drop the patch. Sorry for the noise.

Thanks,
Yash

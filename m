Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225314;
	b=P4jsLe5ZVseJ49Eph5KhvmdIzKTXmBJmr6EHxSjW1eyWRjRfiCFn1G3rJcZtkfL6Q1KX
	 0CxFGZmQnqJDF/B9X5V0dvHCD0eMwXXJeqELdPHJRcRxuguPlQyoTcXKOpLt3gUnVV8Et
	 dLxe7XHOdO9+JgWGmM5OZPcRnT1xLY0WJet8AJm9SdOjmglBsXOUBZEPg/QowwO4cUtpR
	 7KihN1P0kdiXWth4wFhrXlL2FXeivBiUt6hQzEAnz9+Wu/LCYU6RN9IwayUJiLbHPFB2r
	 hSOVLWfUxOLHDVxGL8g7bW6MCl/zCBAb3FMsw7fqLbcD91jPX5iYdmpJQNNH+REme0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=s5DLokuxr9ruNQnfDH6SPw9BRK484IltPjqThIN6r1o=;
	b=lNwlYGJmSl9jmVXXEJXBRSAI817JpVbc3ThKR2JokADawJ5Mc3hzry/qTtk+q0agWUxf
	 XwZeHzPwIxPCxzRwKzLXY1rlOfVtP9jf/wWzQcsH3/btv8ob9fUBrUGLtIlczjOTnMePp
	 BSJTQNGpvIMPsrTT7mzyWfKjXjJq5zJv3Qsjv+4WdvEcjZA4bc7AF5Nqr5N1MesnOrSnE
	 pUgrXiWU16/vCFEPaNtQGV0tHu4B/M0u+bEZzi827fq9+gzwm3+5ustAcDrIeWE5GHEUO
	 x6czLoI2PtD8b2QB1P/jqvVIP4D7pV7mFc7G7/l6VFb+4pfOJ/mAYoaXl3a3UsEeHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9BfKBXK;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8DA606A31A
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 15:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9BfKBXK
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb606491faso68102745e9.3
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 07:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225313; x=1796830113; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5DLokuxr9ruNQnfDH6SPw9BRK484IltPjqThIN6r1o=;
        b=L9BfKBXKBVnjbkdOfK0SA3On3HWMQN1ZX3KopxgU2uT9YEXHLcQZeFFvMkfJzgSdV7
         ecDxyDmt+KQh9sGjVUtztdyhm+7AQHNwIE0zve6nZlOc04FHVsHd4c200EDg3ocD27JH
         4B6x52Or00k3ymw71qaTqLiVI9xK/A3KRFvfFG7EW7BDSs/ZRAT3ihFb5Zj/F7Y7Wqw+
         WgPEZGDbkwCXjugxvTmluxgrpIv6yXpdlP+iQIAwG/u333PuP97jWgODc9cP5474Yy6U
         Hq+D6H9lVq42ERDpdhrsUGZe1/35AnaKNI6PT7qq0OUIQaqruoJAdC15tU8bRoipLqAw
         z9OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225313; x=1796830113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5DLokuxr9ruNQnfDH6SPw9BRK484IltPjqThIN6r1o=;
        b=uV3eNiyv0rI3Lw1oLEmW90waho7fNzckJ9tZhGT6qgJDY16Pxajdd4s67tkA5YDW9U
         qpv/Y6604yRej0aehnEXDqW7+xy4OFK+Nrf3BXHZzJOdaJ4eX4Zk5JA+SY71Qb2zSUkl
         71OnM0MncA/Ny/So5GLIVbz8HwwnKCw1rBRx+CtCWiv3r4Z6OtzGTfqxjqhpKJpmhFU2
         l2J9BwFiMYsfIzKG+u0abpzVIY7n8dyvaVmWcH2ydTNtEm4tFYNC7etDsQWFfIC195m5
         +e5VwoQkPPfOqHwsZ/gWuLkjAWZt/M5a6LXQpO+b8ju8QgR8H2cOMkFigYLC2cRaXfKz
         9TQg==
X-Forwarded-Encrypted: i=1; AL+hErHiZyxTlXsYAmylOiquXLJ947aLm19/DL2gdVBEjDg5FxorWFEUvBzBODw2TE7GPHtdhdTGUaoCx0CgiprQ@lists.linux.dev
X-Gm-Message-State: APuU4Z9GBmj1ZK7Nvl8R7/PH6WiqgmZWOUfvWFxhNeXrqaKlvgDDupJy
	yqbFPgsAhOuCL3mTiIINd9WzPWuU8YwBBCbSkZy6VDRgTObLY4qw2CK5
X-Gm-Gg: AZFdTZe/zWhhZ9xLqRN9m1urnY1wwoDRSF4jJP8DSop6w6gYlqArMxasdvlEQDw+9QE
	t//YYfWIBfJdP4uylBJ3CVHk2Qm9TcljGkzI9elsSm+UQq+JlSI5PNdywqC6rxtJZHeXlKrtwpw
	VBahgNp71lrkgSwHt5coYi33MSC1Zm//LQ/nyioVnBfs1RfpqtBYqpYmDxC1O13SbevpsX3oIvK
	7IfaxliPbVPYHZdzGJwYaHlA5sN6TpFnKiLvqhgficmPDYYYDoy5Id0GGW87VBG0iCFRg/2/Hi4
	52y/yMkEcIqNYx/bO2o4omhSUOgpfq9Ho5Uk2xn+orEXi1sbECi/UDOMDK7I52ldnilZP6c1kT7
	BRbHJ7xj0wnMFyNLcQSrCIHOD2flbcS99muwUT70GAcL+acXH3jG6x1xFh/bmrUSNB3+/eq8Q8V
	QIl/qP8Y3iPhg4Z0JRzGX/w6if3zNco9+ZADKLY5//IiVgP0V+KvBpUzdjRlHdgp7dFj4eqqBkf
	LefJt0kfyrR2MbcA6Y9O+r/TkmX/gHTqSHPLln4rh8mNGfhsWEIhRl1F7/A9B9vYHmUbhr9DYTZ
	1NYPQqvZLr0ppqJejum3OPCbOsy2N9GM6b+A0yYOO9YTycEOTMeMK6X4ny+Y+XtXbpnAyoK0CKa
	5at7FS98x17ljwb9Br6hY6eUcSYxgHqcBZekA+1JZXeU/qb63ZW3O1qNdR+mUAdt2986wosjLbe
	LMaGtOAIlgySg=
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr744674495e9.11.1796225312806;
        Wed, 02 Dec 2026 07:28:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm388964355e9.13.2026.12.02.07.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:28:32 -0800 (PST)
Date: Wed, 2 Dec 2026 18:28:28 +0300
From: Dan Carpenter <error27@gmail.com>
To: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
Message-ID: <axA5HMGKTQ-xIi7z@stanley.mountain>
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
 <axAzp_ANsU0bbCqv@stanley.mountain>
 <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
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
In-Reply-To: <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>

On Wed, Dec 02, 2026 at 08:40:06PM +0530, Himanshu Bakshi wrote:
> Hi Dan,
> 
> You are really mistaken. I developed this entire code all on my own.
> For reference, I took inspiration from aty video driver and I studied
> Sm750 SiliconMotion documentation.
> If there is any way that will clarify that I did not take any help
> from an LLM, please let me know.

Great.  Have you tested this on real hardware?

regards,
dan carpenter


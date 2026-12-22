Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945775;
	b=WSTlaYeZSPZEOkUR1THjL3dc8R6+451cXxE2ekp3dE1xheMZA5OHycw9VuSGc3Ffu/14
	 XaK52Qsjn2QZe5EZFoKxGm23kwLWMbh/sQsUeVNQMxiZr9rJwS4prqKZuqD4269iqO9FB
	 gCum3IGNk0oX1zFUTgcLxuuojUf60AqvRjLXOFfCfGO+4nf0FjFnUjJzcyPeGHdQr3sT4
	 OZ64EkpXftYq51brSvw6QGIUKWwLMYpdY0lg54GR2NlmAUfbgT3kQZd8Bdmm3kGXeMnye
	 EYPpwSaecOX3VROISm5LtPDsLuFziCRUZCOLWGDS0fTkbAN9zMKUoBBFhy2RVW707Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
	b=3ULrIIJeQVxPYZNhvzmq65yWoI1zClvHp8b9TqTrGQuJ67+2RyAeNGa86SzqfTUEKahU
	 d/nPzHoTG6Mv5Mp9Y9wYIbg/out+oUpny0nYvV6NfQBrRhdAgjyfoXtvvFglz/QEYGCGt
	 YWKKXML0tYKCersAG2pZ6hTveef6+3j5W1F1iSKDKhnNEsQruEI7Z2/PBa09lEufboENa
	 lc4jFwMNvJcoQ0qxSvBrzzauezC+1TsEIhv3OhVde/NDt26hhmGK3ItkQgG8hC21dM4AS
	 t+BBNBaTmj+TlJkw/PZglXcxbQNp08Ajrlz879mqjoB0ZAQ49t+vN0JaVhZzbcKF/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew1ZulD8;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B1B606A334
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 13:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B1B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew1ZulD8
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso7839445e9.3
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 05:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945773; x=1798550573; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
        b=Ew1ZulD8bFftkxKFLOHo7d+zDOShshiDyujjO46aFBjXV+78kaWiQ2PvOU2MpyHgNy
         MoF11lRwi3fP9zxj5nF6NBr9GlPqcruusyXCYVgxtEVr9yaCYeiqjdErF2QpTJKQBymY
         Ux/LHDotu9JD6deEu6CtncAGfIsQKnMkI35fwCfOdHAzNQCIa3aFMMbJQdUYPhxQ5Q0t
         OYu1Q2o/B0ALrlGsZifJdkNCq5xAu6PKSc4ZIcm+spyXS+s917o2ZsF/8yfEQ+QbIIHZ
         k/JIKXHI7s9sPimFiTjsQpOoMTyoGLJg+vtwpzojJ6Xoci8vuc/wYcPAMHnZ9uwdtINY
         Tztg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945773; x=1798550573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
        b=XJzi4q1AQqIBG+q5ZpKZY0PHFaZH8b0OPDJ09Ynf5Hy78RwDV6GcCp4tIXGoGr73GW
         HcIVgkNmoVW7V4hEBPPL3bL3VJ9ElHcyTXyRCGutRaEbDgZ3IZYc10AF6ukh+3vsEj4P
         j5oSFquPaY2PXj2JKjrAJqpyX/sXJ21aDVkFLerobfM/TQvwusLDPPdG7rJFQ3Cy5x81
         xanM+wOfdUf6ousilHpsIiRO5Ml+Znp50xx+KaqwK5prL+fG/6TGMf+gKPLM/swr/M+m
         K57TTLiHZsM0BIaFUhTl7uGDRH1HgiOBfK5XmPKdg2pwGWKOUk9lR+EXE7AKQ0EErzeG
         Mljg==
X-Forwarded-Encrypted: i=1; AL+hErHqoodEwESgpHEwZD+aRKVZ+gDXnNMqVc8o4hyzNTtNVCEDp1O4hC1eRfa/pb7WwFleVz73dGSLDgUeguWn@lists.linux.dev
X-Gm-Message-State: AB4q+uGZYrJHYmfyHO6vwpbf0MJVSorEwIBIP++HLD+ZJJ/Sr9bLpTL/
	ZvO2V3xd179hMGGdXqSSh4mHHgFUyynu1Tfl1oWsVs/2Dt4RukB+0wdp
X-Gm-Gg: AZFdTZeB4P/wCXSi6holtvrL0EtbLlZlsbZ14zR7S0Xvw48St1PAUpN5HCM4vDHBZlS
	uPQGq/8zK4pLpUoMH622O3KnVaU7JzPI8A+GbC+X3d2W15xS6aYnJXqNGFwvZwukDevo8OuXzHl
	DiFba/CB9yeZFq8F85sJVdTczpegX8x8dGhrfp1UD6DgHC+oMaMIlxq0RhbYmoh5JsVq3D4OzGN
	fixlLfwXPSL9QwjjvqvAzrzKczF1iFgkG/MMrf4pCCLqZ6nNQzre7WA9dauCVAqFmv1xLEBjkta
	l6dUslCoGX+XfZ4qrx1n1wFXTaakM0BMMkOZkLo0rq73gs7SCapgXiPybXkahqIe3eRIubGZD8E
	deoqtNwDeOfS89VMKUIwYGj329QWi9XcFKUJcn7GZm3XclMdKucgBU21sc5g3CZHiEEwQlbXeZ3
	OuBQVSUqFiOk6S8dOSXa/g/MVM22Sbiy/7nYLjnWMRHwO5vqr/WizJ7DCsUcZmXn5e40JB9V85e
	dLgETIDXRGF8AvtHYm9TbgauLFUFDFg0buK0eeo/BC7IhJOkxhEeNcU2rAuUbx/js1Crajkg3OY
	c6vmPniBoKWTHeq+2rEjLMyueWBHFH/aKAEcQrmmL5xD1yxQVOcsy03/v8A/ZrguAKFdJOpx5B1
	rM6z4CejvmGkG3/Qvis3j0XrfVI8ePgiyag==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr33852955e9.9.1797945773013;
        Tue, 22 Dec 2026 05:22:53 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm270141115e9.15.2026.12.22.05.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:22:52 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: error27@gmail.com
Cc: gregkh@linuxfoundation.org,
	jernej.skrabec@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev,
	mchehab@kernel.org,
	mripard@kernel.org,
	paulk@sys-base.io,
	samuel@sholland.org,
	wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 14:22:43 +0100
Message-ID: <20261222132249.54344-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayp0xSla3hptcnmS@stanley.mountain>
References: <ayp0xSla3hptcnmS@stanley.mountain>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > Align multi-line function call arguments with the opening parenthesis in
> > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > exceed 100 columns due to long V4L2 control macro names.
>
> So, you're just exchanging one checkpatch warning for another...  The
> original was better.

Hi Dan,

Thanks for the review and the explanation. That makes sense — I will
drop this patch and avoid trading checkpatch warnings in the future.

Best regards,
Lorenz

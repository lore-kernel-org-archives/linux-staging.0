Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860523;
	b=xqD4sIQdHOl0W2kB39kSZ5OF7tujFKdQFvMS3Bx2JBI6uqgci/2WpATo1+VCCDgDkWlp
	 MX39DqnY5XHa7Niqecv9tm0TDJW9A5Ibs8jlkcNPX1MLflEg0+tsDCUXcp18ZR5LldPrp
	 Z9rrE/sSE6sPWi9Nb7AYtyXxOsh+QqPqZQoiJiSkp9SDpk3gnA0SDUEXuHg0gVpMPPnRG
	 uPMY9U6r0Fdfx0Bd9ow3ARTW1iA5e+8Jjs6vhuuZAW6B8MGlgRszfCFTN7D2lvP8NtK/6
	 D1n/AUqIBBSB95tVUKMbb6Y5fa5jWM+u3F7SlRTD7jswkk4CjZWDe0BAxETQA9/BJnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
	b=N5liSkiqLQUw8EO+CkLkzs3TJdVqi8Sw4amXj/thc+C/s11MN+cYGuMx9mPDOvoqLYbZ
	 Tnx6+CGcV2eAKQytGrG4lRqST3JxyTLWtuahMBYLCiLg6q9NObfJEzptytez6y4h9ZtBa
	 tOb9IYAqJt2/zI6LVodAudSdzsCGELAClt/g7O2ze3KKcFY3lR3Bx5fe2h/lrLh1w8l6T
	 H9ekZdOyE3WCm6K88HZTastRaHlr3yrXS4ElTMEdSjpAIY3gkoqbW8w/IbqAPkzvCYECu
	 am4bAqyAc2M7hyniLSdK8/WZBLlaJ156zJnhfHlDjJNRT6/CeKuA7ZsACAb5rg8vsmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmVksuwM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D11606A31A
	for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 13:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmVksuwM
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfee7so301652785a.0
        for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 05:42:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860522; cv=none;
        d=google.com; s=arc-20260327;
        b=RGu0kZQBq/PGjwXiKsS6OQxdTaGDuOP5zriiCkMZKAyxlgy1NgCPppauETFqFPt+5t
         58HoMX004oIVNV3m8LxaZR7uALQXbCETd++QeAVxU2IStBymoCDqSi5RVlRksT+yV/AG
         35bZiBIV6zxYWJsk35kpTJ5NtnRHvL4W/NfUD9QptOT0wuBnWT0yM+u1IXd92/nIq9pH
         50axR9SqdrZZy3jwFs2uCfDCoqaNEqcyFaAl6A2A/J9du1BS3aNe5aecqMTqx7YFYNlE
         maUEjzGmkmiuwg7AQtcV/oKVOuhCsaQbVmq+a+X9Kyte1h2uWAsjwqXNzh8kSbRJkfOr
         qSPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
        fh=8Gje337uJDnvkY6gepYMYRLZxB2ryQH4zbr98E+7qhY=;
        b=OmTQwSbjSERs4aKKUnEJmMkHiKLUpQnzztHWffiL0vohbvLD6ON1VkmcI81MYMG+31
         rAIg/K2YVcUTnIMwfBVg9w9HnmnWtlQlhqz9PFBbmxnJvf2FeYBKvDjK9q/DuY6Jeb5J
         s5LuUnypub4cLJqaKBBCl2wYMICQo4ah83CR1otkBU8cutdPIJHUeTS5YGlmhrbsIJNN
         bKdIahwEuJKw9SYwPUh2wsJesy72w3MSGRRW7ZU5rnYlZqq4jX9gL6MU722dynJ90kRU
         w59r46oxJ+iy4hJj+zEAsAFA9hqys20Vlcsw8MzIf1ybYGSfwiuvodzkFMD31ywoWhy4
         OgeQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860522; x=1798465322; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
        b=vmVksuwMTtFS8Slsnkw6iNLOpnyxUGlE05sADQoV09XJ2Amk3/Sp5By0Ln4YTPfvdq
         CtiwoXeRJquR0Nq6SWSyEXq3v6O7Wm/nicuc6pNf0nS3k7YDzZc+zGkhYBQ+n7hcL9/j
         Xm0LX7ZZajVheA/yg+059y7InE/O/LV8iP+FpXqgrZw5WJhq7ZB+cmOCZ4IsWdcHa5RA
         yzysbsxYvu6RpepDWObFayDKT2xilt1vndZ0lnCQUWr2ceqXe7GA2Wjym/6Y4nB99IgP
         V99SqeocNqzLe8AMaOHxcIS5jR4zs+iAg+2LB0JBGjXu5BmItrRlZQIL+l5rf19GMZ/n
         ZnYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860522; x=1798465322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
        b=Yzgpp6jpBVZfotdPEZ7GzkHOaAgkbt6NA+b0L3Lo/TvS2ecv2AuAHTCt73/jw25CHw
         r46T8OYIUdYXWEsVgqvlDHtWz95TtMH1ToLM7MyXfvO7vb3hdOHVftQ+wGNUIoYZ6tEs
         x9WqPU13VrucuhDM+uenlZeF6vCtAniYaH8dL/W3KivZI0o+lUnsbiaeNI8cuqiRh8Oq
         KqYwZtWWYbnt4Uqe6H+7inp4tkJZrw4fEHFQMePNCmh1T6onl5rTJBj1lgeNM2wIhJ42
         x7KZ/Obl7AtZwx50ZqL6896MGO4CI0AbJkot1wTQJelENcf0xVrG2lu6wBlpB8yc7Wbr
         QRqQ==
X-Forwarded-Encrypted: i=1; AL+hErE7JiXsgDZzJV/hObINCK0GM5HaMgO8igekiPpMuWbnUDD0Chsi7hCOufcBBGVqRsi6+GM5K23kthRnHFeR@lists.linux.dev
X-Gm-Message-State: AB4q+uGOGxka3CmpdYgrIQjZnyOUaSTIWWiWf9hZsi8IFV4Init6uccZ
	c9y3v4I3wtCnhvWhfOSf0KPbQOJPVhNl2nio5RBcGvMpYLiX8QdysGGdprael9bOBI5AKGsRcoJ
	7QKsAVryNfgsP5MUW40MqvNe1fzavPQY=
X-Gm-Gg: AZFdTZc+heoAjBvhYlKSp5A4T2QMFN2JBq63U4VUu4G54zovCbUIJrZe/Adk0D3ApK3
	IqbPBqYprH9pFFkD8HImhw4iS0A+xZgKxt5wGrC1Xl7ttX+ONKNcEVNWazUaYFV23WE587FXKUs
	QSGn24RQanmOognzURuFVIUMtAcmBDgrVP9h3VJfc06R/zsY9KA/ZWz8QPvSvDaGx1ZYOGweRuM
	FXf5b/ENcmvLSnNFHBSQRVpazYY8qzV/yaNGsphLFOwq8lQLhpJZd2+R/69qG4QNM/KEY5IdAMW
	or9G9wEbhGfDIc9nQFePafUcMgxKC4wsfinc+sVWsG3rC+jXd1lrsio0giZMuU8XdJCpf9PPXVC
	b1/l7n1T2yIn2QB2QOqZ3cdT6WZUOQK5QkWAE+jYC3slfAvUdN7BA4NIbGAUfXQZV4evkoTKk9n
	oP2kTHjkBr31JMeg==
X-Received: by 2002:a05:620a:44d6:b0:94a:7baf:a2cd with SMTP id
 af79cd13be357-951d9cb373amr1270125785a.8.1797860521785; Mon, 21 Dec 2026
 05:42:01 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-kernel-fix-atomisp-remove-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com>
 <aykb7183Iea3GYBf@ashevche-desk.local>
In-Reply-To: <aykb7183Iea3GYBf@ashevche-desk.local>
From: "Jessica H." <thedirtypanda001@gmail.com>
Date: Mon, 21 Dec 2026 14:41:48 +0100
X-Gm-Features: Aa3M54pR4r4EVfGatzEapKnI9nxe86id_UvG4F06crdUaY8s_oNaSYq6lqDnHeg
Message-ID: <CACm3iL27Zf5A5JtoJ4Pu-GLeuHD-aBk-NwEv6NQMy5TGU9VL4A@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: remove unnecessary return statements
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review!

No, it does not cover the entire driver yet. I kept the first patch
smaller to make it easier to review.

I can drop the file list from the commit message and send a v2 covering
the rest of the driver (or send it as a follow-up patch), whichever you
prefer.

On Mon, 21 Dec 2026 at 13:30, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Mon, Dec 21, 2026 at 01:06:03PM +0100, Jessica H=C3=B6ck via B4 Relay =
wrote:
> >
> > Remove redundant return statements at the end of void functions in
> > frame.c, event_fifo_private.h and pci/hive_isp_css_common/host/.
>
> No need to list the files. Does this patch cover the entire driver?
> If not, why not?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>

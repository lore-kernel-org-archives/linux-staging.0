Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821959;
	b=Ans3v77lMmAcrr/jE232sr/cpFeA1X1JbJ8VTtH6+EsRx9XNNAk0mdWuIihLlvtZ9/QM
	 fdBNmaWsUEPtkwnXZ6PKk5z+FxurBqQKNoeEJNFNoMOBQhBtpWRcbRKYuD/S4ioCvSSKc
	 HaJfjvO+X5z/wJvyaCM9ouUsYHJaYOXZ4oaAKQA3ekLiKHNObxciKFJqD9nQMiFCun+jf
	 Z4byCMM5PLMvPctYPJo2HjhAATv9NBRxJESvDWyFPmtgiscH38vHPBT+YlDuigsiMnzMm
	 TfcZzhuIBGycpR78qiCXSxZ6mqzUHW2pgAO0qA93wNN3s9qJOm/ojTv6GDeMWSK1hdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LZWNodXj9/DjUKKrl5L9WFv/H63VlSKf9n5+qSDYlbw=;
	b=rmcw/etmyh3WjK1J858tnvxNU5cy5EK5dPnf+t+xH/cCow0riH9hln8VVtXKSzucestZ
	 CSbATk7+pgrP9e202jgpka5AqVFf9oItcGI0u6U2esggXRCvMBCfxIkvyeEWtKsNGqTln
	 b4qxtPVyqwuxGO6PtgSWw0VgXwXrh3nYm8MyDV8hq9p5lHGRfsS3/uENqQjs9FY/+sfoE
	 kD/j/wD82vmtwH780eTwXT11pfhm4yAGlB7pkwOkTHTakWOXBxXXnHeTFYMA+a3Jv/JGC
	 kjP6/zoYUxp1s3hlF0yy4v2k3owYLhyUgzUvTGshBn/V6RjtosFU2KoBMGeWyjQMEmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbpFN6vo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77F4606A31D
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 13:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A77F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbpFN6vo
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo732449f8f.0
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 05:12:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821957; cv=none;
        d=google.com; s=arc-20260327;
        b=hG5CwedT2vDU3QuwwC86iHx0JxwsP6Dl5htfZgzAw2aLJ63Ogai4C7sdvLWPVS9JOp
         yNE48FhbquIY8MaDxUwsJ3SrTIi6AWC9lGnMwl9ahT0wrOu4OhUQDwqoDpx6uj6BpXJA
         uyyVvpnpyJwJbZzFBiaIdISJ43yktygz+YnhX1B0Y7L6GzjfIksHKO92iFXUW5Qv5ik9
         mg9ToqBrUlkyCQ27g5euVMU7SLyj9iECekwa5lBrgLnaHRx+ZD0Tc9cs65eRqXRn0zjf
         d0Lt40SNjUrvS/ZK+/wfJzjVtbsIgxFs8o3YOYRNRs1ex2p0EaRXKrNTRXQoTPVNymdI
         +jRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LZWNodXj9/DjUKKrl5L9WFv/H63VlSKf9n5+qSDYlbw=;
        fh=gWk1nKwo16FA6wnF2DLq9nhFwT+XgrxYZnd5f3A5S30=;
        b=MkPpntRLzpst6z4G7gZ++BiPiOUOXRDE9duq28drEFoTjPqjgRJhsD+K59ZYIBysL/
         k9SsOGEeYo+JcHnNI/AkJgytNafe/CIKicxRSOGEXNKdSGYmooz+sktxLW2HCSUW7Yw5
         sJ0oXQsEoEhwykPihsAHhrJdWNGifcRIytCGyZ8gG6u/BBltSguOzfBYYavNHVz4XmYk
         mOKb7y8nEXreZuxVecq2das4SESbWXy6QuiklU4o6pVENGj/9/5mGCvV7wdpOWQYzUmb
         1IwnKphESM+eGjeBRaCEzKa8y6IrJFRmkF5CipdY6ot0xtODfGXJB8QKxF0+ClpVu84T
         DHQw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821957; x=1797426757; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LZWNodXj9/DjUKKrl5L9WFv/H63VlSKf9n5+qSDYlbw=;
        b=ZbpFN6vod+VjihcieJxZZpWBE9o6p4YlTPRD+KcNY+NYKZff4ne/ONE1HpHDPJiiJ7
         0m10LTORpsNL+WmTg+iW/Uhyl9VNKl8rG6FokT56uNXhry5xOgC4wqFA2GhHctNCeu1C
         iQ3GQ92hLASwtgLQtJlqc+zyB3BemIFtRs8XDqyjM+uBPaHzxaD1iXhxQ6MzMmEIdV9L
         NMkFEMwioXUYupyASaED0RB2khvkEszZBYXoxrbjykELvuS50EnJ8S93I3fUjQFixbrJ
         6czsLJjLfzZsD9Fr5jOfVtMSdNUnAxc5u7vFE27FAim+BjSG7MdBVPpvo4jNv2h996F6
         QCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821957; x=1797426757;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LZWNodXj9/DjUKKrl5L9WFv/H63VlSKf9n5+qSDYlbw=;
        b=OBfQj0BWXlo+XPRYIivYMxh1YrMg9vozfcO9qUYIPhi25GRZubEllyiCVlxN/Kq+lI
         mBmC2gnUNidAURGUJmzo9VyT+bCYS/euIGbM2bPofZ3F01v1cPyzO9V0f7x9fu/zAT4L
         R1bWs4OGnlaeMW/p7R2fVXLShPhJOebihIPpCcBQCiqmomwUISPJ5N/ngIcxO+WvN3JW
         XT/RFeZx9Rwx3GBLQ19Wy0darywFlAM4xLuLkpjogZy5YbRG63fciLaPdUlQbpwiyh2F
         7s+0SGDbWDSCdMXXCVW5EUw3SxO/49tp0tHKnBKLaTu6mRtOrkCe88MbG2IAgZZJ7iIB
         82QA==
X-Gm-Message-State: AB4q+uFi0oHWLA2IfY1NZNSupMg+O2jUt+SEiLxS6qU5huV2re87XHnl
	c9bsP03QVpK0fanmSePqZPka2DYDzDvtXDdJ8zFm+qNgSwidBP4CJdSnZbQA+cbq7symyu0fNFu
	OVnrzuGi/GhmIbb9JYuwqIwOuA6Erqk6+0AzISmk=
X-Gm-Gg: AZFdTZejr0XOYlMLvF7RDMWVUOLyJnFoKqgCx24yRW1gG+aAh8cu1i9wkLLOVeinLtE
	P9YchkW472Yjdz8ktbFACdm8cr+3EHVRU2jVfOXk2sjpTNQVUZ43acmHMpeu9gi+CmAmoCPwCLN
	uGgDvwlfg6Bs39+2D8Poyt3A0/bYLKpWo4r3zrqRfVGCss+noj3ti6Ih5p6Vounja7Y0X7Xu5lc
	6kKbkGshWs6v4ePQcWJEbFPrP7t+OBw407TQT8lp2JlHkLEx5fzLKcbifxgJ0rWLk3dij1nllJg
	NCx2+KS7OYUlrlschWpyhBnPk2OCYDTkqnGqsydejbxRN0SZU5YsaZcpaA/daa5H1WCTv+ODlGu
	qxuDDT7r8pN4ZGlafOSLacASVNev8CAzqZo8Yii02koQUXZSuRZQIz2ybobxLgp/upaOkQA==
X-Received: by 2002:a05:6000:40c9:b0:4b7:6dcb:e909 with SMTP id
 ffacd0b85a97d-4e04622f293mr4539177f8f.8.1796821956746; Wed, 09 Dec 2026
 05:12:36 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209115538.16140-1-adarshchahal5998@gmail.com> <2026120916-creme-imbecile-57a1@gregkh>
In-Reply-To: <2026120916-creme-imbecile-57a1@gregkh>
From: Adarsh Chaudhary <adarshchahal5998@gmail.com>
Date: Wed, 9 Dec 2026 18:42:25 +0530
X-Gm-Features: Aa3M54rt3NXWxeDj20cuJQ3yTqamySQzL2gdDJK4HeK8ul5SSXluZ4jkkOmUNHM
Message-ID: <CAL=2cVw0hU4wNq6tLzukbVuvNd5K8SxSMfk59dbjhuD8bUXOkg@mail.gmail.com>
Subject: Re: [PATCH] staging: axis-fifo: use devm_platform_ioremap_resource()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:01=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 09, 2026 at 11:55:37AM +0000, Adarsh Chaudhary wrote:
> > In axis_fifo_probe(), the struct resource pointer passed to
> > devm_platform_get_and_ioremap_resource() is never used. Switch to
> > devm_platform_ioremap_resource() and remove the unused r_mem variable
> > along with redundant local variable initializations.
> >
> > Signed-off-by: Adarsh Chaudhary <adarshchahal5998@gmail.com>
> > ---
> >  drivers/staging/axis-fifo/axis-fifo.c | 7 +++----
> >  1 file changed, 3 insertions(+), 4 deletions(-)
>
> How was this found and tested?
>
> thanks,
>
> greg k-h

Found by code inspection of axis_fifo_probe() (r_mem is passed to
devm_platform_get_and_ioremap_resource() and never used).

It was compile-tested only (make W=3D1 drivers/staging/axis-fifo/axis-fifo.=
o
on x86_64) and checked with scripts/checkpatch.pl; I don't have the
Xilinx hardware to test at runtime.

I can send a v2 noting this in the commit message if needed.

Thanks,
Adarsh

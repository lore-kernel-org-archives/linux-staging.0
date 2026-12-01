Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146696;
	b=BZmVXyxIk/7XbLVtS3JDmJLRl6rWXsWoMviKzdtpfmIgsrLlt2ck7VhdRYYUzAXPwDE6
	 pN8c14PTRLuG3poD+KyUBGU9OBT9SDeL6a8kKAfU7cfSeNHTSFrtfPXXtiY6oFiNLhjk4
	 lvkme7EDcrx9/28oloYmJwLFzWZnNScvCyAQPv/zwqEz3/WbDME7PED0zX9PvzENbbvG4
	 JyBIbSD9i/RvaZcOf22+5dmD4oDQWwoKgdVR9Un+Cjpvy6JtACaCN6fdON3fLTXOvWswc
	 vKvSWe0Mc87NjONAvDrHRzUKfRpOzORCkhys21OsguBUoYVfObZpdMa/vbNPnEIZ/BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
	b=feDsP+XDueVZVCex3XGe8XRyQZ4M6OGnzRKG46O6z1D5IrRj9uyuia5385uYHdivg7H/
	 RIXzhPOtpYekII17pGfgPURB4LV2Px/5p1z0u3PlK8ndFgGbR5GlFk2vCFZovzuYj8Oih
	 OGizh2t8ArTD51PR5n3n56bDMSYXig1fYDmmmMWw49E4xi/t2M9MmwXyo/h70d+S0lzGk
	 LS3x2vdtuclV2VBtsBZspeXrX/OKQHQBW7wo4f+q91u3VRObbcX+3/FepOpZxDkZsjyym
	 p/RtyMzYsieiXCL6Ef2mNIX77in0N81l6OUDC9mGzB1Wl419G2jSxTqZKj4YTiJMjFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGKN1VWj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4E3606A32A
	for <linux-staging@lists.linux.dev>; Tue,  1 Dec 2026 17:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4E3606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGKN1VWj
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ab1e5a01a1so8980051fa.2
        for <linux-staging@lists.linux.dev>; Tue, 01 Dec 2026 09:38:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146694; cv=none;
        d=google.com; s=arc-20260327;
        b=ViOgwnmsPbZUrR/IkDfyaQi9uPoWxMfua4nbyvy+TVKB5F/cYVzGCiuAh7EeFDCNkM
         zSGo1lmPZMubJo1ehqN5wxaLgBNgvADHgXzXMyv0UYAZrepPJKU9lT8wm2y3Wn6PvD+W
         KizvFquCIiGmRHgI/Aq6CXXSvpD1xMkEJudrdQHF9VEfpBSj4DNnewvo5kAIvZVmeXXM
         jayJ6ekHI63TmMQR0kOdBKGq4S+yMdC5hF8nx8hwEJ6GcaQkTqDrJVCSBwbQSZKftF7e
         ixaYclyw3gg9caNFSZKN8u0zxV55bh6mRcGT9mD4HABIv9paMLZEN+TSijSavMMFjtnA
         QPOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        fh=FBp8FN0v8hAbqtmBgiz8G7jNcQdofqT1sn7+mjoJogM=;
        b=F/u4b26TsIEp+BKR+MeL2yMEkK4DGVj4v90etXuKyFzvs7YERtvjPnHN/IuqUgywug
         bAdnCtzROSfWQvBdxDeh0we3h9LV2pp8mpg6Wh8EexKFc+BawWABQ1jBkmjXr2qntlei
         2vLiuRiYjuM6GZuLy/pd/Mv1Fn7V/P2omQe/zP6eiWhzLvqR0UGYa4sba3MVrbhGifCq
         N+elO2+JsTTGaV7+gj2HBtzVKGDmPr6Z++WjMo8MJlaCmPlX8zLyAvffRpyp4rR5Hdnp
         Td7IZdWizTa9+MtIRDwU2aEIHIB0fHgoFn4xgYWv3KHotdZhLiW1mLJl8YVHaYzb6pAe
         TUEg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146694; x=1796751494; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=PGKN1VWjUq88YFf8BuOPKdqlk5ULaPgSOs9cZ9h1reWaYwl136ET6VArhRWpwFgpFN
         V/gdUobLEU5kluGZNEZ4KoWpzrmQm81MkyG/2uAoIZIXhLZjjjEHwNEKe2UMiigVa7YJ
         vHwUPZu0rPchz2K2ZlQn7WEVPWHcG7CDn6gYEDIxOr5W3h/yEc619QyX2tGI9+PHa6Dv
         E14/tftr4MKhiZHy39OY7u/FiOlmqC33ubObo48baDC+fAZ308kfFHx7E1DM1WEIPSGZ
         sip1vrPAYSLdjnezVqPDSEElX2cGKjZ+1/ZDxG3C2uDG4nRhZaflvHIguR4Ixg2prgJh
         MGCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146694; x=1796751494;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=EhL58PgZkHXd9HbAUclsX+cipT5vhaOj5LlI+ZVxlXDqMFi2b+pz6GFchAcGhNUb3G
         5n85EJaq0L+j7lRtVlcvUgg2MF0To8SGR3YVcjZDqPntyE8wRYZ5hOIZ7zyhGYfkNWna
         vjrMKi2gyqwdPfzcal3AU6mwh6NAZ5vLM+K62L8736/LEPYSxi2jnNrtjX772dv7G/3u
         aOCybUkMkX40L+0ElGnrFqt0hCYzLO1gTMZYqmip3bYXta5XMyj7NSMkb4xib/jtOKDL
         ssOLJgBsyCn7ZJRhg7KZAC+FWF+YbuzxSfAnebo4uNPUnlftMRZIEg7MnCX23J9WUzln
         h39g==
X-Forwarded-Encrypted: i=1; AL+hErF8nXfW9lCvHu0SAMpZRqM7kRYc++CtD1NnK1NPYRVoG4Yk4XJPct1Nts0ZTlj5khQEBvgSqiA5m7+kRdSg@lists.linux.dev
X-Gm-Message-State: APuU4Z9hOgrb19K4s76rrAUV5ArPKJ1SrVvgpAi6DBEYdgmKVRcEtnj7
	O4F2i9OLUs43upnlDitEQPvmWSLggudVJN9iZNPMc9Zl43zjZ9deeucWpBq7lbKekqw7MOWMei2
	FXT90s9YNwop/knQu2xHk0yVrXHmOMq0=
X-Gm-Gg: AZFdTZcOzvYYWyQ3vsKxHzVuIv8XtJhwFh5UlCogjy1ul66xUN/vjymGoXHWbdJreKQ
	HEQgMZ43Qup1F/o3v5JcATOp43erXgYNejcPlOYtzy+plkigNbjOJqNbcJ4p1g4OTk9gxfChOfi
	xxtVyaYIJfAsyQbwO4/GJnyWCBeHmaIiEHeki8b547N0i4GgkEDQh+9FYJUP6sNot5bjLGrR+fz
	pa4SLyMT6MCjqUVZgFjaKGisgNNfntIWRM4WxIiJMw1Nwp/OhsvfYzN7m0UWKqzr81B6E7he8Ea
	JXvRgQ/VeK7o+plTn5PLD7aZ7/tcpTx4wVTkS/g3juGW0d7ZZmqqxENm+cqkKVh99YqJTfY0uaw
	x3DOYxlHcB4GLCS8CdHbdYFkNn/dDZ+KrbXKhqAWzFnPV9xsli/Hk//gGH8ZgprsmVeLSUow=
X-Received: by 2002:a05:6512:23a4:b0:5bf:df58:d669 with SMTP id
 2adb3069b0e04-5c1bc69bf2cmr14058384e87.1.1796146693640; Tue, 01 Dec 2026
 09:38:13 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com> <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <KlrStotqSi2pajqlEaiobw@gmail.com>
From: Arun Iyengar <aiyengar1990@gmail.com>
Date: Tue, 1 Dec 2026 09:38:02 -0800
X-Gm-Features: Aa3M54pRVZQFRxV8viczTa1KUlxHPFtyMAcfBlbD7pP4OysX3h42MBZ9E4giaZc
Message-ID: <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
Subject: Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit
 reader setup
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
	Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jernej,

On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> Which part of stop sending patch series you didn't understand?
>
> Nothing of this will land in v7.4.

I am looking through my e-mails (me, the actual person, not any LLM)
and I am not seeing any such message in my inbox. If I missed this or
I accidentally deleted this e-mail, my apologies - it was not
intentional.

If you would like this to be dropped, I can re-send later. There were
also a few other things I was working on vetting; if you'd prefer I
hold off on those too, no issues there.

Thank you,
Arun

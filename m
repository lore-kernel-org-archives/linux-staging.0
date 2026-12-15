Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321119;
	b=r32LrPle0CdKiBxTkgrz6aqsDaNcdmFZ12RgWG+4t7Na68iJIKuK7NQhnSUh9dNAhyPs
	 1W8HndIk3c0YSq15Kgh+1RrLipOcaGB5rR/8+SoJI/1qfMp3czqIhU3xlDQSHaFUcDm6o
	 34PrY38zyo07Rn5xk+maR9oAMGYd1Yy1b/qVE4WtYtoU8XgIJ+YvwUBA3jdQ0Ca+JLWZc
	 aeSH8V0QWOn1i3QQvZ3tJEJ5rjdQzM/xCeivDMBF+yeX/eFolmSh5+SWjDuIzaRbBoRrG
	 FRszcpxy2OMqkuFst0eMsFpxk43RyZaFO3MKqhvdnsqxaL85fQcgM1yZXymt0RNrz3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=S/GMwiBMhp/Dc5XbaXYnjcCJiC+Z2QqTga0x/4PzHnU=;
	b=DE3Gb9YHawJ3G3nnIHd26N10CSjjdMSQzHVVkvPlqLx1OZUUGUeF0elBIP5ExcXPWLrZ
	 0yq7hA89kiOolBS2OJsDyIrs86hJR/DkCTmMqwOT7U1CPmnF47wM6v/NwMDaMjwfr8i67
	 nbpvxAlB/vBks1EoFE32JO0hljXMWTqexiDtM5EgYJ3+6+J8/1kdzKLd8eTCL70BwNS3I
	 Hi/gRDJVZS/dJTojk+NynqjZ41E7pjaO/Uzr5vZr6yzqvlqHuaB/ZBA18n5ChFKw9NnF5
	 QK9X0/m24IvNP8ozFaOyAtkpsqwSM5DVI4lRkpZIDKjs7bnHYaSAZYpfXuIHGF1pTlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWDjzlnB;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47949606A31D
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 07:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47949606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWDjzlnB
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so4364035e9.1
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 23:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321118; x=1797925918; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/GMwiBMhp/Dc5XbaXYnjcCJiC+Z2QqTga0x/4PzHnU=;
        b=hWDjzlnB17W/8neYWpjuW2eoL9GhIkqYWem9vkWM7cZCe7PpsyIznFqq4cMhVNp7A0
         P4rk897SXqfRSNBiV4FwhriWdaLPvvEdTQYdsQkpgPSMzerPhUjEj/hXvp9WCYwRa94G
         4+t9wPMi9oscsgOgPDDgDtYpXgEf+1+JgARKwZWG5D3kmjMdWIw4kFzjCQPi2toYyuUe
         dvJflDp4Iw7HlSGAfIxUu2viRH0hWX9Nru6G2uWRfihXiCKYa+lUOvVq50IJUuyoGiEl
         3YeyfZei44S92UR8Zz70h/h9MXQkiyAIbIHjPhp+Vrapq1MNYyo7rDpigG1IsCKAwhdL
         VWKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321118; x=1797925918;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S/GMwiBMhp/Dc5XbaXYnjcCJiC+Z2QqTga0x/4PzHnU=;
        b=mdL+fv02t6CBaEsalsEVlwh0yVka17eRm0+ucYJVAqia34XCuock6rA0LDbmvG3M6k
         wTgqH053AFNnYX2hufNmnhETa3nANOK6uch1oBq3awyaQH0tC89KtFNKT0RVqMptw08g
         mpwY4W0BItQKluxSjyIhnwo9GnuRyyFwsopC72GNveZMs21W8F0JxtDd2B9ou6iR7uM+
         1D1N7x2ggv1b02MMlQi32lRLu6a0h8T44sLLfGb9PE+/iq5eQUB54P/9lF1VgW3bSlZz
         nl6y/TiAscJ60rR3eO7nMjoJMs4PjNhuQmdLlv2KbluPeSBywXO8UWo+CjZIfG/DnWDR
         q7zA==
X-Forwarded-Encrypted: i=1; AL+hErGQ82GnSI7BVOKDAQcVHbga8pl0PVLaQ++2xAouUidxgu68g0nET4N+3FwOyxjxKbCFl9v/BOMmGKoFuxqs@lists.linux.dev
X-Gm-Message-State: AB4q+uFF6lx4FQLgTtSk/KEZwRBYUsMqj8B34c8SL9V3iiGe34WE5OPu
	XrmejboMSriq67Ef/JEeD5cJIKTiaCpBBnwGbnrPNd0sYCTlaad95TEorve1eAc3eDYAGqzV
X-Gm-Gg: AZFdTZejL4jIVwVP2BEz28eY7wpExxvhcYnUXjAxn48kBsYIpQbQZ+z7JC9o9pvpUtw
	OezwR4UUu4TyT8hP9mY+36+tu8RlBif8FNJdGLpOP6WnAIq5NNWYDD64bJc0Dk0FX2MftaeLB3g
	L4g+5fVY0u7jxDxBEK30/hr/WCKrQDEr34ZiTN1Dd9vPGzQhDrVMCgkwIGRFLAexD9HdjqxqTc8
	aTBqN/GdFJbzkfJOOG1jyPJE/zrIzO8ez4B45O8tE0rn7Yx4/KGoXHGglqKf/sDFNdPQ0Th2FnS
	5Nhi/p4yTN4MjLYBAKRWqZTauCdZR0BX7pr4QjHJQYmbduEAmM4lqrZCkLLzWtcvzKm7cU3TfWG
	B3FOosuWroC+5+86NuV0Z1Q7aYPzJLjWyNavH7aeG5uvF18q5fjBSnsH6rwUNAF8mJjExKm4R1n
	qeYuR9XmgragR+lG22De3OIFA+kPpbVtaCJSTcMS5JFqtCC0ZAuFHFTwqtjEwLPpus0V/MvWsbR
	n1azRKjMSoi4inD/Mi7oKgqq4TlRyV2MjEPxyFyENGjiXxaZBTActKPXyRBBVWnnCkz2/8Vl4/9
	f9DBiAtAVIP7fd/JdVUPevKoJ7F6gOKeVgb6m0bi0c+cC6EYj5lmfNrRCJxOcDZxzwhLEMZduC6
	o70/2vza5pu+JvZ+laqvxWNVP+lj/i/bI6EZLYbdXp/hC3lxz8l2VXHpDVQw1r50wt4qfWNFemg
	AMJzldln4UaEnkPE/i1yDR9JXXO4f8QaBr40Y=
X-Received: by 2002:a05:6000:2002:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4e557100a8bmr14768384f8f.3.1797321117652;
        Mon, 14 Dec 2026 23:51:57 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm1896334f8f.10.2026.12.14.23.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:51:56 -0800 (PST)
Date: Tue, 15 Dec 2026 10:51:51 +0300
From: Dan Carpenter <error27@gmail.com>
To: thedirtypanda001@gmail.com
Cc: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: iio: adt7316: rename CamelCase show and store
 functions
Message-ID: <ayDxlz-ZGSVHN0lu@stanley.mountain>
References: <20261215-kernel-fix-camel-case-show-iio-adt7316-v1-1-3bb2b4096f7c@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-kernel-fix-camel-case-show-iio-adt7316-v1-1-3bb2b4096f7c@gmail.com>

On Tue, Dec 15, 2026 at 08:42:02AM +0100, Jessica Höck via B4 Relay wrote:
> From: Jessica Höck <thedirtypanda001@gmail.com>
> 
> Rename the internal sysfs show and store callback functions from
> CamelCase to snake_case to comply with the Linux kernel coding style and
> fix checkpatch.pl CamelCase checks. Keep the sysfs attribute names
> unchanged to preserve the existing userspace ABI.

This has been discussed before on the list.  CamelCase when you
capitalize the first letter of a WordLikeThis, but here we are
capitalizing it because of other grammar rules.  It's not related
to CamelCase.

regards,
dan carpenter

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027347;
	b=asbWonaoL+IqsfOZPntxX+BNf9RzpEDHj9aNd2GZ7SWUzU33pr9ng0dAWD37gV5VrApw
	 gm3e2bMgP1aIqvWVhZyiCG95S9Qw2+B9Y4GQmhJQQlFlpqnOEBw+XNKTKfpmSHnkXYO1U
	 6unBLvrsSK+cD04obGv34tScRhC3RhEorglY7ptM6PkJw/17GhA+nOdxrlcXWSYddHLOZ
	 C6P3RolFDh3EijctRucjdd96q8T6z9GJHNQ9It/Cq3jDdCuTnoWHp1FK8Eb6YDXVw1TfC
	 jtyvjD3SeJKBAOqDasfO6xCfy7fzunqi8EtUmVmP/CCrKnPqXtx//k8Fx5VUSkiMKTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vUi11H8fCa+lIYCPOA/2NGWCc287mnjN93wi7X93aIc=;
	b=ogm8AQWJshxC7v3o+jiByvfhzWTnhqyHPp0uYdj0tlwmZeKoDHhsQGE4zOOT7r7XkRLy
	 Kxj+kTeZN3mFqOScSZH0FBKUZ2xPy1n16dDJwAH0gM24oNEyudQFCK4SIqRUzhxAPrwPD
	 0uG9qyZu1EeJI1GMhqlAJiP/ZXe/M6/X7bEYxaS+lf4hiVG3LYPsAArcprcB+ngb0KYpd
	 KWrQ+dAw/WxSy/VcAuu3g0OOpGOXkcGFeCMHb7cNM4kKM1kPGO8r3R3cgNmNgmeryxG3x
	 MKrMM7Z/DXYiJusx9F+UFyobmybqEgEWhc4ltMj7dW2I++Ga28/uRaR5HmCGC45TmrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQNlBRxF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6861606A31C
	for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 08:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6861606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQNlBRxF
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b30ed75a1so5716512eaf.0
        for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 00:29:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796027346; cv=none;
        d=google.com; s=arc-20260327;
        b=rycdSaFosUJY2BabShurre9B13LDNbOROCDGeoowUNKwOJ6mNSIqhTZeGe/fa/9d6B
         jHUAIQ9+c2iOiQ2zsLduLEMXqhT79ftuNF5aRDxwkwqXAbPBgCp9joeeQiQdtpsRlhdn
         qP19q4vnQGYo1kGkYM0Qs++wfpnjjKgRUPZlKbwtcstCHHjMErm+gHPe+fJERh7pyZVm
         BefaFUg4A/mNrA7HZW5/3PhNiN95t48zXplJ6TnGQ05+8Rn9Punf89kZGxcmMXrXFyq+
         N4ogW4gaoivdD/8X8SAIJvZ+9idxka322oq6XR4zG6q/X8bBthnh9cbxvwQbzuGZ9GQH
         38lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=vUi11H8fCa+lIYCPOA/2NGWCc287mnjN93wi7X93aIc=;
        fh=+gAPrYq4KG+/tkDEDPPVlnsb5dY5pdR+BbowKTd/6ss=;
        b=Pb7HZ1g4pblYXX5VI2xJtVKsrVPbyNNeNuGkQ2byiZwo+Ztq3jB1l3/+UwgKzGPJeM
         4x2RNk2AjzcnQ5cJTJJaGwxSTkPuiw9lVFs6dIGgvTFcG7+Wa01QFigNLO6AfKXN0/Ph
         aAv3oFw/YbHOEl034g1BSEqV1hD67H/NySvMeKdY/EfY4Hhwl3yDpkSge5lIUdvQqWo6
         WjuLUTt8u7hRCwmC2DJJDN9TNyHnO/EH/DHhR71Cl2bf6/c+zyshAf4j/xVFIWvp22BP
         C70jJ5Tbgp6NS9tCZztVlcBAuoFIgoEnC6o9WgAq+okYCmERUxLagdMlnYOC7yDkGj9k
         IHNw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796027346; x=1796632146; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vUi11H8fCa+lIYCPOA/2NGWCc287mnjN93wi7X93aIc=;
        b=tQNlBRxFASrc6lPVYUye+JevZ7uJdTypDAoe7FvVsJXc/RszbvNX+7EXEbGAqVmOak
         /x70naHfA0d8+YqnVWpV3nL3Np7eqwXfzVB95db7pnWE7gsQO72R0swl9OAp8B+M6JOG
         cyELN6hhyAweyW1R82SOu7K7aDxcGKtMDNWTHlfxfFztpQTyQLqp4ouwQVdmAUYjHjsm
         VXrtVJSA5vrS1xKes4Irrkn8GFZMITXD4GZmIvCAzn2poSTWtC2ossB8h3FQ2X/TJkTh
         DmdxrBZvJvynixQhWeDs/ygcfHb+zcERDhT6l03lIH1tFv+kYSsSGBrOEoRDHU1nQZQZ
         sP0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027346; x=1796632146;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vUi11H8fCa+lIYCPOA/2NGWCc287mnjN93wi7X93aIc=;
        b=swNIa5sCDNrs6OZyqp+td+py+gsHR94wv73GZiICqZIrVm+8w0q+1mXZNnhrexka83
         I2EXC716uArJjqKN8ucwTxBQOkyTWLdhk+U5mazbwrdPVJnecYtJLFL/4Hbg9koKytoN
         RrWMzid4M/QunRsvLxlzTRDb59e8A0lL+bNfKv7b8Uskgdbc/QBOVQHhhV4I3tQfG7Ns
         Dye6HPKsPDmJdahDIlnZ5bUS5ZtaqiNxPGKPlaLhwRKonP+I55+7JylD6Qs/jmyVNF+b
         Uvdlttcvhf9NRedK6dkaKjCYgYLBYob6z5j4Dqyu9cFUKPZ4VwP6E4EKmhGj3qQ+QV2D
         Y9sQ==
X-Gm-Message-State: APuU4Z/2h/qJUKm/EAwerp5IYVV701k5qEoYEbkzZl2qbqi74F0CwlOq
	N4/brpJE8zd1rHMb8Ue+aTIp6r80p7U0MotQncMecXT+RTy5R1SBo2bs/ALbvs7B/TT2FXwLmbl
	CeTh4OnPz6Pv14TrOTvVP6vG+n5HPgijPxc3fQF1e6A==
X-Gm-Gg: AZFdTZfcKEm9YzddKZfqDKbNRtPKzQeP6LIoMnWaYtmFWMa8Fa/I+eDkI7CwmomJxp4
	xdaCTDu4Oy6k5Q/Qkal87l3mDWvjmJniUHVgvfMidKZmOatmpg9poCzm6MzbfLAHlm88UAMbIlZ
	W7NtwFRp4XfuZwfvcSTipLwrkD1MuUv8276e334P4AFncCWTQo43t6UJePX+Ri4uivNA/bK3uaT
	ZqKjmwOLdxcYJ3tvfMMLOQ9vIp88ij0ULsllaqlbjJiiop7sUuAEDmQYBFV80yDBd+zR5XCXu6Q
	iocHSvbseTIm8WTz2r2JkyaL4xrUDXed7v2Devoq9OxBJBOnafwEovSV2+J+XHv3Zt28B2ZE4Fn
	4Mgbkw9mRzcDQTMXAr/CfoKXyZB8TBqH15zBRBpucyrwm0a2U/k9lHd6k+u0=
X-Received: by 2002:a05:6820:160f:b0:71b:3f6d:6155 with SMTP id
 006d021491bc7-71b3f6d6b97mr28330847eaf.22.1796027345729; Mon, 30 Nov 2026
 00:29:05 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Mon, 30 Nov 2026 13:58:54 +0530
X-Gm-Features: Aa3M54pqPBNxiLETfjMud_RFIKMfWpEvARZRI7OUW8jqLpBEn7xkUd_xnDEcix4
Message-ID: <CAGLmz9+QiQFugmn86ALnB5p9astDpQQp2xEENaOwGDZh8-Uu5g@mail.gmail.com>
Subject: [QUESTION] staging: When should static functions be marked inline?
To: linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi everyone,

I have a question regarding the use of `static` and `static inline`
functions in the Linux kernel.

How do we decide whether a small `static` function should be marked `inline=
`?

For example, if a static function consists of only 2=E2=80=933 lines of cod=
e,
is it worth declaring it as `static inline`, or should we generally
leave it as `static` and let the compiler decide whether to inline it?

I'd also like to understand what factors we should consider when
making this decision. Is it primarily about function call overhead,
code size, compiler optimization, or readability?

Would it be considered good practice to convert small static functions
into static inline functions, or is that generally discouraged unless
there is a specific reason?

I'd appreciate any guidance or references to relevant kernel documentation.

Thanks and regards,
Himanshu Bakshi

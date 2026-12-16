Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433075;
	b=pUNbSXM4DX+viX1qFq6VpPmLOKLEQe167KLd0ZyChIoaMcUaUQ0xKSIJcg2MhkRKtZa8
	 6ZZdyQb48u9eEXsSHJdN8ZiOlYoSKpVkv7m49M29QanlpM/XKRXN4/Sh98koocuZLCLPZ
	 Z3t92DewZyyeWCfvIqo2nic/wRqeSOJJ1nVxQxd1qFJc9MKWMTqAxEntYgAksiDGsEYGK
	 zZogXT60oWj3HGBvA1VVa94hdeJl3Jtcd4DiQbTm5M01eWVSal9jxe4kcs/XQdAWoBdCU
	 mvo2Zls6L7y2NyBJj282HjRZiHPurrWglOlm2ar/JQk+tTTW2+QsgHBAVgovzgmW9xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433075;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4Kct9aD0wTMfZjOKLx7QfC0OvVEfyL6eTQ3qT3Vjz/s=;
	b=pUBh9hSo/B/tYi09ouvqL2ILI0ZPn47TzQfU4hqi/kK7BjqDuhI5j/stZtDa6cJsP5tW
	 333lKSZepttOk1W18nFA2PZJGQZgwWp+4zhiJn6b/8RTgL6n7sZYB+ZdEMRNRzxWOAe+m
	 eAaMKqoDkk8BPttv0lIpzn/zmYTQkA0aNaCnfRYNBDUF2R+3P00pi7M1XSXiXyATtHMDn
	 oFbKoqQPtARLF37J/CNbvdlDAv1ZvZmv3zZZ4BNcMvLRTebymoANu5TVAgn8Mi/+PEYOs
	 tJgmhGlGqGAgrt0hgnnauuc16W73BskXE5Ix8UhPmL/I/pDJUVKda43gVnOnBJHoJgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=LYQ02NVr;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9723E606A324
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9723E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=LYQ02NVr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797433061; x=1797692261;
	bh=4Kct9aD0wTMfZjOKLx7QfC0OvVEfyL6eTQ3qT3Vjz/s=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LYQ02NVrf18i2uKqzwCoZ784eTsC+teRxU4h6JNr2F8UMsc/EhbBYVWNVvOUSsUbe
	 TLk6LFbj4s9mD6aQy5zpyqzY6Hd0GZbrtv5C4ZWm/HgR5AoSW39rSCLn0GMTE036xr
	 qGhrYF+arH1/8lllsERXX6odlRD+j3anRf/jFr35P9RVMROmsDW9y/gLslw5RP9QZP
	 PVAU4xe/OlZNhQQtB69xSieedFXfF10g5wb0K+6lm4CQ8iepBCkqZvOFgYEgYJ74el
	 QGgkCaRG4XG9XFsoaakPpbBl8b6ffWMhGbQ3BPVQghWRYZWizg9H5uAWpwNUJ9eOct
	 ccN7pXMazgCvQ==
Date: Wed, 16 Dec 2026 14:57:37 +0000
To: linux-media@vger.kernel.org
From: Feng Ning <feng@innora.ai>
Cc: linux-staging@lists.linux.dev, Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v2] staging: media: atomisp: validate DVS 6-axis config dimensions
Message-ID: <khaEQMJceKfyBwIxNHypW6oXJNBkbB88AUYHlylVPqjHnDIoJc0bmhN9cBYJs9Ixk3k6aN54kRgv8QiOttoKOgDMZQbFdiPHHwNg4T_2ZjI=@innora.ai>
In-Reply-To: <20261126011505.85041-1-feng@innora.ai>
References: <20261126011505.85041-1-feng@innora.ai>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: 8107a3a39da30e0dd136858b0622dd43479299e5
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

Gentle ping on this patch, and on the related fix I sent the same day:

  [PATCH] staging: media: atomisp: don't free the current DVS 6-axis
  table on error
  https://lore.kernel.org/r/20261126013631.53654-1-feng@innora.ai

Please let me know if either of them needs changes.

Thanks,
Feng Ning


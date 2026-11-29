Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979435;
	b=cv3kEC+rvLzOpmHhD1Uccil4mEURb2gKl2aLRPcYP5rtYzc3Df5NQ5dOnRxVBoYHe7/b
	 /0Yfa5MS7L4WnpJPNVeE/Yjogvv6Qx6QzHFAoT5vX3nTz6ykRVg+QaSMezKnT8k2VJxMh
	 TRD6IQDIaREBoJd+r70NLGPuXE5/9NINX84AWj6uEXL3oeQ8h6UbJnOadg4/IKZC8ldF4
	 x6zTOZgPZ3xUVzalNt0YatPDUZl81AkHd80ZWQbd9+6YHh/oAlG2jt4cnD0+IscExn+lr
	 zbxnAkMNdHAIG+mM+bjsjpvIrHqfjkbUCCyK3Oc/DleUOiBAEcWNjUFJIvrV458ZvAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=12HSyjQ8kNgnDOmnzWuJEapznmWz9W4u27+aWOGucIs=;
	b=e2OMcBBCk7rvXwbW9IhB6ah/Nda+c87rAEWV2M4W+lxnOw4w+9FM0RuyFzucYF8qn+Z5
	 AhkitwRosf0YCDVEWN+gh1rZL58Tj24/q1NeIANPrsAT0BdLuPZu/A9kF5rF/MGb0Lew4
	 C1q1DXnNmQiFOwYJAjLG/AQvTZs+hRvmmr2sEAjrKk0esIUUt6N3hp+lKXVo4svcl6h23
	 CbJ0z/5KM5Qsv8sxp3aurs7DEghS+Hny+nkiOOxPpc13N3YPsyxYwc3w8SHdoKpAdEqna
	 sGFC8quV0Anqy6NtF5JdaWalzti5gM2eZYAroQrcJ3OIrxN1+MwjNtQNdqA9JRmh4jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeLDxrAH;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB21606A338
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 19:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB21606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeLDxrAH
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9496577d4c4so1119906685a.1
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 11:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795979434; x=1796584234; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=12HSyjQ8kNgnDOmnzWuJEapznmWz9W4u27+aWOGucIs=;
        b=KeLDxrAHczSPbcOnCotxVrRbuoiz6TaBDlTI6ot+JfJHiwa1cVYrkG/A1Ij3i3K8F8
         VS62F4PiA/b+T6i6/mCR+RxrziJVeGxvg76LvDAVuYrHk2QARlNytal/zMi4Tcx/4862
         VkTeA/T2ysp440MkMwsOcp+fHBVmtfz41fQ55GucR8YlAlH7bmU8DvDYzwn+pE5h3tiv
         q9XT18zuD74HDyIWRAY1s5uu6hPvG/UXI11UWx100Q8an0DN4zxnNd+RNJaNanrxS0UF
         Jfdnd4rHRsaBK09dmMIUGxwOtX0eRADNtp7bPojNRPqhhCexuFwRPvwyoQ6VcRSzomii
         tLcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795979434; x=1796584234;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12HSyjQ8kNgnDOmnzWuJEapznmWz9W4u27+aWOGucIs=;
        b=oHUOleYnOQiZDkWxVfHjeT1YWOmaLb2WmKj0cBnAJzPFBb+6TwRrY7KaMK1Tl+/MSG
         8aPV0fgtdX857DQy8oqGRy+P28mMoNOq4EyBTSRsafaXa2XM1QKxe/hV97Zs1BUem86e
         6/6keEyM82ziRGtGAxRMnP9QsIfanMbA5LCWcJaMBo6hgwSgpxTXlimLCY0jy+5B9juC
         Oj0iCMrpWINXjGZkstgV1S8XWkTGMJ4xS367k/fFmEx5EpXMiVeYehlB4/HVzFpTrLoF
         c9A/7i5dWfyx3mLjMopipfTHWPAhhPpXVf+2j04GmTIcXMpOso34uIYwxp0lriyS/4SM
         L8nw==
X-Forwarded-Encrypted: i=1; AL+hErGXLCCm7w3cx71UqNVCDzoXI2vHTgzgX33WCF8m/saliUc2kUwKBpkCy1T5cEFnSz6JDBFPBqv+1CsShTDp@lists.linux.dev
X-Gm-Message-State: APuU4Z8ImeP9XDMkLJilcUmT4l7QtKCDn/J+QRRlx675z9LMuleGj36m
	vzGWFZqw+Di8T3k7V6VPoaJuj8m4awE7ix+Eb0K12yMuFq9CemlCDWZk
X-Gm-Gg: AZFdTZdx5yo+mNfxRUJMYSnFNw14XIBk1YIY1Bzdt5H6tsKRL6tp5lNKcXtd9HhaTcg
	o7DX9n1dXvh/vfaIigZ11g/QqbgfdoJrubpxoEXJuYW7pCbCAgM+8/ZQ/c3sPjQceqspm5oKA0W
	Du80eHinJfF6Mwxtc1z6H0Ya4LfJ9eteAoFWXcR0kGZ2nDYJ92Uxg3GuMruLH6DV4XGrDhNcpec
	Hdv1eA/MM6sUfSncuwymLCi2R4e3lS5YHHuvM7qf8JHcMKirNkQ+5iCqOvwmx3Ln5UkNWMfE+bC
	DyzPs08Z84q94q58a5he1mAB6xYIARzuUgaSY8boKJr7jGzVI96u9wTl4M0Dgkc8aSfJI+e4hkP
	X7k4rfmzox3TE01ePgxKNfIwIK09yjEyCgO9AzzF9wFNaihYPMW+wr2ZjxTmnUWdDRoU+GEYJBv
	MagrXp6VWEWf5Bv74LDRBh4xLzoPqvEOUib5Hr0Z6pfxdOJdVIxcylj03Epdn+OqQYkLr9StE8O
	9XfOOsUzTdnO2P0b4hD0hGnQjxV69p/C1NNllw0ISbRKtGAsjaURIPVOVYW6enlyGfwYHJc0qhd
	EkGJuv97Y1uRGappTyt/2ZOZcim+x3yaCjORZFJrj5JhC5Q34LJDeb4VgEwF+HH7Ve+HRTO27op
	1lYXKk01NzP68Dpy9+2OJrw==
X-Received: by 2002:a05:620a:1727:b0:949:8109:67e7 with SMTP id af79cd13be357-949b3815a51mr5705896285a.36.1795979433953;
        Sun, 29 Nov 2026 11:10:33 -0800 (PST)
Received: from runnervm3lb7s.1twmjawpi4yejnswvcxnlxfa3a.cx.internal.cloudapp.net ([68.154.54.97])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3c2abesm2349638685a.26.2026.11.29.11.10.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:10:33 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Vaibhav Agarwal <vaibhav.sr@gmail.com>,
 Mark Greer <mgreer@animalcreek.com>, Johan Hovold <johan@kernel.org>,
 Alex Elder <elder@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] staging: greybus: audio: bound sscanf() string widths to
 NAME_SIZE
Date: Sun, 29 Nov 2026 19:10:33 +0000
Message-Id: <179597943322.2192.3402077950481261767@gmail.com>
In-Reply-To:
 <20261128-b4-greybus-audio-sscanf-bounds-v1-1-0477ec86d253@gmail.com>
References:
 <20261128-b4-greybus-audio-sscanf-bounds-v1-1-0477ec86d253@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi all,

Sorry for the noise (and for the earlier HTML reply that bounced from the
lists). I missed Greg's policy on AI-assisted patches in drivers/staging/
without hardware testing, so I am withdrawing this patch.

Mitsuhiro

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752354;
	b=mnDcwJgxzAy643/hpp729tLBWGoNjm/n6Kcyv3ryFyiun0JiALROW9kPElEzvJAeTyoA
	 RzjMCpanviqT2PfbUDvmEaMgGY5NYoUGmSUmMMUXJLX4rAOH71SGBC++rFxhJSv6G6V4R
	 /vD5173/8G4x2sjMlVbpT8Nw5cUgwzp0Ag2mAeDWApwpw+choBpjLzZXt7UZR2zUfSPAN
	 UjGrlnQ5B69VdOk6k10EIWV2VsOPrHGZ/CRnftQdee1/XRowfV0HPDjA9sqYi2l0pJrhW
	 Zfvi5oj0AnPOc8RxNaY1tYIUK0H4hGOKrdo+KibnjOb2H2ExZd2Dl1F7GHTwNBi6FRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752354;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=ieo0omg03IVOESWlrUHEOD/HNEentW9jS9S43mZFlBA=;
	b=glq9RfFoNrcCY3HwyOLh4ZhUbrzr/PfDRgVz270t4hPXyFcH6QwfSk4koR7W/ygopibd
	 KUKXHA/n7Rkk+FWI/jAutNuAYHUKaHMtxtrgsuQU/A9yK1etYelI9xhPHqG/gSCdpwHQD
	 Zf20nYeMjpf267+pAqYmHEBdFAuZNnzsReKtCx2kZPopbX7511dNjmBbyIPBrBrEmMxf4
	 kPzJK/65Vq6NbuxWRPY1UdxOnx6ySSPJLVOR3LjD9Y0U3LWQxGTBZx3LIH4p9DC8yXYL8
	 +8TDfw7w7T7wi1/3Wu/3V0hM0Wy7+1jlaX2A3t2JWu1ScYqd+memqMbwtvY5JN2vs4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=marvin24@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=uCJicWRj;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFC6606A31F
	for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 21:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=marvin24@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=uCJicWRj
DKIM2-Signature:  i=1; m=1; t=1798752351;
 mf=PG1hcnZpbjI0QGdteC5kZT4=;
 rt=PGxpbnV4LXN0YWdpbmdAbGlzdHMubGludXguZGV2Pg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:X73j8ajhUD8J/ecbMSYNT30+SyNd
   jHY7nrWMN/kINIgfaZiDXJGTND6gpOQVr64SKNEYzlocZu7WTk4KjMM/e+vPAC6wAuf2LIzi+4W
   Kt5FxhwbLSx+6EwzcsQe1eCrJh0Fr5hZTIiKO5XTri8DNZGi9KfHXwj6FaP9jCEwS8lzcc0ZxWK
   6VafmnQ0nVo8uPz8C/5l35TzCXo3jQgW5ofG50jaxZnULx+LZkqo+S8B9Os4Tc6itKwQ3OncyKH
   eJfZA4Y+I9XlbLMNQGE/vDFRSYT0H++MIlBCE2PKk37BiZKqxQChxq1o5xrxuUV2FxpHoHX9Kqd
   ab7EaWk2VLqtAw==;
Message-Instance:  m=1;
 h=sha256:
   mPBwVMfyt711A//xv0xSNpYQfDsZi8Pe6NlRYyR4QXs=:
   ieo0omg03IVOESWlrUHEOD/HNEentW9jS9S43mZFlBA=,
  sha512:
   m8v52hE+Ta7CCxlW1PBguYJkMX1agx3CbBxJKJbZwFThFYmk7SFAUmAepcuGjOKv2DW4o0GvcOoutlBwuCR3Jw==:
   IMwHVk6IWdN5kps0buVTBXVDBMkiNi2RN0Y6CbKtAG13D2/0KIIYmyh4kDrE7qZb1xFdVGedwaQc4NK3PqZ1+g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798752348; x=1799357148; i=marvin24@gmx.de;
	bh=ieo0omg03IVOESWlrUHEOD/HNEentW9jS9S43mZFlBA=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=uCJicWRjlZzvOPce1vOm7dr5qjuRAMLM3fwzzoE0Zt7oeHZYmasX9r204d98riig
	 5X7dxpcBZdpCif+v6yFYahuBOReuBpJep37dRRcfY4JnQWQtUGRXsD2BeputB/tnd
	 0MLa22TtJAgoTTIl+BvY7BC4XdpxKuX/PJKEVNr5cxKH0oVfu2FY5GjXULHfTVXkc
	 l5Fl3Uz3jE6m7SFC2tleHNNbcmcwV2LXLFHB0C7bb0djjOpbNDv1ZSs8iYJBBN3Jq
	 +aMBb7UEDpu75K8+4DpzzpiQItYNzDkmd/iCBSCeYM4Oa2jSWzrmD5YYnSsTIANlY
	 Ie/elbTVRjWD8ARJ7A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MI5UN-1xUrjI3Sn1-004Oz4; Thu, 31
 Dec 2026 22:25:47 +0100
Date: Thu, 31 Dec 2026 22:25:47 +0100 (CET)
From: Marc Dietrich <marvin24@gmx.de>
To: Akshat Tiwari <tiwariakshat578@gmail.com>
cc: linux-tegra@vger.kernel.org, gregkh@linuxfoundation.org, 
    linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: nvec: balance I2C slave clock and IRQ
 teardown
In-Reply-To: <CAMXf-7=q1ekbuY4Su1K5um1Fwqqjuenhx-dG1=xyBeQKNjJFCg@mail.gmail.com>
Message-ID: <036e04c0-76a7-8268-591e-5be6c6aee758@gmx.de>
References: <CAMXf-7=q1ekbuY4Su1K5um1Fwqqjuenhx-dG1=xyBeQKNjJFCg@mail.gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
X-Provags-ID: V03:K1:sTWoz8r8Oo6MgBpbF4MQJFe776M9fjV4V4g+ujxipUraVHNhYmb
 OALkDLNLTYlTEcZVXD/AENBcyXgRVD6w8DhNVcuwoUpn04CMEYIQLAeNzgdFzSnJZRZlCkn
 SSaaWTn1sP7UVKSa8ChDOgVL4fr2lAXNfP615t3jqPj82t+7jTmZNndjwHeNnGkeZH30Xyr
 lBL7Pn6L6UpmFGUhgG3JA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ogTLcHjO7Go=;l+56btWsFS0abEvMyDn3U8DJCdj
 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
 TLlB4EevK+KIExWLbH2++0owxgPQR6QXw
Content-Transfer-Encoding: quoted-printable

Hi Akshst,

thanks for your patch, however I cannot test this neither, because the=20
machine does not supend/resume at all. We need atomic transfers first
(see ToDo). That said, I plan to remove this driver from staging soon and=
=20
replace it with a regular i2c target driver (already in review) and mfd=20
device, which works already locally on my machine.
So not really worth the effort to add more functionallity.

Best wishes,
Marc

On Thu, 31 Dec 2026, Akshat Tiwari wrote:

> Hi,
>
> Please find attached my patch for the NVIDIA NVEC driver.
>
> The patch improves I2C slave clock and IRQ handling during
> initialization, suspend, resume, and device removal. It also handles
> pending write operations and cleans up queued messages during
> shutdown.
>
> The patch is also available on my GitHub fork:
>
> https://github.com/akshatsmokesweed/linux/tree/nvec-remove-teardown
>
> The branch is based on upstream commit:
> f69035c81d74357401522b7e4275fa6d7f482a85
>
> Signed-off-by: Akshat Tiwari tiwariakshat578@gmail.com
>
> Regards,
> Akshat Tiwari
>

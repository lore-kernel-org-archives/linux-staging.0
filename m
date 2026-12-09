Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831178;
	b=fQ5BTW9QG+9ptPWb6x2E7cIWvwCZTaDqB1T4IuqXC8HsqoJvBCyFP/han6VX5aWBYh3X
	 ugxFfq5IfaYsoF/Mz/vKutVN4NvevqvcIi1G78wWvdrHEcKsLL7cuPKSXSMbVuaQgfNwW
	 HF7a5ZTryFScYZPzSt9f+5C2omvQ3DU1SbXUF/sz5zcmKTpoigydZfIJqSgycxzw2WW3w
	 +yxpTqmHMwPoYJ63MWvaPbuKiW2ApzV6lE8oFlOKjD410mUouEtFOetgmemx67J6CNQU7
	 OFXRvKbkfpF9SrAAbQSfFCfa+G31rDDP+VF8B9od6rzGc4pGHcf7tmyD1dZI/w74zhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+9uh584eFbGqxj77Wi0hQfjLxUavO9l4ThnivP6CFTI=;
	b=HA9K9Sc3FswqnZy7a3EQo3pkpXV77NbDQeYl2hhaXgYFYZXov949cSDCggaa2t3ORbuS
	 IlREXcTIRFVe8JhWhLIeOzD2rGqpwEsHFBmR7xJF8PksgKBEzeoW//SjBQV+x/C6TFfvT
	 iumnlA8VLKCxNaOx9Ax3y2y330zjeteFoGzt7huABmupx2JXQhUnouJ2YLHtm9pIDr6hy
	 coZRxxOCqZ+UIic0SD4vQNPuTHfz0TJ4EMaDyaUQ0LXTXPrwV5dcijNjei8EEQkmLcnJ2
	 lUGsjBPEkXyjqHMqA2r7El/jG+eDB2D62TEcsDlnjF9zfc73OagsNzIb6APXl0LNe/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4I5HYxY;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F35606A32F
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 15:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F35606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4I5HYxY
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2057205c88.1
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 07:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831177; x=1797435977; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9uh584eFbGqxj77Wi0hQfjLxUavO9l4ThnivP6CFTI=;
        b=h4I5HYxYdYV9Nuaf2fo/zrigBjAoiRQkI3z5C2zTsJI24l54tJ9LuPLk2W9RvRsmBE
         8wfAQfb/YJv/VkyiVEgTtEHAb/p0NylyT1zJVo0z09SDPk8d4fw3wtugJBisyLOLH/3o
         N4ZEkR6znIHZ9WrbA1Q54bzbVMIi1k+M8fnlnbyW4wttnYIy2AbX6Wd2waBFnlhljmAM
         tM6yBtHwGCPrpMQsCrqQhSYX1/x7fnlppXjzXzkIQzIpLiwsGjMWH5IYFHqGtQwU5qaG
         2ptrS2+3CWcmYrnrn9ge6tHQXxTumoFOCXSvnLXJf/vb6XP3Dz7Z4L1UnMI7lC4tZaVy
         qK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831177; x=1797435977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9uh584eFbGqxj77Wi0hQfjLxUavO9l4ThnivP6CFTI=;
        b=BCPsVWLjKXRqZDJIlxjYpH4X1alTu4o9zpUqw2JBhvnjdYg0v4yBp1Yd/CXjzoZd73
         If3U+qcAu7QvMPiGyaux8s1zcYhOvJNst/QpCxmUWxoDkiOX1wiqv0kOSBj1pHklO71P
         JzdtvmrdKlnVXXbsYapnHygSdOV9VquIdIz1WnJqyEeWEqZK/syZ9dyevbe/a7SiMi6K
         LmL4z3SO46Z47Blong+t7IA6fZ24P79qi2iXQVtI8BPwUjwpCulppL++Crf6Luph5X+V
         dOBRDIns8Y1Iz0JU6VIAonS0PTApVEHJAby4tAaTBpP+aRmk2bPuv8yYMocGzV27Y9KT
         qI2A==
X-Gm-Message-State: APuU4Z+3qPSjVTcHsYGI/Is7vbGCUiRIZqhzok9PHSSJMLudNoCULhb6
	vSzyFlm9vQsHdCENnXEm79Zz69APrPpr3PuZgBJ0hpfdPOQeU3yHtgFU
X-Gm-Gg: AZFdTZeGqFbrQhiEJ27dgWfK8+i+mFxLlWZvCcZFsTFtqHgZrY7iCgdedhiQclGxPxP
	2phszRcT4g2v2QCOGiY/25Rf6EX9gsszs/GbUoDa/FHLb++x6OMnuGcU6KXf9rVEArEFXfJWti9
	Y7icggM0etj58q29USP8n/Ozw9HItwmmfV5zbDMvsEfDZGqTzS5wYqKNhIzqyEFfDNgzJcbcMtY
	8w917OiKF9X3JhC/hltjDB4LQLA3tCiH0i6Utq1xiJmAg2537YbALKraEFlcqzWFjBDfriqIyRd
	mpZ+QiNK4wVibg7qqhcNKoNUMqEQ92flqqxAEmql3yBdysfP2WhVJGQI3pzc5o27leiWUkoJzZ2
	uzYY4m+k6dnxhByI6fwfyT+chHQV48vTQEWxWxbAEvWOxFsao/ioLFtlvvJ0a9hogH7C3gFnTyz
	qwFDLUWp4bwpOnTMFFugSQx9jbewHavmOHcHl4kC7S2NlkYadg5IWI856AFVZLa4TEGKTFBhry7
	B37FfQxCF/rVjpb0IQsGWSzXGgkTCK4jESm+a2Amf0l0boIanWwv/SLiLYh3Tcp2I9xlFSp1rVD
	1Mymup+N4W/rIUCJS81lkuDYS85Pl1/LVryGnkYAj0wjemsCuQ==
X-Received: by 2002:a05:7022:2585:b0:1b5:a525:aee5 with SMTP id a92af1059eb24-1b5fe8de602mr3496251c88.36.1796831176910;
        Wed, 09 Dec 2026 07:46:16 -0800 (PST)
Received: from Error.localdomain ([157.49.177.210])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm8785221c88.12.2026.12.09.07.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:46:16 -0800 (PST)
From: Adarsh Chaudhary <adarshchahal5998@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Akito Nakano <kero.io.frog@gmail.com>
Cc: linux-staging@lists.linux.dev,
	Adarsh Chaudhary <adarshchahal5998@gmail.com>
Subject: Re: [PATCH] staging: axis-fifo: flush the whole packet on RX read errors
Date: Wed,  9 Dec 2026 15:46:10 +0000
Message-ID: <20261209154610.33084-1-adarshchahal5998@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026112903-diffusion-babied-69aa@gregkh>
References: <2026112903-diffusion-babied-69aa@gregkh>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Nov 29, 2026 at 02:52:40PM +0100, Greg KH wrote:
> I don't think anything is "left" to be done with it now, so I think it
> can be moved out unless someone else has any issues?

Hi Greg, Akito,

While reviewing drivers/staging/axis-fifo/axis-fifo.c against AMD/Xilinx
PG080 (v4.3), a few items stood out that may be worth checking before
moving the driver out of staging:

1. Error interrupts don't reset TX/RX logic (PG080 Table 5):
   PG080 states that TPOE (bit 28), RPUE (bit 29), RPORE (bit 30), and
   RPURE (bit 31) require a TX or RX logic reset (TDFR/RDFR) to recover.
   axis_fifo_irq() currently only logs dev_err() and clears ISR.

2. ISR clear & IRQ_NONE (PG080 p. 19):
   axis_fifo_irq() writes XLLF_INT_CLEAR_ALL (0xFFFFFFFF) instead of
   clearing only the read/handled bits (intr or isr), which could clear
   an interrupt arriving between reading and clearing ISR. It also
   returns IRQ_HANDLED when intr == 0 instead of IRQ_NONE.

3. Missing bounds and mode checks (PG080 pp. 17-18, 26, 28):
   In axis_fifo_write(), `fifo->tx_fifo_depth - 4` (from PG080's
   Store-and-Forward limit on p. 26) wraps around as an unsigned int if
   a DT sets tx-fifo-depth < 4. Also, axis_fifo_parse_dt() doesn't reject
   the unsupported Cut-Through (p. 28) or AXI4 data interface (pp. 17-18)
   modes documented in axis-fifo.txt.

(I don't have the Xilinx hardware to test these at runtime, so flagging
them here in case any are relevant before moving to drivers/misc/.)

Thanks,
Adarsh

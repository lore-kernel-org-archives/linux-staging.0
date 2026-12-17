Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513154;
	b=Y0dH4FvWNYF3Ezg8RSSjAgdRW90dZb5Eg4AGJrmspci9OHH12f0eXpyWOxaxJ2nHvsza
	 6y7lil1p/Mufpr8xdAOcTrR6PI91u4uW8rmfQUKbAFfIQAJ9PMMoslkSN0xtV9+DAhPDG
	 CH7nUlQGuJ1HU7Q0Gsg3iN/vhx2Z2betig+F6WvLLRwIUlb/zordnfsk09XgQxc9HDAKY
	 ytcQFIn5lewdf+CdqzMjcY/vUW5bwYYLThgoqHJud9hZFJjXs1Fs4FgpCoeTfXSjnN4CH
	 720DKqRh+4BbJUKU2ZzuDqZbnznLTmSTUu2j+pJIb9BOoFeXaZB0c5gL2p34kJe2+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dGhHAuJS1Z+RXZT4HiLO22KjddW4bk1nbhpivEM1sZU=;
	b=PERGNWaRRrYbXIEgxccELiNYA2ZvlMx/YdKtoFhxFUVH138g6ER7haw+a4PwZ0CgIgdb
	 ustfm3+idu4TdU0VuurMw+kKI9HJBEDIxtbsCjVVN+g73PZ54o2UtEp55L8Y/9p0Xh/G/
	 67xh36/6eQPApzJqH2QG7Pz97pyXHPc+Ejh1XiivYOr3OrIiGUk3jmumPWAS1L7Ek90q7
	 4Z5JNkLyPlxd6t4n5qZyhyXjBDae9c0Ab8m89W82G8EHRvo6qxSjT2ACUN0RONn6dbToh
	 9FO0zj18GAHlFV3MHvkDxRp9+lCJAvv4pTmAsEgSGpVf+uvY9+oKrf5nCJob+EcY7Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYtvzvHL;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B74D606A333
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 13:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B74D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYtvzvHL
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f52b18e6d0so3763175ad.0
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 05:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513154; x=1798117954; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGhHAuJS1Z+RXZT4HiLO22KjddW4bk1nbhpivEM1sZU=;
        b=SYtvzvHLwTHAaKwaKOZYZCqFz+zbxVC4VwzPuUkjUMkc14Mhglohxwr8R1ygnxnISv
         64U2sT0fo27Go2cjaB+9qp99+J7enY9hVnBY0QKF6z87FOFUw8jOgBGpo3AG5+9fSEvq
         FNDZm1DG1mFsOXoP9+w8bLRZoLlDfmGHHQCR3LRizYKq2iY0pULl38Qly+EcegDs9ZGe
         23/Hn+DQ+mQ0VwFPotyMCNpu6Ld2yEVSuGEyS/z5IbBE46xq55yPW/2dfDbLFVJSw7jN
         OJL35JMF98oKPZ2Vxq0yRTfmx4OoA0f7p8PIyYYKWqVjTzHmxhMSrYuMgWo75hgrAWIY
         aVHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513154; x=1798117954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGhHAuJS1Z+RXZT4HiLO22KjddW4bk1nbhpivEM1sZU=;
        b=lik2oJY1anREUcKKe+BbeP9bZ9LRyqNua4g2yFpOAbZP1s+iEq9L/KB7WL0F2mG1bm
         Vf3T1NhoClq+UUM02kf0KrcvmfK/Thdbwb7Ztrgr3z/grnGcVCAm2ZLLO07YDcZZGu2k
         uqrE5GXClyAmUUlYDWcgey7q5cp3L0EccAEzlSnfCwPnjhlgCnrRJRojj9Qv80nDhX4C
         rpOswTWe3MhNLQf1d1RkbwvRJhLGPZ4ttK1Ps1/v6uZG+kBXknM4NvV1Y44H9mCGNuDC
         iO7VWN1bgdAtOdFHwqSP7NdbOcxZshQT97WH7rXgaWJZM2D86rv2Xn8oB3KkSk0bWicY
         FKSg==
X-Forwarded-Encrypted: i=1; AL+hErFNMowfJK5WHzUkdPSMoLnF703aWHdlUoZlJSWQFO/rzv6KL6yTUBv9uFF6TX3vWL4gBhiCztnYZRQmLuC+@lists.linux.dev
X-Gm-Message-State: AB4q+uEVj71HLTLE227jUb1Nm6Q3TepClu4ymzprN6qfOlt7gy+BXcSs
	+oZckeZXfUiSJiD/exBvEp4jVQWhKuQcMdIT/0qqEG/zIBdj9i2Dno1Z
X-Gm-Gg: AZFdTZeHJuJTOOcsclliMt21reMTVJIG03+OEpDnuB35xkVqFVH6jYjg4S2E5l6I64K
	kvY35js6cF56EfS/2M2GI9KFY+nsNCHA75X8roWJjt+yoFYHsueg59f+z6ATXj8/H1XiMpwgvy1
	uzxRvLTCuIHpTeMhd1PzCHQ5jTRIYv0qUn3H1mD4phBxEQdQeV2pYqvSK2BAChft6JyDPB3oDJ3
	lLetQwXBblhz4+Y+p+0FHLwQwf+Gx2Xpt3jnaWrsYRmntYeOK4BkN19GHx8HUw3BMYsmuw3M+Xp
	7VTPLQMA8UOZTjYT3msYJscn8qzMn417XCzlnZXzjMXZq4A5BeuYcfrS5qx0OO0xRVzgIqEKDYF
	Q7o+7V7aTlfA7IvI8In0RCoIKhnZQx8Tk1vhng9pb1DHGYkhTZUGiW2hCkeqMf8NB1AvBKCQ0ie
	+QkLIRSVV/jwIURUmm63JIUUmEuV6wZ5FDzXEU6GUgx1dMabq/jAwFSGuB97JfMLKaG4GWMbH/G
	YHtwy/qm/8PXFuXxSELj51rC/siWfuyswLLeUM8Aq7jq0S2Xexfbln+HBh8dGaPZT+8DkjulLlT
	76AYT9T7FEwm8pHHtleLSGCpEJn2VU6Wx9rTb00St2VHwN1tjC930leo7NTCBxizl5uxDc1BSA=
	=
X-Received: by 2002:a17:903:19ce:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f54905eea1mr18073665ad.42.1797513153581;
        Thu, 17 Dec 2026 05:12:33 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.141])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm16517225ad.54.2026.12.17.05.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:12:33 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: set color offsets on the requested var in check_var
Date: Thu, 17 Dec 2026 13:12:27 +0000
Message-ID: <20261217131227.45764-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217131119.45654-1-prpatra1782@gmail.com>
References: <20261217131119.45654-1-prpatra1782@gmail.com>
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

Sorry, this patch was sent twice by mistake. Both copies are identical;
please ignore this one. The original is:
https://lore.kernel.org/linux-staging/20261217123033.45259-1-prpatra1782@gmail.com/

Thanks,
Prapti

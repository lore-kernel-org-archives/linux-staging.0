Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462350;
	b=GCMIq1qigWqIGM0gPmwup2WMI2zL1ajaLq+v5CuFD2dVrCVrqK0Q2QZFUDTJzIlJ7Th2
	 b1SGYKiQa2bf3CfCPOQflbuR890V+RGHvTzl6S8jPd9mtP8GL0+e6nUDUshaOq3xSyZ87
	 FIdTnMAlgUjuTERec1jNfRdxy72U/1vSXfCTZ0m21OEv49gpxS6b+rILjuT5b9uDuq/vY
	 9Vw+Ko0bu2/6hCylVPU26WpQDo7jUDnDvYbJJDxBAaqGSDgaH6LEXK/1ZA+6A1miBgDH8
	 DLzVJgpmPeAL8Jow9cvffx7LWkFMshuKeLJ6oiWmHtDo0G66xgR55358lqxuqiu/5lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ahp8ZfeuBvTupN2GQIGyUl+i8wESidfHfe1O+69K+18=;
	b=WFUnUz67B0rGFEzxFZLjhZ5v5e+bDkAoJVEVESOleWZFEmyfwalCa9j7oti7RRnDcGtM
	 bqaT2f7GMuJvohG8sCoXOJHxFT/6/5o+K+Ac2emswcpsG/YxPc0zl4frqfvddIjZ6NUBj
	 DDFKxrmEeHNGZsnSgc2QPQcEfmxpFm2fr3jlPF80yR5egSR5nF67KGLiv6s5MD9HJZJsf
	 1GBUSaLZrhQrzYrOM5Xi0IDwJZQk9G9I5ONz0ntyYX3vOSVr6LLKlbglrZM0+b128vUX9
	 wHvZm2Vulzf/hmFOZBQKwDzJQNaiyg/3ScBeJGvXqRUK9JaQH1/8jCJbjdREtqC75nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQ9daem4;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F863606A330
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 09:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F863606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQ9daem4
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so160193eec.1
        for <linux-staging@lists.linux.dev>; Sat, 05 Dec 2026 01:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462348; x=1797067148; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ahp8ZfeuBvTupN2GQIGyUl+i8wESidfHfe1O+69K+18=;
        b=aQ9daem4TLwFZhkgq2Z1c2knc0qHrh0/6DZMCZGQAd6u0jUtkUP6lR6Je3gSba2SPx
         ulw9mknTNHeYhcCQvudd3LQAXztCRYD8bQzhLUFnxSa/uWV9mX3pr//p5LEpDXUwT/5x
         AGGQVXBLWsF/JQt7YQrZf7MQWGQdo0d8sDKDDlARfIcHex1Qj44x5e9RTuWu6pWLzFaX
         v21Sqg3g8I77HB/H1dw/lpIRup7v7fyOSmzokpZYGeHd3+qTpAPNTplwnqOqqY0HTA7H
         LjF19beD5Aki2zita3N9L+mootMHLk5EgSH+Zb0cfZEPPV/S4XpRZHpG9DKCgecdkcZy
         UCcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462348; x=1797067148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ahp8ZfeuBvTupN2GQIGyUl+i8wESidfHfe1O+69K+18=;
        b=1z/JRRLX9GIGmxWjKVYaq5VzBrJtG8Om9U9f9BxaepsuX/RTC2gzIvGqc6rQdEX86Y
         r8RUudd2gd87qfnAztiIqDLsraMRi3b1Uc792HhMnZ6cOYkOjw7FFZqSx1RUvkgOM36t
         ThU558rsTs/IK12JiJuSrIWK6C5HFefzBv0vOW3YRLWlld9khrzlB/CxpkKBwDQuLYgA
         3kF7Ysq8GFwOrsftcPOI9+BeHoHXDq4YQ+KCUJ71+aS0TKooB12qHwmoIxGXcqMzolVD
         VPXf1MTrDS1cUuqgyBRJuYcyUVONhcOimrZIKxiiI01JBLpvLTcoSqB5JMB3TdwLjr77
         s0FA==
X-Forwarded-Encrypted: i=1; AL+hErHEkkdygYVvD1XXr//l1NCojddI9hRcU/zaAM5N+Y9NEwEL3j6CNT1dNquNFWDNhRlSffK/yB6KOdprP9lX@lists.linux.dev
X-Gm-Message-State: AB4q+uEi2lvAEN5Tha3eYYgl1Ue7J8oUgZ9xZO/caP2nPyW5a5NP7f+b
	nwdEWMX4OXpDDblarEzFFtJW5Id/j2mOaZ2bAT8tWgBZS+m75g82MGospiDkWOCYap5dFw==
X-Gm-Gg: AZFdTZc2atjij4CtlZkmtCVjrRYD0BjTtk1cNaaeeWbkry7gwZbZt9iL3TccrjIJzY5
	NgXZRqSkPfnwjgXuINJUPJjgRFLdBuxqoVjeZ6RYfTYzn9rHZE5RLejj2vmfJP6BKlRERlpi9nD
	ZQD9nQaMdNXTzI5BE2EAAzNuJY1moZF4oUbE0trwPQAzuDMJaAauHjR5vujeOSoPo3cKlNTNeMr
	WOWVCYGQEkb7V+Mnymq0n6g8JTjBSnlkzTrbdFTo8rD4mpvCnsHWm/l1z2nOUlc1i9YvFBuPODb
	liXLBT3kur3iFcDWTZMRurlvyjEHF7ZyIUeab5PUGe77Qrw3AmfbCODt/b6j8eobOjzzyEeQINh
	wXei5SHocW0F9pel+heLz2kmmlqXDpOZEg/fF4yX08ytplGTlenQCfALoR14xmesNuLZ7IqWHkP
	wAwQSSu2HpzyV120z5tJaogdRfHGTNuXqgRCotJRWEW8se4Q3r8KX+E/FrWHLOWEfRtRfXnETi2
	+z9aDuSu1EEHrqhYDB7DTtjBiBLi8vzBqRsZh4fddohq1J9b39eGnUp4oJVUAqv66zheaftNfEq
	gvtLx5W2X7pLATGYJz3SwpPT2tuIh2o6hv7ElGmnEz5tvGa2XqfzqMyHFcyjZQj7D8VhfCd4zck
	QP5EmW6McVAZ5e06ttIi+ckoa+0a9em8pCjp3atpJHwJXzOsLrt0sMH36VZKksscDz7GaGR4Ugs
	bKfDw1QmnvKfcCsj/WGrt/3CG7TTeLI4hOE256OFjdn8aUu+qxuFldG2MlOl3hHpQ=
X-Received: by 2002:a05:7300:6789:b0:386:b826:3f9 with SMTP id 5a478bee46e88-387520e2571mr5029496eec.7.1796462347954;
        Sat, 05 Dec 2026 01:19:07 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm16795178eec.13.2026.12.05.01.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:19:07 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v2 0/7] staging: iio: impedance-analyzer: ad5933: buffer and sysfs fixes
Date: Sat,  5 Dec 2026 14:48:56 +0530
Message-ID: <20261205091856.59696-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

On Sat, Dec 05, 2026 at 12:57:20PM +0530, Punnay Sharma wrote:
> Four bug fixes for ad5933, plus three small patches from Andy's review
> of v1.

All seven apply in order to iio/testing, and checkpatch --strict and a
W=1 build are clean after each patch.

I checked the numbers in the commit messages: 32b5eecab0f2 did turn
(1 << 0) into test_bit(1, ...), 30000 Hz at a 500 kHz MCLK wraps to
about 14375 Hz, 15625 Hz gives exactly 2^24, and the 3.2 MHz and
320 kHz thresholds match the code formula. Restoring the settings on
any error in patch 5 is fine, since ad5933_i2c_write() only returns 0
or a negative error.

One nit on patch 7, which Jonathan can fix up or ignore: the two

	val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, AD5933_SETTLING_MUL_4X) |

lines are 91 columns, and IIO prefers 80 where it stays readable.

For the series:

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>

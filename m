Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455666;
	b=XTcEHqCsN0Fp1Xp3CM4oTN5h63fueGivRFwKn5h5SRH8u9bBu9eJhl20D/4gGVCqAQjQ
	 9sGbHWOj8IGQAacfMHrL9w6sKmjJyxPHJ/wjgOZwAkzm3Q26fU9z7mvoRYojTmb7hGykH
	 CskGx+kmHYLwvL3R/4anbTHM4W74Itokvxo5mQf98o2Oja2eJpVjpGSoepIKTKI84jAzg
	 V6fmxhjsN0mWZGGPFcapBJhHh9aqJ8t7XIHCz41f4rQnxpV5XoDFiDyPBBb3Aayt9e9W0
	 V7dkVl2FJKFxJplcJqE4wuv2FkhNzZfITrdFxaxXi2cSK1L6fLm7CDL3IFXdDqn+SJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Es6ge3osrE+1CZxeL9+Am9zxL0DsfzYWUF2hYI4wkEI=;
	b=h6GP7p45as6ZhTGywFBV6ZctdKvljGIlhm8RJkMeS4Kv7fgw/g5qhAaTv91cPmynYFdC
	 htwT+1mVJ/wiOE8eJTaPCgUsTf5mT6wW2xiLx55Jt+oj8zFwEov/BJVPJWb5cNsT8VIuZ
	 J3x0cpysz+Yiz354c6pfpPSIH5IdiaNvmnwx7LKNVgWz8xC/wKgDWEALxlfoYzEEogQQw
	 P5XzKqfYahIkD9+OanRzNmO1UWP3rEbEwotLzEzuOdJdVoWRqlc2bzde4fIaybAQgYikf
	 cI3oJGVimxELuvXK609ntRI37dcvTBhwvkP9rGh9i83BJ6fKqSA4hwu6P80sHoLPIAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txmlVvD9;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64BF606A322
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 07:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txmlVvD9
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so2384391eec.0
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 23:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455665; x=1797060465; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Es6ge3osrE+1CZxeL9+Am9zxL0DsfzYWUF2hYI4wkEI=;
        b=txmlVvD95YMr1fY72suWFOPLCxCXyQBO0YmpU3esuppMvemD+cyYbwwqJbqLhnis49
         k22g1d7czvTMqsvVKhP3UvZM/XHRYoTDcfCmbimmygBaGBjXR2bVoQ8OeJ+3CUpFKamT
         yddZihJr2F9hvvVeX6thTZe/c41Yk7dfUgtMvvlZcvi0GJJYd7S9dm44ObOH8zpJh8o8
         tl4vdbZdvKyzWRhyIX+BWr1vDB/Up01UxmPyY4TWyFvAHfneaglsjZZibJ2BCTMk/kDT
         J+3HuU60b/zoe1jpkeaLcjqh/udniY7gqCHINdxL0ujSO25yAWsyZySVPV3LNziP6uYs
         QmGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455665; x=1797060465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Es6ge3osrE+1CZxeL9+Am9zxL0DsfzYWUF2hYI4wkEI=;
        b=B+9Go/X1oOYYPKt5rgmgJRHF/xys0z6Z8SwfSJIac6JjVGz8eIRXC+hsze+d+bfr8d
         LBvvvUUoNdC5DubpFbbIfq6yYDfyVlezwSZRjt3Cxv6iPA/m4BAe6TnDuMUrWopoffME
         evcBeRVZyOrDYpv2exztXGm8yBn4WGRVFedYyq2YRvslr+E5JJRggPI/2gMNCeOh0EWT
         ISSkxujM3+n/OBENW63oWffYY1+5Di0jzyD7f4y7TrOvTuses8JbSRN8uYd4nBY576aQ
         Sih2SCvgbtwGdl3Y9kqeWEcjjqg2YDOc1Zi2YPiGGHx3VsH2/T4i+nFpgK5pApgWsCVv
         jYdQ==
X-Forwarded-Encrypted: i=1; AL+hErEiP5ZzhSKbuPutTuV87p7uzYTcP0V11xL+dHuuFsuqL1IsiaD3fUgqcNv66CaR+n3/Fax735ziyA7AYMBK@lists.linux.dev
X-Gm-Message-State: AB4q+uGn2mA0xScg35pvBS8pzgRllmZ0EwLlUHOkDYube25vbtAtYdex
	35z54mV5xiN7bVxC3ejo7nLHOBRmdEnIlBUNORRc9gvpIGbG9IdOPt3J
X-Gm-Gg: AZFdTZcEOCO7tyvYNBJ1euYkRV9LX46yjgTjcyhKk1Apvs+bPtx11Em7v9fN7lTDHzf
	+V2ftXFy2QhFpXFjIQBi+nFdOUE1BK6nS+AC2+L3suUu0HHb6DkM8ocJjF3QXSn1fQLeuapKhA5
	v6ZtudjMKJ59UEFN9bGS8eAOI8KxRuYDG5g04ddQG7orQa2tsFu3tnkwV5n4Jp5oh685Elgsm9s
	AHA2Py3/0PQdF4CBHFzpOXZ4tfUNkOGkAHWQ5KvrEGh5Cy5T8elMnc1Wp1lg4RihK0yQAgJaSMe
	3+CTyEHiCaIJfOW2n3I63Li3lok5R916gdSpgsDL/Y5oGQW9HrsQEBt4pMHfV3ZSfDrdXfvlFdL
	EnA9rx1nOqq5QDmLiS7l8EyzoyDIJ0fnXZyfegBc/DzBiPXGnFXn3MxuP6yKdhG70wgMEk5P6IJ
	BTLa6k9FacjTN1sdKkKiDs1pCzh3QkapPhO86R993TqGnChiZGW12KlMQbIul0aUQKi7e7TJM0Y
	MR7XKES6cE+XbxyfVDIAD7QlfJCjox3eQhXDRJVsuC2Gvay/s4F8dvs7VZtZ/gfTwERBWqTVDTV
	rHrT2S+1DxYH/2rt7hMjbIfnfNpANfe1BpewuteX7sdvoOhpJ1A48xDimCi5XuD9hrbBnSU=
X-Received: by 2002:a05:7301:5156:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-387520ee706mr4579124eec.6.1796455665009;
        Fri, 04 Dec 2026 23:27:45 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:27:44 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v2 0/7] staging: iio: impedance-analyzer: ad5933: buffer and sysfs fixes
Date: Sat,  5 Dec 2026 12:57:20 +0530
Message-ID: <20261205072727.72026-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Four bug fixes for ad5933, plus three small patches from Andy's review
of v1.

Patch 1 fixes buffer data when only one of the real and imag channels
is enabled. The driver reads the wrong register, so you get the other
value and no error. It's been broken since 2011 and the fix is one
line, so it's tagged for stable.

Patches 2, 3 and 5 fix sysfs attributes that don't match the chip.
Patch 2 rejects frequencies that overflow the 24-bit frequency
registers, which only happens with an external MCLK of 3.2 MHz or
less. Patch 3 makes out_altvoltage0_settling_cycles report the count
the chip actually uses. Patch 5 keeps the old value in the driver when
a write to the chip fails. These are less severe than patch 1, so no
stable tag.

Patch 4 only moves three fields into a struct, so patch 5 can copy
them in one go. Patches 6 and 7 are cleanups with no functional
change, and they come after the fixes.

I don't have AD5933 hardware. I tested in a virtme-ng VM with i2c-stub,
KASAN and lockdep. The stub can't run a real sweep or give real ADC
data, so the tests cover register values and the sysfs and buffer
paths. Each patch has its test results after the --- line.

Every patch builds with W=1 and no new warnings on x86_64 (gcc and
clang) and on i386. sparse, smatch, coccicheck and checkpatch --strict
are clean.

I used Opus 5.5 to help me fix bugs.

Thanks Andy for the review.

Changes in v2:
- Rebase on current iio/testing.
- "reject frequency code overflow": use >= BIT_ULL(24) (Andy). Fix the
  example frequency in the message (about 14375 Hz, not 14374), and
  say that the 10 kHz probe default also overflows at 320 kHz or less.
- "fix settling cycles readback": say in the commit message where 511
  and 1022 come from (Andy). The code is unchanged.
- "group cached settings in a struct": new (Andy).
- "keep old values on failed writes": save and restore one struct, and
  keep the new declaration in reverse xmas tree order (Andy). Say what
  happens when only the second byte of a write fails.
- "drop casts in clamp() calls": new (Andy).
- "use masks for settling cycles": new. Andy asked about the plain
  numbers, and Jonathan and Marcelo asked for masks in April 2025.
  Add the register layout from the datasheet as a comment (Andy).
- "fix swapped real and imag data": no changes.

v1: https://lore.kernel.org/linux-iio/20261127123303.144052-1-punnaysharma805@gmail.com/

Punnay Sharma (7):
  staging: iio: impedance-analyzer: ad5933: fix swapped real and imag
    data
  staging: iio: impedance-analyzer: ad5933: reject frequency code
    overflow
  staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
  staging: iio: impedance-analyzer: ad5933: group cached settings in a
    struct
  staging: iio: impedance-analyzer: ad5933: keep old values on failed
    writes
  staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
  staging: iio: impedance-analyzer: ad5933: use masks for settling
    cycles

 .../staging/iio/impedance-analyzer/ad5933.c   | 90 +++++++++++++------
 1 file changed, 64 insertions(+), 26 deletions(-)


base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.56.1


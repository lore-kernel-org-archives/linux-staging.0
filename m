Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259994;
	b=cWHaPaGMLj2sJYykeziIrusgBNt94jEudcBitTbpBG66p6jfYYexsYu3jP34GgXMadOl
	 9FSAxZdsnnMzcZnMYsZ54lP8lDzZSOPsZwDaYkkVeYlx/NxTWscBfesnJPIhZWyi0oiag
	 7T9Odw51jxEaDRieLCf5RShuQSYnzhHWfKe41o8xC7OLOZ7frdpdJkPyL2o/MioLz0YZI
	 l4rWZkjDQ4Zitv3GetJzlId79HVFx22lXvs490Yr8cV9ej26UvR9o3tQjLzs3m+hOadWH
	 I2dNf6k0U0Bhu9gae/gvB1zeEmK7HlKvfzJSxmpkFCUV+4HOwy2H486w9cxnLPPKFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lGm0cIacC13xPgzwal8CZXUHnhgh8yZ3x4fZw6ywNOs=;
	b=TYUsWOcg+mx1ZOtwM56kI/fjeF8rmhf1yYjy8jYAYrOQ8MOJ+/BKZw+c71U1iB3nwbml
	 ERTXMMqoQ/0pnUzFavW2ts7nCrgInXMMu3VLah4vbzyCRP7axHL8L2CiHQHLUhghtkFte
	 oeFaTCJrGTXMkeggcav1iSX7uj0kfFRtB9Pag00f6c/WANzCRKXoQGVw3uYc1RxxQIwSu
	 3eWjnHyW5WbHzBmpZIk2KEoc+jZZ3DnenWfeFDx5O/bvw7Ct8eW5RHeiEWSI8We+XiJI4
	 6xiLlYNEWpvL4FRKhiql1GYE0/leQq0U0MBJw3HlNWmAm73BUZz9sNXFmUTz/dxziIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IogalhtZ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADF2606A32C
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DADF2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IogalhtZ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f4b1592265so10571775ad.3
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259993; x=1797864793; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lGm0cIacC13xPgzwal8CZXUHnhgh8yZ3x4fZw6ywNOs=;
        b=IogalhtZUDqBUCLMhgMs9QaewaO4kYD4dvpz3Fs2xkZod7xG4WI30EypdCPBJYtHH2
         qMgS8UWmlOcb5URrzI2kXHZVu8K7InuCyO2VVVY/Pcze6eziNKV0iQ3QK+ADQy6ju01U
         RXiXiuVumrHSa8R2MFXLpVA5F5TLjb7i/1qS1r/vyimbZc7uOSeDQrriYF2ixgCn+JVU
         T952TBftYb9jHxMe44HwRGDxBOLzFuE0bCWu/qzPjbTJcZtT9ONsp7Eq6nAhc2BIKUpi
         ZZWtloo9Lf2Dohj+bQX9h6juU8l0zDS/pf0Exd22Y3KTp1L8E3LThhp5vaSC5EV1TFXn
         P0Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259993; x=1797864793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lGm0cIacC13xPgzwal8CZXUHnhgh8yZ3x4fZw6ywNOs=;
        b=N8nEcEW26J2Tns+N2n6td65innbawr7jkS7EJ3SKefkAwWs99H+W/aI9I0spZoQ9Af
         ks0D4XxZDorOHYFKaXqF8FP9igiiZlG5mWpLuRMyPhw9wYhIkoa0A/6egVyecQ4jm9Ot
         kyCqWaHNhW9NClY+MtTwc16V3bpdxEmRXoz6ygyvJbv0Ziu6FIq5j2HbtvXzd3z5RB8W
         YFbuCd1NuOU5sici/g71xQ5qNUQk2eAaXv20tFF39cGX3t4v8mJbtOENTzvPCnwf7AHS
         9m6RtlGf9SFBc077DQrmzSOtbaHZi3YZwYe0gsRrhVpwSCkSCJmzLwZAqJuriWFVW1Qr
         g/aw==
X-Forwarded-Encrypted: i=1; AL+hErH4OkdJlrVcw/hvuDgW0IlnsM5IcTAoXNOradDzwSgrapz9ClVWKjPvbzNcUgg6gvCsKzJRAsEXvXPkTPmn@lists.linux.dev
X-Gm-Message-State: AB4q+uG1N8HvTlRlENN0SzTZ3JCCJ1/zPfxs3Qaz6gug58yGBvxNDq5u
	8xoCbVhQbzwmc8vOQLwFC0tXVRRFrwoN3jV3MgAvav7CQydOjcxACVSb
X-Gm-Gg: AZFdTZeQsw890BqXtX6L5v4uSUtkYEozgOWYWO4roGiRvZzc9aUsBQB1SVWCBsY+8+d
	BqDfP2jqxWRZ8OaXzqU89iuM/thBrCA5YR+2KLGEyscFt9mGYozZRfnCw+5LWwvaEA3raC41Sa7
	wKcJ1hMq5tBDI5oQOw1ipTepJ4w/cvf8quwPG7jZPimE98/W2XrYwuplcnGQpApbDlh9Zbtdpgh
	7tuBYmooLEpGkuWZ8/Nj1jdUGRoxv6kM1A6HIEKhqxcFOXnBdDHb/BcdGgSGTOZllDIHOimaPCz
	YQQO6drGS2JjZTUZ8cRMZRgqL+iRm/Q4BblT3iZcKhLo19Ls/OXdgSBycGLfuNtfYN82SSSDank
	aGXVJZQhtQKetTg3/f2vI0/l8UClvkYxHeJhm0TCIswyOvVaC/r9I+aLpeiVlTDTlv9U8RjxW3/
	EeIS6cU/pt3pHeXLP4gEy7zxg398Ii7A0oN755TPU4qBjhqiFVvTc5CDU84K6xPvDre6CDnvncg
	XM6IVhY5ugnzbv8C0RjrhJTVQDEAxk7dU63ImCAhcgSu0h4iY9o8YQm4fX8pPnTGkrJ6zFwKx0a
	q2Dp4Eehel/9joXCsXnYADl6SU2AOKn4owtnOJK287CcN9Q0d9UF8OnuXnhmcmR79T0yHXlBvA9
	8Igs6kNiBmVqnLDwW
X-Received: by 2002:a17:902:e787:b0:2f1:8c0b:891e with SMTP id d9443c01a7336-2f49f5286d5mr50643885ad.15.1797259993035;
        Mon, 14 Dec 2026 06:53:13 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:12 -0800 (PST)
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
Subject: [PATCH v4 0/8] staging: iio: impedance-analyzer: ad5933: buffer and sysfs fixes
Date: Mon, 14 Dec 2026 20:22:48 +0530
Message-ID: <20261214145256.196744-1-punnaysharma805@gmail.com>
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

Four bug fixes for ad5933, a small rounding change, and three cleanups
that came up in review.

Patch 1 fixes buffer data when only one of the real and imag channels
is enabled. The driver reads the wrong register, so you get the other
value and no error. It's been broken since 2011 and the fix is one
line, so it's tagged for stable.

Patches 2 to 4 fix sysfs attributes that don't match the chip. Patch 2
rejects frequencies that overflow the 24-bit frequency registers, which
can only happen with an external MCLK of about 3.2 MHz or less. It also
lowers the probe defaults when they don't fit. Patch 3 makes
out_altvoltage0_settling_cycles report the count the chip actually uses.
Patch 4 keeps the old value in the driver when a write to the chip
fails. These are less severe than patch 1, so no stable tag.

Patches 5, 6 and 8 are cleanups with no functional change. Patch 7
changes one value: 1023 settling cycles now gives 1022 instead of 1020.

I don't have AD5933 hardware. I tested in a virtme-ng VM with i2c-stub,
KASAN and lockdep. The stub can't run a real sweep or give real ADC
data, so the tests cover register values and the sysfs and buffer
paths. Each patch has its test results after the --- line.

Each patch builds with W=1 and no new warnings on x86_64 (gcc and
clang) and i386. sparse, coccicheck and checkpatch --strict are clean.
smatch only reports the ERR_PTR(0) line in include/linux/iio/iio.h that
every IIO_DEV_ACQUIRE_DIRECT_MODE() user gets.

I used Opus 5.5 to help me fix bugs.

Thanks Andy for the review.

Changes in v4:
- "reject frequency code overflow": add AD5933_FREQ_BITS and
  AD5933_FREQ_REG_BITS and use them instead of BIT_ULL(27) and
  BIT_ULL(24). ad5933_freq_to_code() and ad5933_fit_freq() take the
  frequency as unsigned int, as it is never above 100 kHz. Put the two
  ad5933_set_freq() calls in ad5933_setup() back on one line (Andy).
- "fix settling cycles readback": include <linux/math.h> for
  round_down(). Nothing else changed.
- "clean up frequency handling": new. Use the new defines in
  ad5933_show_frequency(), drop two u64 casts that weren't needed, and
  take unsigned int in ad5933_set_freq() too (Andy).
- "use x2 for 1023 settling cycles": new. Split out of the masks patch,
  so that one has no functional change.
- "use masks for settling cycles": pick the multiplier with one fls()
  call instead of three branches, and add AD5933_SETTLING_CYCLES_MAX
  for 511, so the max_cycles local and the x2/x4 defines are gone
  (Andy).
- "fix swapped real and imag data", "keep old values on failed writes"
  and "drop casts in clamp() calls": no changes.
- Keep the fixes first, though Andy said patch 4 would be smaller after
  the settling cycles cleanup. Patches 1 to 4 have Fixes: tags and
  patch 1 is Cc: stable, so they need to apply without the cleanups.

Changes in v3:
- Rebase on current iio/testing.
- Shorten the commit messages (Jonathan).
- "reject frequency code overflow": if the 10 kHz start or 200 Hz
  increment default doesn't fit in 24 bits at probe, program the
  highest frequency that does (Jonathan).
- "keep old values on failed writes": keep the new value in a local and
  store it only after the write succeeds, use
  IIO_DEV_ACQUIRE_DIRECT_MODE() and guard(mutex), and return errors
  directly (Jonathan). The note about a failed second byte moved below
  the --- line.
- "group cached settings in a struct": dropped. Jonathan's approach
  above made it unnecessary, so Andy's pahole and ctrl_lb comments on
  it no longer apply.
- "use masks for settling cycles": wrap the FIELD_PREP() lines at 80
  columns.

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

v3: https://lore.kernel.org/linux-iio/20261209122901.168754-1-punnaysharma805@gmail.com/
v2: https://lore.kernel.org/linux-iio/20261205072727.72026-1-punnaysharma805@gmail.com/
v1: https://lore.kernel.org/linux-iio/20261127123303.144052-1-punnaysharma805@gmail.com/

Punnay Sharma (8):
  staging: iio: impedance-analyzer: ad5933: fix swapped real and imag
    data
  staging: iio: impedance-analyzer: ad5933: reject frequency code
    overflow
  staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
  staging: iio: impedance-analyzer: ad5933: keep old values on failed
    writes
  staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
  staging: iio: impedance-analyzer: ad5933: clean up frequency handling
  staging: iio: impedance-analyzer: ad5933: use x2 for 1023 settling
    cycles
  staging: iio: impedance-analyzer: ad5933: use masks for settling
    cycles

 .../staging/iio/impedance-analyzer/ad5933.c   | 140 +++++++++++++-----
 1 file changed, 99 insertions(+), 41 deletions(-)


base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.56.1


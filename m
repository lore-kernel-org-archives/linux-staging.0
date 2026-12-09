Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819357;
	b=T72QOayYmGnNWh/eXBxBf6pj5p61XyRyd/PO7rz8lbmscG84fPE9F2Q4skNreBuvZUm+
	 FEVt26NPahqE98dEJQFN7A2g2N0p7qcHdReFD1MSnsffVbLeNv5ZUJLzVlcs+O6g4lTGg
	 4iq2eEq05+PxB7wuKdwx/S0pOx5gYaEblbeGPjpxiF38qeunDBK4YvF1deCQoS9LgVoCa
	 6luEprCQz3DqerwcHR5ECU1yX3IWfNEuR5jqcI0+J3b6HJ0/q3tu9+3pQLBU5+TUc34HN
	 JNOiQO5fe25mWem3GnVbIjJ9ONJDHn87MoW22SRNH79ZzZgKJBsMMJNwQpVRUAA2wZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hi9gEVYpxwdyU0ZpdH8OoDCWTOq8JyFWTTztoha19bE=;
	b=CdmU/AJGt32swQOoiVxarYOjERs5czJgiMx5FTsGUaG4Mx9znHy9AY4PmIpQlVCXRmmP
	 uvgfVLRc8KvKcwQMcYSCbS61qgfJ1wgkQerU3YG0gH24ZV+ts1Y3bNPsKEr+kDa6lUapf
	 kOY8PKj1Gd6V4ew3pLW2LUmLSUYJ8v6sUjqnkX+4L/rNVrE2cHS3/4lhJf7y8mT6PdSA0
	 wd8CHamCN14WQ1OoK31hChur5QqTT0MxdlpZVUf6ZKWsJlY+q/Z+ZwX81mX0/x68AEHAh
	 J2nNVrgmuXD09eUsGVIPTBWhMsfR64sdGD5oWY0aboBslzPH4nnuz73wkteMpJvq6sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp+T6BPo;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4444606A32D
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4444606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp+T6BPo
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so1930824eec.1
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 04:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819356; x=1797424156; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hi9gEVYpxwdyU0ZpdH8OoDCWTOq8JyFWTTztoha19bE=;
        b=Hp+T6BPoPME9ZYTfWBp/3JIxDJY9wzV/Gg+wSs3yp2pb3oEFo6RmM6EWl2ZYpi39Rn
         mzUAFhiSUZOyiYnYSDQ7sE14MM4mM+5ytWPjRL71rcEs5XbXzKftsGecS+PWueBxsl/o
         DXRzoo5UDb3jwDmvFxcdq0VWLmjZmU/A1upR+cXxAC8Vim1ysnUKOJqQoEZ6X5Ch7lA9
         xT9iI9zKARkvuu+oY0BeenNfxzYyKCaswmKGRg7ay7WgVDKm04azQj1ihbl2KZmUlUK8
         kuRKU+Z++8Z5+0gjF5YsyS9xFKm/WEoq+hDxrDpPR3z12rWq1/3Rk1qAAHk9jiBqI/J1
         uYZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819356; x=1797424156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hi9gEVYpxwdyU0ZpdH8OoDCWTOq8JyFWTTztoha19bE=;
        b=eikR33no2wLXMmYoDBwFtImeXKfuegAVI5MJe0X/rJRHJIklFFekrRmShgdaB6dV9Z
         aE2/PUKVV73z0AewFRRrelv8VOi2W4wcpVextGYy0SHRdVLOxbtTp5cd19qrPgu6h10W
         a8hcaizoxlXovEiodj9ULHe9NWDyR4tbjogQyKYeQXkZ8NB8Hi+erd3MWWUpzcKJT9Su
         BdsgYp1KYY/wYyyh9DJaXIGIq15Yk45cu1uUKhF9imnb+1dMtOA761T/fctmwgO0B7ny
         RNNMo38ynaiAphm11F2rY3h/WMHZy7cMuQN+79QJ6EPXEGganvb6S0Po3S+OXemBSEAb
         5VSw==
X-Forwarded-Encrypted: i=1; AL+hErFz/M/HDw+VDKje23Py/NsagGjBAvqUGXBcEKr5BqvdzTSsOO40EMR96MjfL+0YNZSRXB56Pvu2Q94ArHQT@lists.linux.dev
X-Gm-Message-State: AB4q+uEJ7HLhEL5YCuDP6msIiuklQ9aIXIQgEk3Tl1k26i74xSnFrayT
	V4hLzrijdWY3I2YPk/hr1CgrXW8skN4slRap546jBhPytoSVRbjbWeVO
X-Gm-Gg: AZFdTZdkp1FMvSjguwiecGY4rNqkWYBNvpxybh79Wn1jDMEU0mesvLwVL5KGgro/S5g
	uArPOCnrTM0hwM65sclZkBgLedAsbfgfznoFRJaJxQHjZ1me5JQjj/uuuGy6m7bYxkrEL4UsOC/
	CBhSnWzJaAY162jKS7TZpXIlvFh2MWgCCjZVjylSBe9V7sfXlKsnIUNWqpnQTC9hbN7TvS+uNbD
	dxTsJkpcBOTX8jP579cM09Wkl8Nu3nyGFWwEiFua+yuo4mmljiD/XJBTGh846gUpmE78QgmwbiB
	wIVf0UAdJK+oGADw6Sj+QODNL41Sn6TZB0ZmFPgEZe6DNsQIFXmTJ7qC8wQ0ghrnurTCdzmPDO/
	WCiIedfkijMuyA/lAc6sj/DnBmwonoaczKKE6N6w4yMOt80UffjQQqJ6NJba8IxCKfTT5mtA5R1
	7SQjgpWL/cmpERo1ZWxnQYbJkcp0FQzFPKYUPzEJdsvDTAr8JowJhBBlioC71hZzwKDFw9AFaOU
	EJpCYRWs1105NOFJOfL+qjq7PE+2WebGxcVHDJxmoEO26eu/JrzeOoEaXhONclosZo6WaDK4Ns/
	IdabDyu7WSSs5+TdgD0cr5XQFQsdxDtFA27CAX356wLe0Cu6TmN58ieUXQPjmr/V1CuhA60=
X-Received: by 2002:a05:693c:42c1:b0:387:2030:3894 with SMTP id 5a478bee46e88-389bc3aaba2mr2917948eec.35.1796819355702;
        Wed, 09 Dec 2026 04:29:15 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:15 -0800 (PST)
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
Subject: [PATCH v3 0/6] staging: iio: impedance-analyzer: ad5933: buffer and sysfs fixes
Date: Wed,  9 Dec 2026 17:58:55 +0530
Message-ID: <20261209122901.168754-1-punnaysharma805@gmail.com>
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

Four bug fixes for ad5933, plus two cleanups from Andy's review of v1.

Patch 1 fixes buffer data when only one of the real and imag channels
is enabled. The driver reads the wrong register, so you get the other
value and no error. It's been broken since 2011 and the fix is one
line, so it's tagged for stable.

Patches 2 to 4 fix sysfs attributes that don't match the chip. Patch 2
rejects frequencies that overflow the 24-bit frequency registers, which
can only happen with an external MCLK of 3.2 MHz or less. It also lowers
the probe defaults when they don't fit. Patch 3 makes
out_altvoltage0_settling_cycles report the count the chip actually uses.
Patch 4 keeps the old value in the driver when a write to the chip
fails. These are less severe than patch 1, so no stable tag.

Patches 5 and 6 are cleanups with no functional change.

I don't have AD5933 hardware. I tested in a virtme-ng VM with i2c-stub,
KASAN and lockdep. The stub can't run a real sweep or give real ADC
data, so the tests cover register values and the sysfs and buffer
paths. Each patch has its test results after the --- line.

Each patch builds with W=1 and no new warnings on x86_64 (gcc and
clang) and i386. sparse, coccicheck and checkpatch --strict are clean.
smatch only reports the ERR_PTR(0) line in include/linux/iio/iio.h that
every IIO_DEV_ACQUIRE_DIRECT_MODE() user gets.

I used Opus 5.5 to help me fix bugs.

Thanks Jonathan and Andy for the reviews.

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

v2: https://lore.kernel.org/linux-iio/20261205072727.72026-1-punnaysharma805@gmail.com/
v1: https://lore.kernel.org/linux-iio/20261127123303.144052-1-punnaysharma805@gmail.com/

Punnay Sharma (6):
  staging: iio: impedance-analyzer: ad5933: fix swapped real and imag
    data
  staging: iio: impedance-analyzer: ad5933: reject frequency code
    overflow
  staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
  staging: iio: impedance-analyzer: ad5933: keep old values on failed
    writes
  staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
  staging: iio: impedance-analyzer: ad5933: use masks for settling
    cycles

 .../staging/iio/impedance-analyzer/ad5933.c   | 134 +++++++++++++-----
 1 file changed, 98 insertions(+), 36 deletions(-)


base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798743319;
	b=e4cWkEAuVqLA2yszllOGiSeLAZp9HaJ4WcJIh/wldA8J1OzWlCyD5WZWh7YekBMKB+vs
	 5+Ih8bGUo4rR70CZcjvMynsf3sYmJcdnwwAzazOwirsBnB0NQMUt8/lQ77BgmcCO+nWFZ
	 A/kAugL+ds3XKrQVG2ha5jaklMG018BWsQ4LIFGWVbqJ890hbrQwKSYauhV/v2uSykf0+
	 uu88CHHxu+TU63RAXORthmBSYVOLjf9pW3p7RN8SbHqVgLJjvfzUBYZzS9k61jFIVGOmG
	 UHUS809z1mo5yZSjORhdMwzmo3pWg9+HEbOQqBOxoV8snhcYnn1bxARZAyAqnWbNlBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=T04P0AsA5cwj0NjQ36lHoFjzbWlf6cik6hJr2vEF+PM=;
	b=yElMx4AcEHToHpEh/np0GoqQ43CTgLLV6ghu17JAEG/Hr4Bk+exOLrbjPBoOLtfZ+b2U
	 d2Q0EZUcI7+oVykO++A7r73gcbOm2r4zUhIyec4AGd7g4FCOo0eqy0wMMUScMJUkTDlNd
	 0qL9gK+JFugzTleA/Gmq/0XOQK2ra1YQ23WHn66/uJjvYercyDKb5dsLdDf/LNVj7XpBS
	 74Ml9zVkJUzdCpopJzUVke7tRs8orANnxk8HZdowiggPIIT/aM3Z796sq8VkAOQfZesHu
	 p1Wn4MwU/F51x8SA6Kuj9bup+zpZiuGwoNPCtFYa6byMnVjP95VsIvAQ6NA18mXF42Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQISsbok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D6C606A31F
	for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 18:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQISsbok
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d398afdc9so485261eec.1
        for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 10:55:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798743318; cv=none;
        d=google.com; s=arc-20260327;
        b=ZxsnUEnFHXjkS+Dkz/lwWGQm/LMi1bAXIfBFYGHAsRitxxoN/4nfeb+oHb1o9ZfLrY
         s060fFXJKoAJ8rbItXzQK4T1ybbfIiMc2vI10e95NNipQxY3ElYYYpqXfLK30incuFdU
         cff7l+XTUk74aNt4pEVQO2jgIrg6dnkNHeUaCajU1G1kHNk7nK+XQJ2qa1Yv4ljkTY+F
         6k84knUvfE6WDjYK9yE2fLl1JZRpJ2W0FssnEFNp6G+QJiznzGjmjt0LqwDSoYHPenot
         GTkRqkgXvePAIF28/Y//FV3A9pfVq8cEWDD8MzXd4vZByMb5qWezlBIqYy/YC9LSDE6Z
         T27Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=T04P0AsA5cwj0NjQ36lHoFjzbWlf6cik6hJr2vEF+PM=;
        fh=RROy8cPwC9lKgB6RIz5/F+5O8cjfOUWauOuhC3gHeBk=;
        b=gfwuDSjWOJT92mOETug129FnfkLm9dVfVU57oVOXug4DWCwAdUAUy/TqUbf90hVKTB
         Fe5qGcZd9yIOK8QUCZnZPYAiLynOWhdaFdBZr0V6HXXaW4GnSLMo2oA0S5cOtEM07aQt
         ngstVthTPUEuN2AjurPJlw6BZn+QUwdZ2yEhglp3MufV3n6mzI3tEoS8lNbrkl7yOx4N
         /imSy2yA4gGXNiGqTPtfWvUTrihwa2OcnRbAzZV02h9r+xmySOohxWvSqZOKw0L7Cf0H
         gSMwSd/YNcYGwvoWbatzus6CYyg6qkLU/nyvURmHdYGKweeT5245P9Aunf4x4ZX9Fqqk
         5Qhg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743318; x=1799348118; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T04P0AsA5cwj0NjQ36lHoFjzbWlf6cik6hJr2vEF+PM=;
        b=FQISsbok3SnkI3poNpeWZWyQJPM4Gdb7F3bIq60FARI8EbCyd4E2QUh3aj8ZzDSWcq
         etA0Th/tm45+Hu8CR9ZtARUlJTdu5peGklTNyjoBbLHQqHpLa3OxC3ZYmCKZFeZeg1RV
         yeV8j8eLEjSJPMsJMN7MzWAH9D7csP3EFx50scuqPnkq7F4ScVbhTsWyXYQzSJwWA19i
         4OQ2JXw0QzeKhlzg1USamro3kvsqcbA787tKaxu4i7AjY26TL6pcXLwI/Gv0qGSGL2qE
         6isqevHm0A2N7QIRNCl9B2IYY9FpEBF/HgRJQY4caedN9FiF628ClzlsxuHKld2Dm7BY
         ifyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743318; x=1799348118;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T04P0AsA5cwj0NjQ36lHoFjzbWlf6cik6hJr2vEF+PM=;
        b=kqUzM4k+v5kCZj8MPZuPS6rWDA0mGdpp9V5t68RURwlL2hJzHt/50ov/fxYh9c3i3Z
         am3bHd/K5OMons2yh0WKJgOqmiyZ+oXhpXgieKRv7QI6/BKg+U9aHttk0YlUsT2V3Ev0
         zMPPNqHk5xxy8/iIwndkCWWEfNfkEM9EqxSMsRCt9esYW+cfeyGY79q1D+CpBsfSk7hu
         UGeOWuhORQ5fNUt6hDbm8kblnyVJWSVgFS8P9yGJl+s8plCNOt1Av0nftKJ1/o3bHamg
         Su10bm0t+mkDdpG+pHV4XAuR63zNUOCDzQgCJU2i6QDBdwM/ON2PW6iMJgtV6dKv3V7m
         PYIg==
X-Forwarded-Encrypted: i=1; AL+hErG/ga1BFwaICRt27DVDa8DXZQdR5K6fDm3gsU8l8kkJISbOa7UOl4a1VWA5uNcza/Bf7nMfxdj1x9QS9MY9@lists.linux.dev
X-Gm-Message-State: AB4q+uEReZcgViY69JzGPhoAPn4PgO/bptH+igE/gD33iD1g406JJ55Z
	FzaNdPALZQMwIT578YxWOYoeSSKAV5T+o2zNfW9viScLMsaeu9J5CKRqef6jNzXe7pkIK6XPChV
	Qoel0O15JtZJIsjyEYkrbHXCaq6Et/Wg=
X-Gm-Gg: AZFdTZdFtu/hhMrmJJ+rgtf7ktkut/dOKSB+NsEvn1QQePEqD71mFWrCQzfi9IMfSOI
	bDoqAHr/r2Nhkg3Oz4ef5enUjk83PB8+dD9fLapcAEnMmGhiIdq5rqGevmcq9yPrvWcl3osShRv
	Pq0GdLGFc/AUPLy8HMWID98LQsGgc3OuqqlBZGypRKbGQN8agdrx5lu+ARwwJ1nheY/9bvSPka/
	CJ9HQU4KGCrjTo55H8kCeMYJtK0AubE6TMUw/brrq4VyHrLjNiEmNxDWSTY+IdisevfYw8jRt+h
	DQoncB+eIWiPTP1nOkuVbeY6/1CebJxlis9ixmM3vpgoBs+u//S40YTHEYnvC1hNuWUJBucfVZf
	DY5AHNSTSbj71CoOinru8mfY/YpaQImTCfLFKb9WZidcqa7Jhxj1oZQPX9mEsDhDOxbGKebnqZi
	djCeT/gWGBIa3EtQ==
X-Received: by 2002:a05:701a:cc44:20b0:1c4:52cd:f665 with SMTP id
 a92af1059eb24-1c9b78e6684mr39723021c88.2.1798743317873; Thu, 31 Dec 2026
 10:55:17 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 12:55:17 -0600
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Subhadip Sarkar <sarkarsubhadip604@gmail.com>
Date: Thu, 31 Dec 2026 12:55:17 -0600
X-Gm-Features: Aa3M54rDE-jI0FJ4Sryr7bySc3x_9nlOBbXzvl4Zgf3fQTEy70fEZy-B8s5P0NY
Message-ID: <CABDBFJpwjduVbdd+3wFzr2GJMQ_hnLjR7Wkg1pKyCC9fCF+6nQ@mail.gmail.com>
Subject: [PATCH 2/2] staging: greybus: fw-download: arm timeout after response alloc
To: vireshk@kernel.org, johan@kernel.org, elder@kernel.org, 
	gregkh@linuxfoundation.org
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

From: Subhadip Sarkar <subhadip@subhobhai943.xyz>

find_firmware() schedules fw_req->dwork while fw_req only holds its
initial kref count of 1. In fw_download_find_firmware(), if
gb_operation_response_alloc() fails, free_firmware() is called without
canceling fw_req->dwork, freeing fw_req while the delayed work is still
armed. When the timer expires, fw_request_timedout() runs on the freed
fw_req, causing a use-after-free. It can also race with free_firmware()
if the timeout fires before response allocation fails.

Move schedule_delayed_work(&fw_req->dwork, NEXT_REQ_TIMEOUT_J) into
fw_download_find_firmware() after gb_operation_response_alloc() succeeds
and the response payload is populated.

Signed-off-by: Subhadip Sarkar <subhadip@subhobhai943.xyz>
---
Compile-tested with gcc (W=1) and verified with checkpatch.pl --strict
(0 errors, 0 warnings, 0 checks). Not hardware-tested (no Greybus
device available).

 drivers/staging/greybus/fw-download.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/greybus/fw-download.c
b/drivers/staging/greybus/fw-download.c
index cd1747dbd..af938ec1e 100644
--- a/drivers/staging/greybus/fw-download.c
+++ b/drivers/staging/greybus/fw-download.c
@@ -208,7 +208,6 @@ static struct fw_request *find_firmware(struct
fw_download *fw_download,
 	fw_req->release_timeout_j = jiffies + req_count * NEXT_REQ_TIMEOUT_J;

 	INIT_DELAYED_WORK(&fw_req->dwork, fw_request_timedout);
-	schedule_delayed_work(&fw_req->dwork, NEXT_REQ_TIMEOUT_J);

 	return fw_req;

@@ -264,6 +263,8 @@ static int fw_download_find_firmware(struct
gb_operation *op)
 	dev_dbg(fw_download->parent,
 		"firmware size is %zu bytes\n", fw_req->fw->size);

+	schedule_delayed_work(&fw_req->dwork, NEXT_REQ_TIMEOUT_J);
+
 	return 0;
 }

-- 
2.56.1

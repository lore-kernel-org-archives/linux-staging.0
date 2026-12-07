Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618028;
	b=dzLSlL6ZQ/akddixHkY4vJvsHZ6/gRMlQtgiZozNK/JO0rEnqCKXS5+0glOsKuHh0rBF
	 gJw2r2UtF1szR4SEwrBu96oCspyLAc/2QexTlrD/c71bDZLXhrVc12XodSKnffFXDjk2V
	 loT4uWNpczsdn8on5zEIEO5nBEQHWKp/kPDvTfII4n9oJhtvjkReEakyxdPHsXlg6rQTC
	 I+J56pBChNN83paz2VI07yqVKHT/FwFvGtZgEtjrqT7S2voa0cnrlhTew80uJTNWZwnv8
	 fTRGj0gaKxj1cWhn5O+gtVne5+Qa0ia5EzEdOD1Oc8g1YCadJ9W4ytDeUaRV8mswPHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618028;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=dzWokFMo2ViAIz6jh6xDftp3kY2E4c7/qZi65X0N0RU=;
	b=HhQjZKPN/n2zcVM/AOflSwegnF76iAZH5JTMtsSyPuUhNrre86J8rcRFBEjh95aBvlZG
	 UqgNqzo9t/QahGkyFUI1EBxt/T1W6AQuJNuzdI41zzOxIDy5gAgtGqfVsKtDVmv2JKmiY
	 jPnC3s8VYuAmvYdx6b3uI0Q5rPA5Pa93zn997vvgdG0OTZBF/gMfLY4LF1TUhSkXuesqn
	 u8WVBh+t1KgPCZtaF3HULRRdY2qgiPAbzFRRMLjmF5+SQPex/4VfjYVlJC3LexKPY+1wr
	 3+iOXENDB2cj1QGk8N+KQ4XMl8dmVIhR7UZ5EmQWI3XSU/F5f6wvRHcW06sTAd64Dhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DF5606A68C
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 04:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DF5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4b2d1eb484aso3266950b6e.2
        for <linux-staging@lists.linux.dev>; Sun, 06 Dec 2026 20:33:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618027; x=1797222827;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzWokFMo2ViAIz6jh6xDftp3kY2E4c7/qZi65X0N0RU=;
        b=GaBWljQVdtxAJvM3i+c244lUfZA1bEhZH46fUqC3NOUhoAFgFIrdmho/YISiFhy4NC
         hHQMqOWnDtw0jBC9UVHQsjmBOR1MS+aZyEfnaJfQ51iJYll+ZuQvywuKoYmHumYW7DuO
         RhZ0WczBWW9BAkCKIY1t5gJITrGST7X8/wX7zdVvuebafl64yCL4lOG7K/vfdTsJvrQG
         XrbuTEjyULNM+hjm2ivjtqh+qE9aULMMAr4ejS906f8aMm3eHoVgjyhUbJ4raDOVqx1x
         BCYbZeE+7KET02FS18/PrN8dwaEdgo4j3LyCjvcD2pkvvGCJMmZBgO42+mBk0yf+2gWb
         zKmQ==
X-Forwarded-Encrypted: i=1; AL+hErEvCc1rN+HfAY2Iovdu6PFlmv1uNno09JbXI+NVCisoU7lRJPgPljj2Y7zY1MIX5InKe/fEhkdjb5QR/NKF@lists.linux.dev
X-Gm-Message-State: APuU4Z91x2vc8BXbB34pFXfA6UOG3F4lFwLdjqRW9ADaGkL4nDf2uuxT
	xyXfLluEZcjezRxRO03aX7lJs3WG6Ctol4coyCXgi20a++CIFbH5ErrmtyrF61RmjQ1e8uGjr4u
	koMhZ/bHpBZKnWoJ88c/QdSC8e5Lx881Hk3aW8QBedYbsmvZua0gbzM6McSw=
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:508f:b0:4e7:851c:23f5 with SMTP id
 5614622812f47-57f208d7d64mr8829471b6e.59.1796618027009; Sun, 06 Dec 2026
 20:33:47 -0800 (PST)
Date: Sun, 06 Dec 2026 20:33:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16372a.7375a9b9.1d867b.1107.GAE@google.com>
Subject: [syzbot] Monthly greybus report (Dec 2026)
From: syzbot <syzbot+list049162e410caaf3e0f97@syzkaller.appspotmail.com>
To: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello greybus maintainers/developers,

This is a 31-day syzbot report for the greybus subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/greybus

During the period, 1 new issues were detected and 0 were fixed.
In total, 5 issues are still open.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 403     Yes   KASAN: slab-out-of-bounds Write in gb_operation_message_alloc
                  https://syzkaller.appspot.com/bug?extid=2fd6aefc361af86911d5
<2> 7       Yes   KASAN: slab-out-of-bounds Read in gb_operation_work
                  https://syzkaller.appspot.com/bug?extid=0b456664585fa81a47f6
<3> 5       Yes   KASAN: slab-out-of-bounds Read in gb_svc_request_handler
                  https://syzkaller.appspot.com/bug?extid=693652ded53d3eb9cb91

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.

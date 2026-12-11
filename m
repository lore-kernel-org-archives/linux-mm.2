Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFF6B606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X54Ikkz7
Received: by kanga.kvack.org (Postfix)
	id 64DE86B05CD; Fri, 11 Dec 2026 14:08:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D81B6B05CE; Fri, 11 Dec 2026 14:08:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C5946B05CF; Fri, 11 Dec 2026 14:08:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 269176B05CD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:08:44 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B72CB40B6F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:43 +0000 (UTC)
X-FDA: 85532638926.29.7D92919
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by imf14.hostedemail.com (Postfix) with ESMTP id DA66D100012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:41 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=X54Ikkz7;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3OEocawUKCJ0MQLPFDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--ptosi.bounces.google.com designates 209.85.208.71 as permitted sender) smtp.mailfrom=3OEocawUKCJ0MQLPFDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016122;
	b=77eHJbbuSj0s1cky6fNo3EXTuSqPXpelSRS3+05N/K7ZKAHnn8QBS1X35n6i3LkMZb6RaF
	kV8gECfx+NYDAuBVQcab8iCY9LVaxwLuOBV4tEHVc22nfjWMYrIPOvudVTUqdXP3Yb2MlZ
	aQBLVwda1HwWv2LxOaw0wGiz8UzAXz0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016122;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gT+3GAHEWt3UI9VPmmYSqY5Y54wURIdgziYLKl8tqbk=;
	b=WrW51Tyt5oDLNNSZxKM16sELlOYtXe11znfw3c2P4PZXhisAPU6o5UBWeS38vIhu3IWgIM
	ev91I2zoEQNsICMV7Z9Sxi5UQqfs1asL2LBLZmy25uSeqT6mXgY3u+ZWQYcXmZGsCvVACC
	ZRQfjHNWxjY1nZQQ3fkoBrf237nHvv0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=X54Ikkz7;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3OEocawUKCJ0MQLPFDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--ptosi.bounces.google.com designates 209.85.208.71 as permitted sender) smtp.mailfrom=3OEocawUKCJ0MQLPFDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--ptosi.bounces.google.com
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bd7b85773fso1341549a12.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016120; x=1797620920; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gT+3GAHEWt3UI9VPmmYSqY5Y54wURIdgziYLKl8tqbk=;
        b=X54Ikkz7+RWrXa7VWz9AHtvQ+gSsCjSOFFJ1F3mScNqsgPEkLQbkG8WsUgVrYcjQ2K
         RCq/22/iv7xlZwniKiuQmTlRGeHowxBrMEjIMxrTjlTWXdueuHv98xDg/1JnYeS4jvSY
         b6VGJY5QdQpJsmJlRjOUBEXri+MrBPOYcEFzOtUCrd3wcSrOxTlQB7t5LMonnlOvf4U6
         bv1jiSg1b79udkkqQgmQDwwv9V0XOVVwIP8vBb/33gqnDAHaqSNLwebdcwrO4vd2rlyi
         /LFcVyt6rRzuJfkjzfEL0OfyyVLVuDKcpmy20B4S3RHFVfJt1pKuFUI6BwhDscVpc8Wr
         8sEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016120; x=1797620920;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gT+3GAHEWt3UI9VPmmYSqY5Y54wURIdgziYLKl8tqbk=;
        b=H68Ex4sU2KJIgc+8uoPsUJcrzJeofehVM2/gyAg1H+nd7ahFDQCQ1LqV8cdC7k3tAD
         kwHm55CIltPtlMNNtLR7NB7U5B7AUZcNxFrN/ZxLsJ2sFsz2HDXPMzp1U7Go6xizT4u7
         BVvI11ZvDUhxV2x6O6YUzHVgGhX22Po35Fdv5MkYROe8qKBbfOmfUPHWl4BLcuB0jzV3
         p+/O0+JzMJ7oRgKoe8GXuB7lya9FVaLHwiS4Y+nrbjOfrjykcIJaxO9XdS7Ri4lMoiM1
         3AxYxvj5rjJYWOHR8yukhsuT/WjpoEMBJNwNKsK7RjzTlni8pU4PDO58SHBK/abIlIhM
         Ha/w==
X-Forwarded-Encrypted: i=1; AL+hErGwrlVWng9IwGC5gjvocMBXDQWWJN70fDWobWQXPFcxZC7JeXC6NR3yiIJLVducIhcTDeUKS0RqKg==@kvack.org
X-Gm-Message-State: AB4q+uHyOh54KLCG3wswAHbtQN56gIg14htT3lBTBMmk86QLREKdJ4TE
	tOsQwcSMAr1k1diJwqzcM2ySq+ES0Ke8n7d3Vc4TSi4CJAz32Wpl09DK7jYnlOgl5GDRxmAY/4f
	1eg==
X-Received: from edyc21.prod.google.com ([2002:aa7:df15:0:b0:6b7:b7c1:d2db])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:548b:b0:6ac:bd53:d29a
 with SMTP id 4fb4d7f45d1cf-6c169a09613mr2311278a12.3.1797016120453; Fri, 11
 Dec 2026 11:08:40 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:22 +0100
In-Reply-To: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-optim-vrealloc-v1-4-68e5ef371b1c@google.com>
Subject: [PATCH 4/4] kasan: hw_tags: flatten __kasan_vrealloc()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: DA66D100012
X-Stat-Signature: e4bo74zzxcy4pmtjq7ngw3wsg5s6iycu
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797016121-271147
X-HE-Meta: U2FsdGVkX1+7eUZyBY66fJlf+g9l5OL56lOgPVVwltKeeCtHoKUaWMQJWs2XVbaezwkoYV/4NNsES7L6XBMZJPnqBLRuDMOewNVc1P3aPgYTaeWgxoRDBZQjehPsGIdnrqygY92kcWAktavyZ9dxocI37iDyOo/KXQclcJoNkLZ7d2Vr/sfqu3pK75oeodjkezkw9OBdsAzF8xPp+Zc3w8ASnGiMf3xRTXwhF08Ad2P2RtKaSdxJ9d5aVib7a2w/XbIRC0f6lqKU/YWCfE81Wn+LFJigP3AxefJf6ZysyaA8nJslUnWgiM15MbhJDFE5FbhBb+76AthRbgB/v77RtPEbRSMy2Gu5Aq7zVs9chpws4O7KyD6uzJZfkX7wHmwRX288TvKJvVZvAm4UbUeYzxiTu/NKDajFtXDWxkDunt/eypUjvXY4kDSGFxqi7JPcByidOTV2JzvVmiZ2/k9AGJW5Nm7jNOgiBq0mbMx6KOF22+V9MUQKrFj/iTUFtAsvuys4DcTFxdu0fcyUf0am1FZIYno0V/YzbxnyN/o+6guKZlNugbQgJrZ9lD/RhjQOLZCnMwzfEblQ2p6v3/uxum+EHkYCZQ+uiK62ZQ1phtleIoC/0hx4iDUHGtLh9SzvseMvpbYsIacZiMtucNh6l+aKs5G11DQ51Vh89VLPoAz/WOKpssD6lKfvdosy9bDDtYtmKdcit40ZzlpeQzmHNjBh8ML9ghz22mlqW86ZTAGpeetpcyiw70gjPZ6HR3TffV3Pb1kFrAlocsI3aSrZVoPRpUMbE76hmj3EUkGO8kRpfpLUUohWiCJRAp77JT5mJF2rNK3kIcFHEWyQ3Xk7iRC57YoCQTVtKGy6ASkwDIr5Li5Uvp0h3HBLIxNFKKg8ADmvRkjSYbDggDrEf/yTkRVabHd0ln9IITp/OSHN/XjM3iERFWKjexyAuAZ7lshQvfj9GOzB1qqa8x2t7xk
 DOtETT9l
 tIcEaAeydRuDFcdnjTnAAMv8wBeUo188VmzTtdloO+13ZW+QTfB5OOI3J2mw3wuSsZLaRbQi7RDiGDU2HieTimXiUWFqm0/0QX84ZNLwSd5+Zy1OUR5EMAR+lknQ0heXoVfP0e0Wb5U86vcqKRf9Ez/PRw3RL8xwLQ96KlZ322NY3zT+kuOb4q7mlRlnLUCikuO9GdiNKmLCZiDzENyUwq2MErMzop6gykIWp3jl5S6iKx9ThLv+ptUuTGF4fM13FtKxt3Aww0iXfhjoaV3tq0OSrTn+22vh7gFMN1ytGWEgVirVqmRBX95DCxbioyh3EVZs8EeK6yByfMaRtrAqiS6W5jBRnshlo+fbkddGra38r423W3gkoFSuve4F9L+VxFH9ehstTunDMLaA7FwczUQgFo6m8EkgjLlwKFZpLdYVWwPW4AC+mKkDYsd52iuPdio9IOPsPyxcYCoUf4CnS/LRp0eNQjGnIcq809IC5P9HiNRZEAv1tQp3aS06xB128sWk2YogEgl5ngKqWik1zHtwAW/os1HiQM416gvEjfraFhZTRpETXBC/xO21N6zMwLcAFsVjTHbqrdmZm6twcWxzZjXWCncU+3hxMqoy40tWvAsScSCd24vTCMoaw6YwHh8wKKl152/6x9RrQkIdeyI3642cGAUSM/WvnRCq5QmYo8BIeHdImYTtU/HcXp3dwf3lQiC6BtqI4WGweg3+olYSX1In0yOPpP4KTADpJ4ysvJyig5Gm8/Vo+HJfv+lLvSKJVBJp70nFK/yrb6EPB0F+p1DdALYYyVitZNqA/jX1AR3PhJ47//ryG+CwwQf3yVz/ObJS7j1VnTVrpt2jAQOSg8E7R9qrbLapZfw413I1t/434liGj/aftcgNqlOhdsvcByOM3KbQQrKXTnR0GnGgQKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Simplify the computation, with the aim of more straightforward and
maintainable code; no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 29 ++++++++++++-----------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 90c0ece6b482..93d1959b0f19 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -380,7 +380,8 @@ void __kasan_poison_vmalloc(const void *start, unsigned=
 long size)
 void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
 		      unsigned long new_size)
 {
-	unsigned long old_size =3D vm->requested_size;
+	const bool init =3D false;
+	unsigned long old_size, rem_size;
=20
 	if (!(vm->flags & VM_ALLOC))
 		return;
@@ -388,22 +389,16 @@ void __kasan_vrealloc(const void *addr, const struct =
vm_struct *vm,
 	if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
 		return;
=20
-	if (new_size < old_size) {
-		unsigned long poison_start, poison_end;
-
-		poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
-		poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
-				 vm->nr_pages << PAGE_SHIFT);
-		if (poison_start < poison_end)
-			kasan_poison(addr + poison_start,
-				     poison_end - poison_start,
-				     KASAN_TAG_INVALID, false);
-	} else if (new_size > old_size) {
-		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
-		if (new_size <=3D old_size)
-			return;
-		kasan_unpoison(addr + old_size, new_size - old_size, false);
-	}
+	old_size =3D round_up(vm->requested_size, KASAN_GRANULE_SIZE);
+	new_size =3D round_up(new_size, KASAN_GRANULE_SIZE);
+	/* Skip poisoning what page_alloc already poisons on free. */
+	rem_size =3D min(old_size, vm->nr_pages << PAGE_SHIFT);
+
+	if (new_size > old_size)
+		kasan_unpoison(addr + old_size, new_size - old_size, init);
+	else if (new_size < rem_size)
+		kasan_poison(addr + new_size, rem_size - new_size,
+			     KASAN_TAG_INVALID, init);
 }
=20
 #endif

--=20
2.56.1.987.g2ec0ab4260-goog



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4AC7606A32F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 04:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EJjcOY3E
Received: by kanga.kvack.org (Postfix)
	id 04FA36B05B2; Sat,  5 Dec 2026 23:15:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 026D56B05B3; Sat,  5 Dec 2026 23:15:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E587F6B05B4; Sat,  5 Dec 2026 23:15:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AB0716B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:15:17 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 32C421C4166
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:15:17 +0000 (UTC)
X-FDA: 85512243474.20.EB62A09
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	by imf22.hostedemail.com (Postfix) with ESMTP id 59DFBC0009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:15:15 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EJjcOY3E;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796530515;
	b=OJNJGkzbxFN9TqrbTt9WNeRbkYtKjEjGIDgrVkv0qGRApZ1ugKhOKINCdpYnhLuqTHiEgj
	5b+Dv6rGC4oNkt6u2XRq3Im1FrwNxDfabGMPpnQhoOtHOjEec65m+7dpV0PakGObRwrHBK
	o3yoA/mere5Ejjw6mdTbDVEP2b16DFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796530515;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iSzoi/8dp/5txZk2YhVZhlHRTXURk6FMkh6ukirRPnA=;
	b=68q6ta9uCmI/PDxDVwnWjb88vRtHYk5wKvznqbqxY3C1hX8yRSogMpD8tlpwyChex8yDP0
	Qmk7eIQg8pDQjUz1Ten5Ie1pJ/RAB7rGbdA4bsEAAMERtLwQyw/ckWAwvZ6uzfMLhr8PDu
	Laa9zal9d9OqESCUmiC5mnkbAeWNA80=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EJjcOY3E;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67db6d4054eso2104420d50.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 20:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530514; x=1797135314; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iSzoi/8dp/5txZk2YhVZhlHRTXURk6FMkh6ukirRPnA=;
        b=EJjcOY3EDMzff0wZRFQjdP1NEJRdZAz9qAsQWYooOYnAaUFx9oHFsnc44XE9buG6jJ
         WvmZuy379npvTKNjoxOHgQNoroY3+QA/5+vaoFrgEcDD1YToToVnQdZDdXdMcsGsvTG0
         +pY8xK0AxOUmI88dwSEnVS/jpYGmQCKshcevk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530514; x=1797135314;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSzoi/8dp/5txZk2YhVZhlHRTXURk6FMkh6ukirRPnA=;
        b=dsbyimjF+gwCcIxBnbwR3qJRExCZOhwAqajKYKT+Or1IH7t9bb4/0H8gTCYpVpeJLW
         CYuX/eVdZrnW142UFhG68doS+UFUIvtDrovBFdUS2/ERlH7/CNaDWNE08LcbEJLXTJMv
         VSwNyqpSr3of+WvOVptB/xWtOlecMGcunLnEZwZ0haIM5GxkpCzpaDH9ToUad+Cw9u9D
         WGioE5T/eiedQHG5yD39sDVMKACrIVxCMn1eOQHnLpqcP5neWyUo6qOu7Tjv4n9oeKOU
         WfdA8WsoaxKr24ngws8FijDKCCCDQMuRkh1L8dTZG8oes2wpifZhXNt0vo538zWrD4Oz
         XBJw==
X-Forwarded-Encrypted: i=1; AL+hErHZ4gNIJEGL7PtwP8UBIOQGiUiEtvHp6tg175XBpX2NOSUrM7ZcACjsncjlInXIc+/8IXVrvK/HuQ==@kvack.org
X-Gm-Message-State: AB4q+uG1JIYVpfP4CZXR3iTcZZvNRhFvISBnyddbnwwEWj5QV0m2NZb/
	inW1+A59Jeil34AAwzPN5BxlzY764wt9/cVL2ZJy9EbPuk1zH//dcdrXA+IXirD8rJI=
X-Gm-Gg: AZFdTZdFZ3br7qV0sBAS9XChxcsU7d4IbsksDKAFJTJCf2ZTNi3TaficssQTyvASi3z
	9GvDQT/Y5PxlqyHzNFghi3jtO/bwcCmqIxvkfYdC2iH0vLQuBMHuXKYximpL9LlwBEoX5njDv7K
	GwBvVITko7Wf/iv6bvet/Vxj3f1dPBOl2AnFPQwken8MmcdpZp4GB36iKl9bFtKygZoYRaN38eJ
	bYH1B3A8Sx+WRoNw9jb8NnYwVvWnkrB4RWLqxszK1LsBPO3YqPNXf0FhuHRReCVQ2KFx83RIt+E
	Nshb7E7+DFbG7Hgw+gkB/uQ9TU+f2dpw3Et01UfI41IdTgNt2IWioJkVCqpcGaDmE3KJt/SLuf/
	6XXH+yMEflc3WA0tlK4Xa1yEob6gMBoxfBILjQARlMjv9a3t3zl/VJpKg52z7VBszM032nIgKFp
	qa7GxHLiinbBPa2HCHV8uFCYPClZp6AZe9vONxFFA3VuYn6RmK+xQ1AtCIIDkhySWr21ckwYcB5
	PWxjth1NBgb7TKWG500ulk+7zgc10Jv6znOfXEAUCp7Eh2nxOP7HBw0cdaySkL0dJpS6LHmTRxJ
	RPjigYrqF8MJ2mOBF8m4a6q1go4fCDQk9l/LuPWSEEoqHl41TY9oI9MlU1zqCH3beSpGvxq36ZH
	PntM5eaKct4/95T0N1VSJzc3qwNiNPXdFuxTrjqqLYMwlxw1MCHgxzhkz7wu/kBVze962qV6mtC
	G1GhsEouc804jJUU9e1ex3LinGIO8xzwt97rIB3Wf1iV6edDSL9B8b1FtJe4qoxwaqrm3UNBpZH
	IU9PaTwx/SygUcQkrt3rhc=
X-Received: by 2002:a05:690e:43d4:b0:67c:1d73:fd3d with SMTP id 956f58d0204a3-67f72473ec2mr2140638d50.108.1796530514443;
        Sat, 05 Dec 2026 20:15:14 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm2855553d50.18.2026.12.05.20.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:13 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:11 -0800
Message-ID: <3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name>
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/3] kho: leave inherited bootmem alone if the handover
 fails
To: rppt@kernel.org,
    tatashin@kernel.org,
    pratyush@kernel.org
Cc: pasha.tatashin@soleen.com,
    graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 59DFBC0009
X-Stat-Signature: bp7iy9tbuaxmrtzzu6k34q8kcbmt7ym9
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796530515-292018
X-HE-Meta: U2FsdGVkX1+NK4LfXxn9gLAxOqSBS97BMmnrF/FbjaqWzhYYJI+STyTTmc1x24lv7iIOjczLyrBdtmEbUloiDtBxPuFwPxjWNfpJNkulFY+L8zJBWVtflI8wNBShzFelXIyimaAtzWb6i+x50mHV+vf0t69U1AcL6QX9sR6jAJPcb9Ur0zSsluIgyK4ZtB94B7pr7BB22OeeHrYpfLnvA5xA0VORxEl11+igWEUOUTn4rzt6nIKwghv/8CMjSU/fdXvsF4kKL2yt6paL/XMZQJYEqLRTRX3s6gz+qFzmTwKJFzS2ALY9u5SPGktxeYBaSl4L6h7Cc6VfVVeVEJrh2ZvcKGiIdbI/4RLvXqnncDfXKNJRoYVButTGZIrt/aCTkFY7/iKQlU+CvTOypg7Fwhb+DNssvhbi1WX+FTnxanr0lwygTGlqhGu8dppjwKbZGekTy373GrpyGSUGr/03TkSrwV5C4NULA6YRhrXxbzUkbxVHZTip+9+N+K8csEPK5G9WBI1bTYhLRIWNBKVuodlZYZOtl7X1MM1ZKfZrTcx97NpocjeIq6C79lOoc62dfB7s1/PyzKdihHKl8eD6BzY/Q/e747/VMEkrI5Ias9xm07XF5BppuXZmK0W9VzGy/VSRyYyMAvb2hrSc8DeO4N/Cg6K04eMsx8ziHpgZEOcpvQwrJY7NEIUUq45rRgc1y9Kvrr8L/jGPWqaYuduKO4tkIH+cKrIrq6j1B8bpBoZGUVO2cBKEc59LBM3/B9Dsgske4HZ30smSO/mZKGju1PBpRLBw2a6A5BoQsr+76jtYT7AJVx0rhJ0nRInnrO7q4GSMKgvcU5DSRZpQ7MQ0haeyEpPoC7UjbxsvUfnIZ+S8Id4jwNue1fIu2zryZvPLQ6NvIEQBUjw6Xo8GXD9XoHeELltHXJz8wRJWlZ4rcD2u2sh3+uHqZb8T7yvqEdc8ZH01IARALu9eWP+FIvh
 HmCt9WU8
 orXIxOfK1weqEXkwzm/msQRMT6MJZCbWLabgn6ytbzXBvtZmAdTRKbg4VhvoRqOOi7AiiSRhWOrQfwIT+3iRMbBnKMjDc9DqL56N8OiAhTUge4rAVUyxKLFoYVuh3MU9syvMWvcBcVqv2zZ4EQbC0yPcH8sMsNl5dW5sjzpyuyQB7Wfds/hOLeSj0sE3zefXrAXA7nM9W/bQgaG08cjbZAM0eGIR4MQwWHrFWmFieQdnlyL68roGIesgLCo6w8VLlcGDgmQ1XXc+1/K2egpAgJVbTWXvPD90FuBS373p4FlzZaiAcokAIrGjnOQ9NdK8xbYYNwb2l8pyol1Waf+MTOKli4GxH1l3QKwW+n7TRPSynd2NNeOQ3Q/udnAhnJW2UiY0AAy9IfJrYwXl74dzuTbJsQHlkd9MVO/GTfzacBmxv3QygVc8yckFNAkl2/KZLiR6TovcnqXY5riJEiqzdfltvCRrusCbMYDVAk5+dKpiQD+ex27TvzEX/KDj+ycsIzWnYiadprq5XU9ROYeiZ7niNiBtlk+xokkBcJ3BcS+kJpnKWpda0MUuoCj+qltQngEK+pX/F6f0A85GgWgdmT9l+ipTlChhm84DIAR1VxphwH7hszhaG/ozjIG0AToK9XeZNjdv7aSASqMk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a cold boot, kho_reserve_bootmem() reserves the bootmem areas in
memblock, and kho_init() later releases them to the page allocator as
CMA. A kernel that was handed its bootmem areas by the previous kernel
boots out of them instead. kho_init() must leave them alone.

kho_init() tells the two cases apart by whether there is a handover
FDT. That doesn't work if kho_mem_retrieve() fails. It clears
kho_in.fdt_phys so that KHO users don't treat the boot as a KHO boot,
but the bootmem areas are still the inherited ones. kho_init() would
then run init_cma_reserved_pageblock() over memory that is in use.

Nothing makes kho_mem_retrieve() fail at the moment, but the next
patch does. Test kho_in.bootmem_phys instead, which is only set if the
bootmem areas were inherited.

It doesn't always stay set, though. kho_memory_init_early() has an
error path that drops the handover as well, and it clears
kho_in.bootmem_phys too, since kho_memory_init() uses that to choose
between retrieving the handover and reserving new bootmem areas.
Nothing should reach that path either, but let's leave
kho_in.bootmem_phys set there, and set kho_bootmem before anything in
kho_memory_init_early() can fail, as kho_bootmem_overlap() still reads
it afterwards. kho_memory_init() now retrieves the handover if
is_kho_boot() says there is one, and otherwise only reserves new
bootmem areas if none were inherited, as the kernel is still
allocating out of the inherited ones.

The next patch is only safe with this one applied, so this has the
same Fixes: tag to make sure that a backport doesn't go out without it.

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 39 +++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 342099d4dea2..959413599073 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1928,10 +1928,15 @@ static __init int kho_init(void)
 	if (err)
 		goto err_free_fdt;
 
-	if (fdt) {
+	if (fdt)
 		kho_in_debugfs_init(&kho_in.dbg, fdt);
+
+	/*
+	 * If we booted from the inherited bootmem, this kernel is already
+	 * using it, so leave it alone even if the handover failed.
+	 */
+	if (kho_in.bootmem_phys)
 		return 0;
-	}
 
 	for (int i = 0; i < kho_bootmem_cnt; i++) {
 		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
@@ -1986,21 +1991,12 @@ void __init kho_memory_init_early(void)
 	if (!is_kho_boot())
 		return;
 
-	/*
-	 * kho_get_mem_map() should always succeed. If it fails, kho_populate()
-	 * catches that and never sets kho_in.bootmem_phys, which stops memory
-	 * retrieval.
-	 */
+	kho_bootmem = phys_to_virt(kho_in.bootmem_phys);
+
 	mem_map = kho_get_mem_map(fdt);
 	if (WARN_ON(!mem_map))
 		goto err;
 
-	/*
-	 * kho_bootmem_overlap() needs kho_bootmem to be initialized. It is used
-	 * by free_area_init() on KHO boots, so initialize it early.
-	 */
-	kho_bootmem = phys_to_virt(kho_in.bootmem_phys);
-
 	if (kho_radix_init_tree(&kho_in.radix_tree, mem_map))
 		goto err;
 
@@ -2010,11 +2006,11 @@ void __init kho_memory_init_early(void)
 
 err:
 	/*
-	 * Failed to initialize preserved memory radix tree. Clear FDT
-	 * and bootmem so KHO users don't treat it as a KHO boot.
+	 * Failed to set up preserved memory. Clear FDT so KHO users don't treat
+	 * it as a KHO boot. kho_in.bootmem_phys stays set, as this kernel is
+	 * still running out of the inherited bootmem.
 	 */
 	kho_in.fdt_phys = 0;
-	kho_in.bootmem_phys = 0;
 }
 
 void __init kho_memory_init(void)
@@ -2025,9 +2021,16 @@ void __init kho_memory_init(void)
 		return;
 	}
 
-	if (kho_in.bootmem_phys)
+	if (is_kho_boot()) {
 		kho_mem_retrieve();
-	else
+		return;
+	}
+
+	/*
+	 * If the handover failed, this kernel is still running out of the
+	 * inherited bootmem. Only reserve new areas if there is none.
+	 */
+	if (!kho_in.bootmem_phys)
 		kho_reserve_bootmem();
 }
 
-- 
2.56.1



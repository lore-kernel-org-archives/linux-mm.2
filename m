Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59D7C606A326
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KQl9EJDo
Received: by kanga.kvack.org (Postfix)
	id 6EAC66B05B0; Sat, 28 Nov 2026 13:22:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69B376B05B1; Sat, 28 Nov 2026 13:22:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58B516B05B2; Sat, 28 Nov 2026 13:22:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 264546B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:22:52 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A8CEDC0718
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:22:51 +0000 (UTC)
X-FDA: 85485348942.05.951F3AA
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	by imf24.hostedemail.com (Postfix) with ESMTP id B116B180007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:22:49 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=KQl9EJDo;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890170;
	b=gdDZ7rPl9UQzO6EFsQfSzxa9BNEH4YIGLGTJ6cwtgVWUgAn0mXChkNKMCm7xuXIsHKJ1ku
	J2DLO0+rch/1aNUlirDpvr/hdnAm3CqUlg+40YXfnRnshpvcXdJBKgUAb3rmsudvGA6Lon
	yd5L9JP9sEqRkVH0fphKBrdAAH/qxBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=aV005nlXwa4FadjJiJVdiBlTfLpXomA4NMKCwUnRk8c=;
	b=HDAJpk3NkfkbmmsUIiPv6EhZAiQliRc+moQ95suo9U5xOFV4EdKg7puscr+3spahSzcKf8
	SSLVRnVKYCtW+ajVORD68H0n5nkHbPPb+cTMY8WEuBF39RsaMKtxd0uFHOYtuIur0YAdQ9
	d+N6aUAxE4XQVHPPox5AhMDqfVMD0us=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=KQl9EJDo;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b503e2a87bso93227567b3.3
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890169; x=1796494969; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aV005nlXwa4FadjJiJVdiBlTfLpXomA4NMKCwUnRk8c=;
        b=KQl9EJDoiRkjGapCiOOZzl+gTGz7O4HbZifVYlyzpKTWLxtd5b/GOyYch7vlWYLl5y
         TwQ9+OVoq6pNjZa3tvWKEd8iJWucHNyDKVtNgEvWGJzRZmDAuzErCNjH6+9ixeiCYHXC
         7s8y4n/pO8xK4e2MgwJHKdpPRnmXOnAAkzbTI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890169; x=1796494969;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aV005nlXwa4FadjJiJVdiBlTfLpXomA4NMKCwUnRk8c=;
        b=avfiANepT2m3ZgaIk217RwChQwkL5Dw3stF3SduwQFgpqzh3YqO4fuE14iUAvSPYZi
         rlmOSFFzXW2SItYRcwMb5bI5xkGTedwPhpOLglpkNqfJZYTIlcBr1BYET70TQ3+tYQ3l
         YaaSw0/GvA0NMtfmqiNUlB9YjnX0bWywwqVQoodGz1/LulWik8ZinjW6TdtK41r308ZM
         1Fg1CdBdKeeL3JjDslrShv2VTwIlqA5Sjcj2NshwBtufUbrwCHUXWyy/8nW0NMsOYAMD
         npF2h37bjnZk+L8EADrqsigvQRUZx+MKprxoSa9LkF72zGhCRG544gQpio5gDfOb2sz/
         yP/g==
X-Forwarded-Encrypted: i=1; AL+hErF2xj63eiFA3T/UEX44LVf6NRKgMhDxvYPSywByM/zR9A15VF1PsEPid1xly6frmBlbSjc6KWTjHQ==@kvack.org
X-Gm-Message-State: APuU4Z9q7GYxlOo6XoeDrZcjHxu2Tef1VgPZOqKcjQcZPeozaxx1FfyR
	fvu8rZoZKIt72bFClFTxvk6GJrEo2rPGFCe7FamVLz3cmeZnan0pSoIlYJMAkBixqSo=
X-Gm-Gg: AZFdTZfXs79YrT7ZXc7nvcDec4LbsP9M/4dZ3QVRqga8OkAlIz8oyq1fdjl2OtbmpOj
	hXRO0YceLAwxFt24WTWQyvWxBpFynqWzKkmqO87DzbGRYRv9d/jud37siXTxsXa5e0BdVvEW83s
	ealIEyEFPxLDQQUQl16Ip51mJcd6xJ38tNUH6fcme2le5Vk3b/u0zDqtx0KW6jYDffYRy7FkxXV
	2D4/difY+iyRd+xykfyKSBqjceEDCMJsi05CjvpU0LdmNPY6OgDRwbWJhizz4HWi1LMJ//1spHR
	G99+sfbOte9jgGSy10imP7fDJTah1eZgOAWIzU4WClHkcYNBb6z4HIbzHRydPr7cIz2oFVHHz0Y
	c+e+YPT4qHtOyHq56cGY1yVnUCE2F09v8eqCgSYLt4sDfEPBKyNJEtXo3lSg2EtguBvSNaYkM38
	+FbBmYSKPOZSi98liD+l4RjIXJfX19IUCrjyBGJzVCpRn23R4DS17jk+Dv0WHZo/+2cQ1GBwdIB
	brdLwzXCBqZ5qFosagbLnMY3gNGZ8Pq48ngClthKZbyszbsdSm5UPiNSVjwZTqPxGJ1e3t2zICP
	YsWzW63u2Sa/My/r7XClCx+0DC0do4PdKjhlIS9uUvXWyv4qENDivRzXPq/Q5nLDAvSzSWUz5ip
	E+LsDfdgDOlJq3Gu1NnbTnMxRNkuOffCo9AfS4SnTscnn4G8CKFdMx+P6VOaOVofV3EoilRCCY0
	kngf0GZMEPkUXnFBEWTP9DA/HM+kbviCzZSFLj57gzJQDdv6QOubYFUR/kdhu6pAEisc03Z13T/
	3Z4QdwHwVcwt7TLpCWUxg0=
X-Received: by 2002:a05:690c:e3d2:b0:8b4:f326:c4e3 with SMTP id 00721157ae682-8b5204afe1amr116815887b3.39.1795890168721;
        Sat, 28 Nov 2026 10:22:48 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520330e86sm110398447b3.38.2026.11.28.10.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:22:47 -0800 (PST)
Date: Sat, 28 Nov 2026 10:22:46 -0800
Message-ID: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2] kfence: don't allow static keys mode on x86
To: Alexander Potapenko <glider@google.com>,
    Marco Elver <elver@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>,
    Andrew Morton <akpm@linux-foundation.org>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    kasan-dev@googlegroups.com,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: a8f5ur55jqnimw1rwztmym7o7hageu4c
X-Rspamd-Queue-Id: B116B180007
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795890169-54323
X-HE-Meta: U2FsdGVkX1+MNcaIoAq8eqzw+76L/CZSfCk6LT5mJnduqr5sjeR0f0ptfrMGuB38Qtqg/bZ4V5klnhAUNEladY3z1h51jreZfDPAr4GcRIWpjHOw9Ep4Gh97We4kxRzkQx7yuXIrqUIOAVr72wg+c8Cwk6p8CkD//LALPAoTPMJsKQLEySjMW/80vsT86ov6x5QOWVgG4/OVinsxze4vaADlfYlGPBm7+C6VgrfGG2wPPYyctwt64bPwDeKG1jGrx+dMC2OulTTKjYmMBWrnBxfBsmj1G5EUrv5LmPSbsgbr4f0IPNNE8P3cESAGUcuUvtd8R6S/O+0HZMben8BI59kFIUcVbDEIzkQhPfxaRTs/hFnOJXXT7JT6SJ0vr9Uf67G4wkVvuA30Njs0qqbfS011o+eEwvM1L3rd8CwqVfIKI54qbgVMswL3etC+tNKg9dLvnGZ/DO5AXmvREGdMfQkoXGUsL2jrd7bEJZsIrFcI/A2u58iW9QPeecYX1wdRhuHGXgXw2/E02IKX3TcW6Hyrrp+MVW0snzizif/shfbTndJkZ+lv55rjjSK/Wsg3igcRvjlWtpi42VBZ8ErrUphoYa/t4BWA/4TwWc0sicTGXsK2OmfwTrDW+1l8fWvqP7zH6V7dkowurzXlpYtGhMRwgLw0B1vFZqPHnHEhMGZbK+3BQ6bCgojzJjMeaDj7NzoYge2SFDOMR+2hQP6wsxsr558CW0E9T/f1vGOvm3Usd/TnaVkMz6gASR/5nNY/02fSiFRMJewCWr0Sej2FNRJ5h02RQxmMBkiJLo5OjLQT/t23YXYtR87IHB9qFv1gTeuY4b4h1s3BgM90sPe+hRfE/0UZNCl1hdXEqm2A34CuL40bMYExUKKJ5dvOZLGPe3KhVjjyBlRS/yJT3+coLFzC7fnQyXJM6gWP+IyGx3/kfSitfF37aP2QCCFyZv8vokmid7Rm50GAV0WxDPX
 0Hb4ypMo
 gYCSsjpRVZm5XLPePynfrPC191DqPA71kxRgjxOln19iqzNht+JojqIgcu/OMmPA/eygExfSaNdyPN6y/ZHpB3+7aedoMYeEW1R5lW4eTTVUVReuOhx8XxHmqG+cUdcgFR99bAyz1ENIxjYgs+Vedbzv3Lm14yMoOMjCTqsHeUVEQnUqnvmFYyLfpsKFaT8yzWF/QORVv7IFOGLZJqV/ux0pxGnoSUSDe1FIbceTr41Z/3eYzuKXc+g9WNoa1BUREWbvtVXEUbcODc4PZ8Z0sT1g9MHTH+NPKYegcKiZ9MRLyvrTTrjTwJg3h92OsK5unXPwN0GXBq03PubGSXaheJZYDa41leF1uGfY8KbhTiyBcAZhJGJ9n7/OAed61c7MhNr0Juj1S5ZcQKjva6qpXeyX27iL1dz4OOMSLMebEZzWSZVuDRx3jwNC/ZuvrWysJb5RkXZg8kX5tV6USQV6049RcwxnZb5Hz4R6lHiF008hEeZM1Lr0xguQDqabZv2Uu+b/HoG9leFpUZFQLiRWEDUzSwPi5eZyQuTU4//9bS1JiXV6PnmfleJZJ6t89RzcwzZYQRM3LbMjFM4Bx+ZYFrPbQs/omVJvXh56fwJSJ0Y+Na9MeAANwuG1ks72Ci41pV4nKu8KCcu0+FoiFQ1Cuk4zrL+INvDVm/MG4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KFENCE can gate allocations by toggling a static key for each sample, or
by leaving the key enabled and checking an allocation gate. Static keys
mode saves a load and compare per allocation, but sends IPIs to all CPUs
each time it toggles the key, which is twice per sample interval.

On x86 the saving is too small to be worth that. In an 8 CPU x86 VM, a
kmem_cache_alloc()/kmem_cache_free() pair takes 8.0ns in static keys
mode, which is the same as with KFENCE off. With the dynamic branch it
takes 8.4ns. A kmalloc()/kfree() pair takes 13.3ns in all three.

So static keys mode saves about half a nanosecond per allocation at
best. At a million allocations a second on a CPU, that accounts for
0.05% of it. Toggling the key, on the other hand, takes milliseconds on
machines with hundreds of CPUs and can hurt tail latencies, which is why
commit 4f612ed3f748 ("kfence: default to dynamic branch instead of
static keys mode") made the dynamic branch the default.

Given this, let's stop offering CONFIG_KFENCE_STATIC_KEYS on x86. x86
configs that have it set will get the dynamic branch from now on. Other
architectures keep the option for now, because we don't have numbers for
them yet.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
v1 at https://lore.kernel.org/r/auA7FdubFEDVPB7v@chrisdown.name

v2: Drop the boot parameter and stop offering CONFIG_KFENCE_STATIC_KEYS
    on x86 instead (Marco)

 Documentation/dev-tools/kfence.rst | 3 ++-
 lib/Kconfig.kfence                 | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/dev-tools/kfence.rst b/Documentation/dev-tools/kfence.rst
index b03d1201ddae..88acca8a00e6 100644
--- a/Documentation/dev-tools/kfence.rst
+++ b/Documentation/dev-tools/kfence.rst
@@ -264,7 +264,8 @@ through the main allocator's fast-path by relying on static branches via the
 static keys infrastructure. The static branch is toggled to redirect the
 allocation to KFENCE. Depending on sample interval, target workloads, and
 system architecture, this may perform better than the simple dynamic branch.
-Careful benchmarking is recommended.
+Careful benchmarking is recommended. This option is not available on x86, where
+it saves too little to be worth the IPIs that toggling the static branch sends.
 
 KFENCE objects each reside on a dedicated page, at either the left or right
 page boundaries selected at random. The pages to the left and right of the
diff --git a/lib/Kconfig.kfence b/lib/Kconfig.kfence
index 6fbbebec683a..0b11010934b6 100644
--- a/lib/Kconfig.kfence
+++ b/lib/Kconfig.kfence
@@ -60,6 +60,7 @@ config KFENCE_DEFERRABLE
 config KFENCE_STATIC_KEYS
 	bool "Use static keys to set up allocations" if EXPERT
 	depends on JUMP_LABEL
+	depends on !X86 # Saves too little to be worth the IPI broadcasts
 	help
 	  Use static keys (static branches) to set up KFENCE allocations. This
 	  option is only recommended when using very large sample intervals, or

base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.56.1



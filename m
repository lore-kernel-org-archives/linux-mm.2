Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC6A9606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iwED7YK7
Received: by kanga.kvack.org (Postfix)
	id 449856B05BF; Fri, 11 Dec 2026 14:05:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 410666B05C0; Fri, 11 Dec 2026 14:05:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E86D6B05C1; Fri, 11 Dec 2026 14:05:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EAEE76B05BF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:05:05 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7A4BF140ADA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:05 +0000 (UTC)
X-FDA: 85532629770.15.35F162A
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf29.hostedemail.com (Postfix) with ESMTP id ACE3D120011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:03 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=iwED7YK7;
	spf=pass (imf29.hostedemail.com: domain of 3XkkcawUKCMEw0vzpnvvnsl.jvtspu14-ttr2hjr.vyn@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3XkkcawUKCMEw0vzpnvvnsl.jvtspu14-ttr2hjr.vyn@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015903;
	b=RFdVI4+cwpFeHwchoOCRz1lECi1+0eaGgTNbhsGsLurJQkQXkYseS/h8jnmTUt3Eb7vxvF
	tcBYRxo+OWoXFTn0FIL7YJPXPkUmHaEsZAmFVHh/FI5re0y+TFw/ML4ZQ8JKXsdRtwPgoG
	OZpm4TpGruwzNifuqRLSraVK+CHyBcA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015903;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uKYUV8av6lb9JbObySzQ7tPEhJvrg/Xo/wO1XLjcWB0=;
	b=exuYx1qvCnUq6YwURliEnkWTZ55YvDjCJ0pEPhi0yBF1SPh11C3tLlMfqql8aJ4+6vFE2B
	85imvg6cty82Jn2hmIWcfqxUTzbkMD1hF0aFzQerfaKFlI6kwt5245Ll64aEaBDbWpq3Cx
	XlUIUuFPxR+4Zvq1h6GHjvjlKdvSsDE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=iwED7YK7;
	spf=pass (imf29.hostedemail.com: domain of 3XkkcawUKCMEw0vzpnvvnsl.jvtspu14-ttr2hjr.vyn@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3XkkcawUKCMEw0vzpnvvnsl.jvtspu14-ttr2hjr.vyn@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5276e8e301so69193666b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015902; x=1797620702; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uKYUV8av6lb9JbObySzQ7tPEhJvrg/Xo/wO1XLjcWB0=;
        b=iwED7YK79BzggLGHc9KeuNGOjHgKzhWJHU+JGQL5Mms7BzLSpimwYeMgvbD31b6zqi
         4VATwGwrF4ReKrOLD+x8BG3m/JhJGDdYV5SRfJasjck0fzFNHb9PhxoIVD1REXedh5BN
         3sg4Fl5rq/D+JBuUoUrM16+WdgeBJmAt5VV2lZv/0G0sTKjR0IhekM5CWAV8JTRaUGHz
         vLh7tfnDdLHvLCDZKOxFgd5/+Z4+Vz18zGmqzCIRBOx0Jq7u2jLXZdumTtXfB4ac9Kmi
         F4I5WYukcAkad1R2Q1vOq/tCyNGwsfl7eKhyERPRAhiSHT7f3NXlAIRdlHkNOGWHNeTG
         Rn1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015902; x=1797620702;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKYUV8av6lb9JbObySzQ7tPEhJvrg/Xo/wO1XLjcWB0=;
        b=BpMmvZcvA0tBo28pChKzptwW6Je6Ys2jA5q6ShP2s4XV65wcZHPxJ5Z+i4HMsCc4mm
         klLwUhcgWL7pXRfwFEhSt5ZjvO7+hrrV8DFD7Yn3ouBL0KAf1ox0DNXiAGt7ysLec+CH
         ljPKinohZoEMVh7L86DPZ/+h8Iqt9EKjK7HLVoz8vyW9iw2TW6RsySqyFHybnKUbSj2a
         ++69Bag+uL1cJa5K0BGGHN34AwaQBkHUbznNswxTEs1njNDBtjLhUiApV14w4l2Zvtpr
         D/uDFAZnYibtEqJpiBeo8ousFUurhWaqvdfDv+BVH8FWhX02XZBLDAKdIBwxYLJyU6EP
         VKFQ==
X-Forwarded-Encrypted: i=1; AL+hErG+yvjvt7xAJYfV59PJ+BUWSXYmTY+Ikrzt17Jio/4y/sNPgOK1DS6MvXZhKXYB4IN0QxkQutboYQ==@kvack.org
X-Gm-Message-State: APuU4Z9pwpPfT7w8SRkOGDn1bR2RbuQOeGOsuPTTnIQjrYl0X7bt5bAl
	heEpkowYWrPtiG5b6PBGeJ5pbc5hUAF6eb/YDr9K9RjLoPVp0qJROfZg8oNtbn5R0WOLozOyjJn
	jOw==
X-Received: from ejej12.prod.google.com ([2002:a17:906:2a0c:b0:c55:7df8:cb24])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:9490:b0:c55:90dd:4ab2
 with SMTP id a640c23a62f3a-c55d0cc2dcamr294716766b.3.1797015902171; Fri, 11
 Dec 2026 11:05:02 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:55 +0100
In-Reply-To: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-3-ed7a0adbd1cd@google.com>
Subject: [PATCH 3/5] mm/vmalloc: fix reliance on KASAN when kasan.vmalloc=off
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: ACE3D120011
X-Rspam-User:
X-Stat-Signature: tdtrzuk45qy1nco8w59s8uye9ksotfst
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797015903-960963
X-HE-Meta: U2FsdGVkX185VOtSr7KjeSpUu7a/3rlTMMOMgnosZjDv0XZDGkH/lgJoiOh4fY+cumWKcVC7Z/CKBWTv352PV27e5p+i8S8TN/Qm8mK0PSlDG8xIjdAOcFd2lTwBW4QKupOLAXoTLM1x4NET/PN/7x9FwojKOZ5A8VF4xvGbs1Ul5YyiAdqTkx9dIGGq5Q7PzZCGQ96SlP8pm+Kni4cJXfK4bIxrsaNTV8to+j3MiTgv2gEOUXg2kdzPYCZJyDWDcYONxp2Envq9FSNE5fdwYW8BxDuTt1LM5NeeVeIWHeraRDVVaXM/Zf5MizPAgJGc1eF/aSCFh4G2xtm4sDf8lzyTTIbwKDh23TRbsaQPCtlfJrvsECQ1Ljw+3hdUHYarYXNcNlA7Ay7zmsC9IWE/B5I1OlS+Uqxt+dBFWm1xEgqONmQTZni7DHzo8BQbmJIo66xH+MbZEgLdjkzkdvnBT94d5A94+h9Y5Vz/YO+d/vT5hg6ldf1QdcOr5HfYNVuT2ghxASorE4XY7EjSCVYzifveHFn400sJXH4/sH7U4SxwQvmPRo5w8hSbOZABUY2fLlSn4jc/DOaFhVrPnowDShdY4BHvG9k2iu8ULSbaoiBwR2Ss1Gji+q3BLj0qJkZEDRlh2ojdw1lU/oRMqgLSLLBk0zja/ng+bNTMSxeOJf7/KEc8a5rxu3C2ogj3+Jq7oQ9l0hvOmx6GmjEAK+QXXBAiIbwRw7cOWtVO3iZ+12PckAlgFfbfsIy3TeLJs5Gp9b+SolCznlF2v0TkxoW9wA7om9n123QMziiLukGCItzqgVvxqYe0X5WDp/5ztRrLBCgmaUlX67feh6gEv0Y76CGzwvx78q0bytp/6z2OHE4sqdFlflmxrVqsVJjfQ8BXWUPJ4v8j6PIH78AOBtIgvBb4Jtbdg4XOV/9xfwsQfJ05wgsz54XRIIDDUrfW68gSD76SxtNWOOjok5mNu50
 o78jaf4O
 UxW0fHtN6vVecilCQFyBzBaeokF4fGpdlHmIrudeEovThT6210qdVcrlDF3YcD27nlSrNvzfnY7T0UBsevqDw45Aj5aKIvdRAJ94Wt4QUCBHPfmdskl9OoF9Mh4e8Z1UesngtR/DVUu6YNxQTIOcSGibI9nZ1g6hc0MivIH5Hz9w8TnYZ048uIL1apCJf3F2IWQfM11w89m5uO/c/PNz7WjrqBewtfD6VmE1Fbk9cHmnXyRG5eaFbR+R7NZzlBWB2dw1DH7YOp+XzmY22sdOXjC+GdC/lVCnGUF67ckXcgwm/lkph6AiPxqeELyTJYsYmun6de+NgOqR+Zo2Qv69tSRTEuyAjdjfmTvciWLPZBiRBThLB2U9+CUwyf6YmpJKpT0c6Y8a3GAZf2xFyRfbCCauK/gv2MEB6udsrdbTRysj+UDlhwZSgo7MOPFZu92W1JAH3/SauKZT7/1sv/PVGrvwKRVovRqtva0336U7ZrPGCYLDUQU7K+dhwmQWIw0Q9TZTB/qQ4NCMmkOUxQLeANwP8aqD2qpdKgTEzO67N3wkmMHNo3ot2Gtjl0bOHcgnGXAzX+SQfEwUVObK3WaNuYTIU/wdack64blLBnATwPdEhhdMqiIdfCxZMVLkJ+/wSXc6iOpB9kZ/8FZLezYM/org87v2k2eC6RyOcJhf0NVhplbIkqBAyqOAjSUJphKrkHxBLNlFUEzlgZBxL8Reoix/V/tTbTOKNFG1b/CgYh69jflsS+BlitkD9KxsesCFqFgbahA/+GBF7S9GYdovsSdq0psDOMW3jKdywf1MGjqCIizCNOur3CBGWbhLsRuW4IOUR5E092JyLuZ9ZBGIAf+nrAE2CezFdbKD+5SFkmOILUOY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_KASAN_HW_TAGS active, __vmalloc_node_range_noprof()
instructs the page allocator to skip zeroing and tagging (__GFP_SKIP_ZERO
and __GFP_SKIP_KASAN), delegating that work to kasan_unpoison_vmalloc()
to avoid successive passes and tag conflicts.

However, it does so unconditionally even when !CONFIG_KASAN_VMALLOC or
kasan.vmalloc=3Doff, causing several issues:

1. When !CONFIG_KASAN_VMALLOC, kasan_unpoison_vmalloc() is a no-op stub,
   so pages are never zeroed, even when __GFP_ZERO or init_on_alloc=3D1

2. When kasan.vmalloc=3Doff, init_vmalloc_pages() misses huge-page slack
   as it only zeroes PAGE_ALIGN(size) rather than all area->nr_pages

3. Mappings are always arch_vmap_pgprot_tagged() even though disabling
   vmalloc tagging makes it unnecessary

Fix this with the much more straightforward logic: vmalloc delegates
page initialization to its KASAN hook (mapping allocated pages tagged)
only when kasan.vmalloc=3Don and otherwise relies on the page allocator.

Remove the now unused init_vmalloc_pages().

Note that without vmalloc tagging, the page allocator now tags the
physical pages backing vmalloc allocations, so linear-map accesses via
page_address() are tag-checked just like non-VM_ALLOC mappings or
regular page_alloc allocations.

Fixes: 23689e91fb22 ("kasan, vmalloc: add vmalloc tagging for HW_TAGS")
Fixes: 6c2f761dad78 ("kasan: fix zeroing vmalloc memory with HW_TAGS")
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 16 +---------------
 mm/vmalloc.c       |  3 +++
 2 files changed, 4 insertions(+), 15 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index a848eb2f9910..4e647ded035a 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -305,28 +305,14 @@ static void unpoison_vmalloc_pages(const void *addr, =
u8 tag)
 	}
 }
=20
-static void init_vmalloc_pages(const void *start, unsigned long size)
-{
-	const void *addr;
-
-	for (addr =3D start; addr < start + size; addr +=3D PAGE_SIZE) {
-		struct page *page =3D vmalloc_to_page(addr);
-
-		clear_highpage_kasan_tagged(page);
-	}
-}
-
 void *__kasan_unpoison_vmalloc(const void *start, unsigned long size,
 				kasan_vmalloc_flags_t flags)
 {
 	u8 tag;
 	unsigned long redzone_start, redzone_size;
=20
-	if (!kasan_vmalloc_enabled()) {
-		if (flags & KASAN_VMALLOC_INIT)
-			init_vmalloc_pages(start, size);
+	if (!kasan_vmalloc_enabled())
 		return (void *)start;
-	}
=20
 	/*
 	 * Don't tag non-VM_ALLOC mappings, as:
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 941787791d09..e2df276660d4 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4201,6 +4201,9 @@ static inline bool should_skip_vmalloc_kasan(gfp_t fl=
ags)
 	if (!kasan_enabled())
 		return true;
=20
+	if (!kasan_vmalloc_enabled())
+		return true;
+
 	return flags & __GFP_SKIP_KASAN;
 }
=20

--=20
2.56.1.987.g2ec0ab4260-goog



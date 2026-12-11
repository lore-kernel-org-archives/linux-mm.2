Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B580606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P0jsVNvG
Received: by kanga.kvack.org (Postfix)
	id A8B1A6B05C1; Fri, 11 Dec 2026 14:05:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3C046B05C2; Fri, 11 Dec 2026 14:05:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92B026B05C3; Fri, 11 Dec 2026 14:05:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2380B6B05C1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:05:08 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A1C4F120B54
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:07 +0000 (UTC)
X-FDA: 85532629854.24.2936B05
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf19.hostedemail.com (Postfix) with ESMTP id D44951A001D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:05 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=P0jsVNvG;
	spf=pass (imf19.hostedemail.com: domain of 3YEkcawUKCMMy2x1rpxxpun.lxvurw36-vvt4jlt.x0p@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3YEkcawUKCMMy2x1rpxxpun.lxvurw36-vvt4jlt.x0p@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015905;
	b=8GVpbmcivYqZ9yfz5zX9GvY3fsFhuFHU5VUUODSgZfRHmd4M04BqZn4TGXUNeI1WLKN4D8
	3KZ1+ZDJOkrMx4/RoRng72zgEkVbEotqqVT1VaT/yG/Bu+EYEuqp4OURO3W32XJfKMjOR9
	Oq7lfMpa1Vd9Q8iioMC0bBYVWcvTKjA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015905;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Tbd5p6MJXDKXcAj1JnkNkZCMW6ygpeyFZK8Q/9Qh29w=;
	b=Kr5sv5FkPlrCQFr5TMFAuLLoqgRaXVxgvhUx9ezz5CykL46WfOKPGshLdQIi2MRSmla6RI
	KO/crsHXzoR3NRa861wkvaw/lUniebRLbr4FnJRId5ahHbKhAl9+f0fiufM2b12qq9kEHK
	7xEiGgT8PbJnnZ6PA60L0X9aYuPPw2A=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=P0jsVNvG;
	spf=pass (imf19.hostedemail.com: domain of 3YEkcawUKCMMy2x1rpxxpun.lxvurw36-vvt4jlt.x0p@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3YEkcawUKCMMy2x1rpxxpun.lxvurw36-vvt4jlt.x0p@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5276e8e301so69195666b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015904; x=1797620704; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tbd5p6MJXDKXcAj1JnkNkZCMW6ygpeyFZK8Q/9Qh29w=;
        b=P0jsVNvGRpV4PmfLW8rKkwScEbpM7ZQqVRUNB/ijBzumFzmbdU2ITK9TFlKsG7ATAG
         /9aAK8SKMJejmoN0H4/zBjguexnsYHZl7/dnIfnTXgogzC78vTlS8X3jCjLF3Mh5rKAa
         vZz9X4DxzrA7uGea44bhoC4KBBBcx2vus/wMywJI31Uqm2AmBjCC6MN+TEiIgCzHka2Q
         nMhsFcGXP+OjFDX7SQhGCKHMpW9gMqD7bxgktfsg4Tt1Lf47IE236huZxllv7IuNGImz
         LPz6q/Ia/sTlUY+ZnFhGI0ykcsHZkJ5zN2opkpH9+maTy2ktl4XyUyxIKegZPs2wqjlp
         cNtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015904; x=1797620704;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tbd5p6MJXDKXcAj1JnkNkZCMW6ygpeyFZK8Q/9Qh29w=;
        b=kwiIxGu8/GhUaoXzZnA7dyJM63jSenIvJYTpvcjMJjIBMn47PES8OJVdDSlk2xJv72
         pG5OYnKN27GexyhclkTOFL2XU5rRsbGYPqPPQvUGvoFxkkbOrFY1tC9Y8G/adKPhSCaj
         Bk4TYjta5UWdEv9XCRHp9QZr6em1CiUNNMWlxQGOrAu4zHDQv4pdAE8+n3XctBpV2qAC
         fBWiSmI9GcVMAdIehSLTvZYYd29XKk/nOijxiSjLTxhcVI9G+bJygijqyt9bBSX5Ed8M
         iool42lg4K6TyovYMzJn9e/vtILT8DZbivZ2TKk4nzo0ehLFOyFMXAD2xPH2Ah8xWZHk
         RRZw==
X-Forwarded-Encrypted: i=1; AL+hErHzp7euYr/5OIpppv2P8TIAAP7cxuz2j8YTayl5rULtO6+GwQS5ra/23+uf6oosEKF0tutLY6NfHw==@kvack.org
X-Gm-Message-State: APuU4Z/cUGMRO5uHleOyG68vZGb/R/jr19QhslNdIjSvfW6CEBHUDdUx
	iCCJ/27hD4yKz+bGXJKHegc4+0CrwV1H4ylp5Yj80dFkLgEK0H2CLE3OCI5lDkq2QBOKd1AabWX
	5Wg==
X-Received: from ejcdi4.prod.google.com ([2002:a17:906:7304:b0:c52:505c:7633])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:d05:b0:c34:c5e8:1dc5
 with SMTP id a640c23a62f3a-c55d112c29amr329441466b.20.1797015904255; Fri, 11
 Dec 2026 11:05:04 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:57 +0100
In-Reply-To: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-5-ed7a0adbd1cd@google.com>
Subject: [PATCH 5/5] kasan: check kasan_vmalloc_enabled() in hooks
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
X-Stat-Signature: 3a6wqrahz6sa65y3yjfomjzfiydc3z7p
X-Rspam-User:
X-Rspamd-Queue-Id: D44951A001D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797015905-735858
X-HE-Meta: U2FsdGVkX1+cQhV/x2Mgn2+mzKon69+Yw1Xiv4A51AO75E82yOmaD9g5sG/xGrB90RD+sgLS+J/2mrrfwPm7EuW6HyzEogz0TsgQ+zgY9tOJe5/EOUke1TQqE5Og3Crsy87AbdFBFfQGpSi+Xq/cQDUBtf/HJxdWSXN86s06N/ut9DyxUn54SUcey/9dq5W0LpR7dav/68wQOJHkzgNq4+KWEQTJMj6egUvpQ32KKEJb7NPwAC737hvh3jusqjRouePJgFclgAoC1hjCbRHdg1uv9PJ8CMBXLfnACXnQ2JDqPWLZNFzX2ECAj+JxqLllYoZ1qYNKGokuNR86m1tAl1T9S9N89RSty0WDdkg5ZunXA6Ws+t0c2o0kKbUR6jK9ETrH4M8uOHuNkn30gk642zhHdL5UO6zfQJQBmvN7HX+mT1CwubCdB1Rrhw8AYUtzvskYr1qQpcOSGOIJR+mKeLj49kmAxbHMlztbLeI73yLD8ROlMVVkOVRBqQgcGG6W1vRUoHVJ7/8GOOEDrhHHKlLfzKrnD8udIgah6o8XZ9TMF6jTCwzE0noVVDx7NgbsYjCnmWU+2MI/mLcBaKEaIM3NoyzsfkfLNK+l9YVzBEqVpKW6Io4H42fTq63B3VWym1mX6CmGxBXvphw7wGIpjl8sqRCzmApsd4p9mDMybMP9FG8mGY6DBcL169bnOS6dlYRk3ygf9dObEMUVbno2aw9EhldsvbgehEswNsKmvt8T56FPnUpesDk6NEiFJEZefV/aX1Nv+aPsJICL3+XS4B3BotESpyApD3hGaCxx69QtxT+d40hj3VcKSjc5zSF+h/bls4xJh29ExmLrapr9gz6ieGKc2+lQbTYDPSFiMopqIm+V/jwzPWqHDBfxW+lXqz1D3YlbANh9t9EZKDFDT8nNBtYggJ8ueXucSAHPsfcETLBPxn9HpGgv4QQDB+sYmKhgZ0AWFB+Faqg5KJb
 MJcK6IR/
 tOezWJVhSGwUo/oILBVvoz9loYVx38cJnZwnhuyDhrDZSk6NdRhgVPcHXPj9pyos+suylyvYpfPmEZdFEaBULmPCx8+H8kUjdn0wnBqaWkuIerKt3Gz0PNGg9Au3sI+22jaCau/aHc3SZ33bKJDnGja03y/u9aGF5tymvZnt23w4svdX6Uiu9q3xa9y8CLqYLE+oVT2f4vQdIY/NWw0Q3zJ1Qy184xXiR1Ui8E3/gGjIkpWpvLpqRAy3H11Jtww5QvqyY4QfOmRuQjlUKt5Z/jjHt69n7HvnBLgw2zwt3B5xw6O6des+muOxYbAzvPIVPJXXvArWLtKReoE5n4NPg7m6J8ATxzFyN4Z7AanzJ7JQpJ7Ciy/BfOtKQX52fngScYobrmfp7YI0bltESnZCgnATS8QMk6etvrdLYYRAb2VB2DuMoV0yEDU66KkA1ZPwalNzFw71+dNYLAC6y0qlF9w/YHMr3IYzKcomHyBv77OgVyYbHaL2CmeQpTz8qoKETo83FrKJekAeH5xSigdPm8XzaBJcYmoSs9ExDvFarWkIOU3bLEPSPLQ5KTRuXm4SwyeqAPxcK1o28ByqPxLkLVBDyzsrobMiL2AcPQtpEExWcgP7Ro0SEUCub7hzvYd0bnHmTYHj9bAoq58Scc6uwBn/54f7ADtoAzi1xngR/Y0+GSn+A8Xrj001f5oVBpnovMlXxNfAyig20jNx7vsTeINU5vpA9tHs0n07yJtfcGVYAOdvKTR/Dr4BJVKfQDkcBF4cvKgCeoI5MvFpaf0KLwp6D/kJG+2FCVp4tz4pE0hLdAk6pMbSWxNO8lGysX1noW0VmO39CjPTWavgTHnZr6cOdfX/Pca+0R4J2zqy6/bjYRayWcxu1nM+F1xVGIvQD+zZJFM2It6FCUhQCBjQJ93/fAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Harden the vmalloc hook wrappers by checking that vmalloc KASAN is
active, not just KASAN, which can have distinct states under
KASAN_HW_TAGS. Drop the now-redundant kasan_vmalloc_enabled() checks
from __kasan_unpoison_vmalloc() and __kasan_vrealloc().

This avoids out-of-line calls while introducing no functional changes as
kasan_vmalloc_enabled() is false without KASAN_VMALLOC, and otherwise
for non-HW_TAGS, is the previous kasan_enabled().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan.h | 8 ++++----
 mm/kasan/common.c     | 2 --
 mm/kasan/hw_tags.c    | 3 ---
 3 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index d0a297fe967e..942fc4dda0b3 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -625,7 +625,7 @@ static __always_inline void *kasan_unpoison_vmalloc(con=
st void *start,
 						unsigned long size,
 						kasan_vmalloc_flags_t flags)
 {
-	if (kasan_enabled())
+	if (kasan_vmalloc_enabled())
 		return __kasan_unpoison_vmalloc(start, size, flags);
 	return (void *)start;
 }
@@ -634,7 +634,7 @@ void __kasan_poison_vmalloc(const void *start, unsigned=
 long size);
 static __always_inline void kasan_poison_vmalloc(const void *start,
 						 unsigned long size)
 {
-	if (kasan_enabled())
+	if (kasan_vmalloc_enabled())
 		__kasan_poison_vmalloc(start, size);
 }
=20
@@ -644,7 +644,7 @@ static __always_inline void
 kasan_unpoison_vmap_areas(struct vm_struct **vms, int nr_vms,
 			  kasan_vmalloc_flags_t flags)
 {
-	if (kasan_enabled())
+	if (kasan_vmalloc_enabled())
 		__kasan_unpoison_vmap_areas(vms, nr_vms, flags);
 }
=20
@@ -655,7 +655,7 @@ static __always_inline void kasan_vrealloc(const void *=
addr,
 					   const struct vm_struct *vm,
 					   unsigned long new_size)
 {
-	if (kasan_enabled())
+	if (kasan_vmalloc_enabled())
 		__kasan_vrealloc(addr, vm, new_size);
 }
=20
diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 4fa5a6f439d7..b0df3a8d34ee 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -630,8 +630,6 @@ void __kasan_vrealloc(const void *addr, const struct vm=
_struct *vm,
 		if (IS_ENABLED(CONFIG_KASAN_HW_TAGS)) {
 			unsigned long poison_start, poison_end;
=20
-			if (!kasan_vmalloc_enabled())
-				return;
 			if (!(vm->flags & VM_ALLOC))
 				return;
 			if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index f6bc184bc4ae..4e1c2ff51305 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -305,9 +305,6 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	u8 tag;
 	unsigned long redzone_start, redzone_size;
=20
-	if (!kasan_vmalloc_enabled())
-		return (void *)start;
-
 	/*
 	 * Don't tag non-VM_ALLOC mappings, as:
 	 *

--=20
2.56.1.987.g2ec0ab4260-goog



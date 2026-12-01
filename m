Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37A28606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLXoEwyM
Received: by kanga.kvack.org (Postfix)
	id 6BC5D6B0605; Tue,  1 Dec 2026 11:00:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 645246B0608; Tue,  1 Dec 2026 11:00:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55BC46B0607; Tue,  1 Dec 2026 11:00:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C832B6B0606
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:00:18 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D209F40F13
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:17 +0000 (UTC)
X-FDA: 85495876074.26.C4095C0
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8F4661C0029
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:14 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MLXoEwyM;
	spf=pass (imf20.hostedemail.com: domain of 3De8OawUKCIYz3y2sqyyqvo.mywvsx47-wwu5kmu.y1q@flex--ptosi.bounces.google.com designates 209.85.208.71 as permitted sender) smtp.mailfrom=3De8OawUKCIYz3y2sqyyqvo.mywvsx47-wwu5kmu.y1q@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796140814;
	b=VX3T3wX4POWPQPwCN8rw/0I0v3/WFCWB1nrnf8uK8KLy+E39hLXzEDCC8v9pTllkbw2mDc
	c0basxosUgXWw96YhLnA4csKyIBWj9YEqJS4xG/0OZXD6aVJrz8GWufzaCxFPVwMtBYrbc
	coAs40Dx0+0lq8ft2LyjH+sd0v3d0Vo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796140814;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1N+Y6iZq5JDoG4LGQZ1CZKXbfUTffL0lPvi++uz9WmQ=;
	b=HAMZytuEI/vIZq+rvZlRWwkWLy42RNjQIKSPNT4h+ac9DK93x5oD3bqz1lA4v7Gk15/1oK
	mGECFMkof95fk9C+4PxWcZB/KpMPRe9SGMzjd5x24QgODE4BfWAcYjJKudpn+8BJCb0ANk
	feRZVrD+llG35FLLOQLOtfaRCaI7Tls=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MLXoEwyM;
	spf=pass (imf20.hostedemail.com: domain of 3De8OawUKCIYz3y2sqyyqvo.mywvsx47-wwu5kmu.y1q@flex--ptosi.bounces.google.com designates 209.85.208.71 as permitted sender) smtp.mailfrom=3De8OawUKCIYz3y2sqyyqvo.mywvsx47-wwu5kmu.y1q@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b85c9f9af9so4416386a12.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140813; x=1796745613; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1N+Y6iZq5JDoG4LGQZ1CZKXbfUTffL0lPvi++uz9WmQ=;
        b=MLXoEwyMpuy0h57tDy3ZC2aFNlzPipnh7U9PoitXgS6Tbg87VKDA/Jpu++XNuelnuI
         EKpfmvzuAPIVWa3GzAXwwVjBCVv+KAuRVcmxYjhmV916fA3AM0/yNj69vePwUKt6Jo4W
         oBVU+LJqS+9UABYyXkEtIj5IeJzLZrojSSGx7ktu98E1qbboHTQS1KbE4syhDkAHk1BZ
         a5eEK9MA5/bma3JetJhNhM4A9fUctGXIQtFe00NM9VghhvRARCW2zSnYy2ihEGVBIBEU
         E0oKmJ507jHK5f2NXOwQJAwl/KJRjPiElt/7Io5O8EmZvTXgFpDKEUaNLWgsA2BaWVgC
         lwLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140813; x=1796745613;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N+Y6iZq5JDoG4LGQZ1CZKXbfUTffL0lPvi++uz9WmQ=;
        b=D2oyDbtOzna5XMTozsKU96S0HS5QVT8OHT+vq1amrpj58vlv2dWuOWzWcQlLrkYPUS
         nqfZEHYCoIeGca+uvj6uOnQb+RMiGy3H2gtf+urMEFqbGR9jV/M9wj9W+lFwXa6fxg70
         HYKY9cT5L8b/FOtgAdCriN0j7vA6TqYO/e1hhuxmLNBcLSk+T7XzvcfEpfVL7yJ4QqlO
         hiJttDEl7IhWZ4JKKRnbJ3eIvwguRv8IQJYLY4Kij0aXIIoJn03PWDn20tk5rA8DcpXz
         8xDbcvlwup9y1JcVnw9R4pdTKz1T4gtyrrOvfEfqK/LbiFgzUtE5tdD/Gmsan6vmUThJ
         rGBw==
X-Forwarded-Encrypted: i=1; AL+hErFpcV8AL+ArLq8oGbBS7l0MQ9+JaCQwayUvOwSdY5ylBZ4/uteHjE5n7SfGeU4bsJP21htAu6Ul8Q==@kvack.org
X-Gm-Message-State: APuU4Z+4ShsAsHfJ6KxsfFVvaPOcj4/eaIh7iaO0W7pIIXiu4xHR6vHx
	ycpH/2O3J68pxkzbk08DWVI1/lLcoNzCzIkVUkvd36ta6yuaXdScbf+Acr3ZhCYe5c/LjgDXKc/
	TUA==
X-Received: from ejzg6.prod.google.com ([2002:a17:906:c186:b0:c46:d0cd:9aae])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9555:b0:c50:52b5:e17
 with SMTP id a640c23a62f3a-c513a5e1d53mr2586099466b.13.1796140813006; Tue, 01
 Dec 2026 08:00:13 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:37 +0100
In-Reply-To: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-kasan-poison-pages-v1-3-6b262a1e4c2f@google.com>
Subject: [PATCH 3/4] kasan: factor out __kasan_unpoison_vmalloc redzone
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 8F4661C0029
X-Stat-Signature: ryzpu7667emp81nuqwkcqc98ciuo8frd
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796140814-139317
X-HE-Meta: U2FsdGVkX1/MpbfG1hdr7Zos+RmDcnWM3nntDp9tcmpIZJ2XuR4rV2aWCT70wg6lVmHGzNtKh5KDcAafq8g/Rw3726VEzjon6RxYaDrBaeecLZY109+f8hhnya0lS2pXEipKm/1Ies0BR0WNs2hOx0GVGEzNRTfZHaREhiUu6KzghBq22IeIIo5RHhI45mlogSZF6KIxnCRCiB3y8KzgZosNkWrR4uKy8xKF6y1MoSoCxR7PKXUY6dAyimN2lg80jutUJVow2oziWQGp2vLYVETNWzMNR6clrCShd81MgMhMLoXIrMogAWoiNdTSdEV+60zWt8Udc3UW5YCa7DyQhrmJPXTkOF//VCiggm4zO2ZYIrfcZUKP0M5QvaIpKUzuZrBO6VJBfJJmXucn3C07mMuY+zHD+g4Tu7tLAbxMAJ3dEmmI+p2WUQh7SdQOB+7OgpW5SSfho8DN01o4J7f/kXpRwa6WxxDQ6w2eATQQ1G3pDmjqjBsMGQpYvj1i1vSQzRKEEdM/wTa9rf+hlGyntBvrT/LrJGlDkSIXCt6tr4EJIGGK0jMjdKpKfSUdhN6ooh3FQD2A9+sR8scd0p9GSgSacRi5vMKO3Wyfxj8NWweMlpdroDWc+4iQVxUlqRaMgYujzDCeicQRf1b0Sxa8J7c8egxSs7bAwTRV+KOGpUB6daw9DnzGmrTlRWNgqlThLjO4BHBLsM5Mn84TAe+uFwBiTI2So/RT+rWndbsMOC+6ARxZTv4uX+Zhe/NWvbMfmkeuV+OIdCpt+8MXkejNr/0TK4/nFBhicGrj3NHY91YIAmEWr5kozj39QeLujpalA2osglYYoazfmhRgWAMUuSPPvXjJlFq0vgSzZjRMFb0GYJtsV4VNNR+1ZqH445ENLFJ8N+yPPLj7o2V6geqlkpI1KtdGeBYpl1ykX+jjnpZ0waWCVM+qzbBqRYBBg/NVtsyiOQlVXApFYipiGvl
 d3eliZNm
 9mF32WrrmIa+K9wHEJvVttVeCOZGF7FL04wlZ9w4uKVWYq8R5N+95qkxxQctQ7Ww+js4a6DsM3hVvgP9ibwiQlInwGTxkwS0OGDEML/JKI67m6cad13rkCzsU8l4LL58bZR8DKXQOlww4KKE7g/T4HTp6siZScYv3quowusD1YVt16D/BksxRKUMGpL+CUZebEZAGRWKPkWT250fsYBbu0VDFFtwHqfrjnYHfGagYh1R9U7BiZ7FFW0QY65K9eRswvAJi5e/7tr+gjZnfufYEGcgSpiiRs9s3f1dybWGGAfbMSuIiBPLkLg0JK9AS83kM3oNNEUN8WAtGKCch8ucHkEZMYlSoL3mYBYIjr3uZtWBoY6cNhsU1MWpMpGsAi8AR9wWJoCGDm+k8YK+E+L2dbSHjJhkpda8H7BGgP/+kat16Zd5WJW2tNKpnHVEVbyTmAlxoRrPSxPVToZLeteNxWg+Nfk1BF6L8nwqBB/ix9BIzO3e+zAwOARBkdTZ6NRCPDxzAHmk0eAdqXbH1XScr3tWIZo6teR5VeOngjliHHf+LxM0po6514TrZDB5jj1In4UQCN0eC/sDb9FNAmnyXO+rhA/pBchAYZEoS1PNAw4+8wyYyBuHBoU3kEkjqhf+GP87Xf6fuPADSqyrJ0nitWLqw4RgW8rn6JwyMa2sAOG8GRW7/qIRP4seA5jOir093xGVmkU0qiOpcr1jjsZbxqwxm/+DRnboejsxHTbtg6ypKUJz388m1/hsXofHwY4kCcXeubOQG671Rv6NGlTtQaKviuknHFBiq0jEeEzveOBkuMyIyTL/REgYs8IYR59/1yWWGY2lKOv0xYzV9KbcXak9i+/hufSdRNGu8BZMbDhreUtE/uRAsP01AwZ9S3wzjdrJU9qxeUquHWyH4XnJT/tEIdrokb20+uXq4Zxe9/QLmLMyxE5yC+itFyQ3/jHEa1yyg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a dedicated function for tagging up to the next page boundary.

Dedupe flag accesses with a more concise local 'init' variable.

This prepares for a change to __kasan_unpoison_vmalloc, to improve
both reviewability of that patch and readability of the final code.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index a848eb2f9910..8efe6b1f88a7 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -9,6 +9,7 @@
 #define pr_fmt(fmt) "kasan: " fmt
=20
 #include <kunit/visibility.h>
+#include <linux/align.h>
 #include <linux/init.h>
 #include <linux/kasan.h>
 #include <linux/kernel.h>
@@ -316,14 +317,24 @@ static void init_vmalloc_pages(const void *start, uns=
igned long size)
 	}
 }
=20
+static void poison_redzone(const void *start, bool init)
+{
+	size_t size;
+
+	start =3D PTR_ALIGN(start, KASAN_GRANULE_SIZE);
+	size =3D (size_t)(PTR_ALIGN(start, PAGE_SIZE) - start);
+
+	kasan_poison(start, size, KASAN_TAG_INVALID, init);
+}
+
 void *__kasan_unpoison_vmalloc(const void *start, unsigned long size,
 				kasan_vmalloc_flags_t flags)
 {
+	bool init =3D flags & KASAN_VMALLOC_INIT;
 	u8 tag;
-	unsigned long redzone_start, redzone_size;
=20
 	if (!kasan_vmalloc_enabled()) {
-		if (flags & KASAN_VMALLOC_INIT)
+		if (init)
 			init_vmalloc_pages(start, size);
 		return (void *)start;
 	}
@@ -348,7 +359,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	 * For non-VM_ALLOC allocations, page_alloc memory is tagged as usual.
 	 */
 	if (!(flags & KASAN_VMALLOC_VM_ALLOC)) {
-		WARN_ON(flags & KASAN_VMALLOC_INIT);
+		WARN_ON(init);
 		return (void *)start;
 	}
=20
@@ -357,7 +368,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	 * The kernel doesn't tolerate having the PC register tagged.
 	 */
 	if (!(flags & KASAN_VMALLOC_PROT_NORMAL)) {
-		WARN_ON(flags & KASAN_VMALLOC_INIT);
+		WARN_ON(init);
 		return (void *)start;
 	}
=20
@@ -365,18 +376,14 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
 	start =3D set_tag(start, tag);
=20
 	/* Unpoison and initialize memory up to size. */
-	kasan_unpoison(start, size, flags & KASAN_VMALLOC_INIT);
+	kasan_unpoison(start, size, init);
=20
 	/*
 	 * Explicitly poison and initialize the in-page vmalloc() redzone.
 	 * Unlike software KASAN modes, hardware tag-based KASAN doesn't
 	 * unpoison memory when populating shadow for vmalloc() space.
 	 */
-	redzone_start =3D round_up((unsigned long)start + size,
-				 KASAN_GRANULE_SIZE);
-	redzone_size =3D round_up(redzone_start, PAGE_SIZE) - redzone_start;
-	kasan_poison((void *)redzone_start, redzone_size, KASAN_TAG_INVALID,
-		     flags & KASAN_VMALLOC_INIT);
+	poison_redzone(start + size, init);
=20
 	/*
 	 * Set per-page tag flags to allow accessing physical memory for the

--=20
2.56.1.839.g22a8290db9-goog



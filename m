Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FBE1606A331
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j/pxQJBQ
Received: by kanga.kvack.org (Postfix)
	id 486F26B05CF; Fri, 11 Dec 2026 14:14:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4375E6B05D1; Fri, 11 Dec 2026 14:14:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34CDA6B05D8; Fri, 11 Dec 2026 14:14:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 143696B05CF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:14:50 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 787B7A8937
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:49 +0000 (UTC)
X-FDA: 85532654298.28.3DA3F91
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	by imf22.hostedemail.com (Postfix) with ESMTP id AA748C0008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:47 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="j/pxQJBQ";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3pkscawUKCA84837xv33v0t.r310x29C-11zAprz.36v@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3pkscawUKCA84837xv33v0t.r310x29C-11zAprz.36v@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016487;
	b=7NYpNKO4SbpNCD3FR7hv9ycqNpyeJlbXmgGOCfoH6g1EeruJPHd5navR7v4nmIs/81S75t
	9vgX+FcFJ4qkYMCzI4krWDv+TL866Ee1GOFPgo8xLcjIzxBsrKQ4XH31dPFO/YZBgzI3zK
	e+O1RgCU70X2b2yGS3f6CZKEwHYCdDc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016487;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yksFDUe8j3LV8GIA8gQNFnIivb6odHOdOX+Jtu87ncQ=;
	b=UA2+FTVeC1oRD5qGKMkLuSc6JpfrvQiyffpWLEhJdC4EmNtGkvsfceJnER/zXzjeMI0JDE
	OVRgc+1F75oDPW34iye51RNwzdGTMVtgewoaHo1yUxTZEExfLLK46cG52sewDpJ9PP9MPZ
	X2dPMiqCIghSJoE7Ki4I9Xst3sIWRvs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="j/pxQJBQ";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3pkscawUKCA84837xv33v0t.r310x29C-11zAprz.36v@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3pkscawUKCA84837xv33v0t.r310x29C-11zAprz.36v@flex--ptosi.bounces.google.com
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c558d0d3417so110196366b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016486; x=1797621286; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yksFDUe8j3LV8GIA8gQNFnIivb6odHOdOX+Jtu87ncQ=;
        b=j/pxQJBQgo9PLwRyBpKRXkpi+5mVgTsgVn3FcPSxCJprpS1GYvcq+yBzfuHxRSGgi1
         jEcwdI4kYClEVBPtgbtLvi82h7SCKJr+UBJueBDaRRfNUNcAN20Uiv5Ooy3wzTp6TkgI
         iS/s0pS8XS+Qhjo3omujE3chvaIOZtCOBW6XUL2uJfhsLYO/gN8RwbliBbTYIJjuOZHM
         JSJQbdGGhevh/w7XYW6dltfhOH25Z/bvG07dy2xXTZFTPa6Af98jnewrvLxS2c6ZQDeg
         dVq1+Nk9hB8YAnPkJ9NqCNpBSvBseEsm1Mb5HWePqYdMs88kwpmGPSlsOmaec88v2F1P
         2yBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016486; x=1797621286;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yksFDUe8j3LV8GIA8gQNFnIivb6odHOdOX+Jtu87ncQ=;
        b=bB24KPkzYX04F416qKFcSE+llzBykLbF7WwxHaSCqf7G0GGz41DC2XtkeXiElIdI4g
         EmzxCPxzMuwVglj5YgzLC5kQAtA/qAm8+kVLsWcOFKuAJFPv7ymTSoxz8AEfypowM8+a
         gfUXcvRYT8EqK6HY+NvuuFGoZ+a4qa+fYx052dx2losPUNfpeEAuMTJpaYKbHwsGjjqU
         m24Q6RX/Bs2I5ZS11lBLYmUcfJKPLRueaL2kHvOE9WeUaSTtYbYiFH3C13cz8POfJalw
         ZtEKXMmhYwfXpB7OImVA+s+mX9jTmsNEeiHdcfnDPmv/JluIoKBxv/LhG+gJRFlxuRTS
         Ekhw==
X-Forwarded-Encrypted: i=1; AL+hErHSoYM9rKemopFcgDyul+gnKZ22dWIw/j0FhaLWkiXxxdQk7y7rLN/+5R0WaXeJZoQdXxGuo1Bh3Q==@kvack.org
X-Gm-Message-State: AB4q+uGhMMuQleXegMzneFFcD2z5MoXDPWZ0Jv6P/addWpUXGVhAvzG+
	8sndZ8M3Q6lLU5vej1YkGDqvUyRWw+tza/lkf9HCUsNwOSLMPM9plfZ50lA5DWeuL8mEwP8VgME
	Mhg==
X-Received: from ejbfj3.prod.google.com ([2002:a17:906:c3c3:b0:c4d:4ec5:9015])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:794a:b0:c52:6fa0:5f1d
 with SMTP id a640c23a62f3a-c55d119889fmr255094566b.35.1797016486147; Fri, 11
 Dec 2026 11:14:46 -0800 (PST)
Date: Fri, 11 Dec 2026 20:14:22 +0100
In-Reply-To: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-poison-pages-v2-4-8f41913b6705@google.com>
Subject: [PATCH v2 4/4] kasan: unpoison vmalloc with page-granularity
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: AA748C0008
X-Stat-Signature: ajyd1deom81s6ca5sbczazdwx1i4wg4x
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797016487-414530
X-HE-Meta: U2FsdGVkX19skGwJqT2t/XC0grNkyJ0lkWy+5UBhLpNPHpIa3DWp+RkIryYkzdRzIUpGhUhmhHEs55GGxpPmqI/8EJ/A0oGJI5Zjnoitkyn4TzUXkAWMZMOMez10gL8JPtQ11Jtq3AxMiL9pJh0wB1Bo+9e2c8ZpRt7a42kKBEQv2vWrnE+MnEuzzUt45Pq6TbSTMG2skpP7nqu4vALa12262HceN1IYTuNUDR7u8HyOfLqBT8SkKnOIWbpObssmWLqli53rVkxNmHcvXJvKjhVkMU+2XQKfN3BIwzgy5kkOs/cFrNoiaKVqJxZ2uNtKTGyHt5z+qm0SX2YuhqfxkBc1Ws7jI/baLcuOsnfxrCMOpjla8ubSWvSum94ZiU6qe/CeSW01G3R4VLnBo2FTpDn0pY7MDmOZHFgy71eyOuzLvk6mQLGxQv2v/qYV/2ynBZ1K+OiT2pZMlnHS2KwtSZ2jUCwl3Lnropd8eNDJsECw6MSZ15oaX8+ywaxXgAUaQl5RpJymGtFUiL755qe69IafzBt+wJCK3EfzJI2l6MQOriKhvTNyaHgI1xDftTAzijGKbFENqjEjsNsX86aVim6xZ3Jbz1S+9AvW73aJ7RWZOfqNnhiIs7a9WucnSMmWITrQAurgrMbaFEsX0p0x6MFWuzl84oIsqKGw9AaL4+fCl6Ir+SWkgFdJRXCz/Zie0xyEN8n+UKEVIBuCcIoLuPMsKV4FXksBzLc7Q0ARiLCQfvOJS/oP4FaO493XFJm5DRezELapnw7GKXwNb0CUBtkgso9oPanmvaZ6Qo4A9FSslDTUzZnUbwjnIrDu8aF+NJ6LLv3chTEZ0ll6RpRzXSikD47tZ4g6DYy0q233+D+9eAqk9CqNwNWN2nTvq/kRjSqtEUQdSe+ymP1uPfzGd2QvhfW+EYvs+X/oYaj48MpPk/ZvApqTvt4cFvX0OMfdpELdi/XI1iMaK+X6tfL
 Wsa4bpVr
 n58iKU4V9iJE9clcCI3p7QQ4AryPQORi6pzIdVsMH/wuIRXHnJ2jQFRWbWod2dDyvUPd0toS8z1V7PILYCb9CQ0cQuEFFPTdK0TBUlcuWLHTs66KnF0D9dvuxmf4cBa8EZTZweU6aemrpVBQ4eMSMRnEnltT3vIEaxGQGP84e9Y+eOuV4An4RbsEFu6KyFpT/HICG7Szqn7jcg3T8ncKnjfiBPZ7Hpr+p5lXJ9vLaQFN51rmtZAO4Ot+VSQeKxWEXlt2DWHDnfvqZwwgdH8lQI2/BvbGIiOwfduJQve88QjDmFlkfBrxZplbwkn+0D/CmTe/H4o4cSCXvBQ/2ODLREH2Sa0tKic0GIZ3+Z4hf0g8NCFqgxqdSumOY2YIYuI//aW6i3//+/GoLW7V3OKEsKMIMlt7LUpIV2CDg33ku2EQ2SgVL/iV5ot+Xtw1pA5JHUy47R9M7EfUVZCcMCotx1w5jP0kpBj09joxYqwpyl5OprpDkwe3O3LKyiBTJzx0aH9cTDmhY8wciXh3DzfwQYNdqr1MA4yHj26GPEjQRH4DOzGkvUz4tQXUtdkAoJEcBSW6uGEim64JsObe6HwW3PWHwlw8ZmGHp5DJJhcQzE6IzOKI9/rU3xaXI8yb9uEg85GdTd4ibkEhCAux3Ehsg+XABigVpTHX0/JSDaEwNrGDXMizd3CnEDgw+3hbty72QiHpGlP5DvxUUdKdnKS2nT68Ah7erqunvpco+JX5tofAsvYwPKhMQvUyophAcW65H+ZU9tnGZClMXDyrdBolxnhU2vDo9NwO6qf/G5QOCfwr8k2NOL5qzd1GnNMjT1yyqKOhUYKY1/8xNkZUveHp/KzazckQg1OmND2piGldH1i0ZRlQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use kasan_unpoison_pages() on the leading whole page(s) of vmalloc()
allocations, leaving only the trailing sub-page remainder (if any) to
kasan_unpoison().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 4dfbcf7c6937..6d1ed2e98c5e 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -314,6 +314,8 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 				kasan_vmalloc_flags_t flags)
 {
 	bool init =3D flags & KASAN_VMALLOC_INIT;
+	unsigned long nr_pages;
+	const void *pos;
 	u8 tag;
=20
 	/*
@@ -353,14 +355,19 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
 	start =3D set_tag(start, tag);
=20
 	/* Unpoison and initialize memory up to size. */
-	kasan_unpoison(start, size, init);
+	size =3D round_up(size, KASAN_GRANULE_SIZE);
+	nr_pages =3D size >> PAGE_SHIFT;
+	kasan_unpoison_pages(start, nr_pages, init);
+	pos =3D start + (nr_pages << PAGE_SHIFT);
+	size &=3D ~PAGE_MASK;
+	kasan_unpoison(pos, size, init);
=20
 	/*
 	 * Explicitly poison and initialize the in-page vmalloc() redzone.
 	 * Unlike software KASAN modes, hardware tag-based KASAN doesn't
 	 * unpoison memory when populating shadow for vmalloc() space.
 	 */
-	poison_page_redzone(start + size, init);
+	poison_page_redzone(pos + size, init);
=20
 	/*
 	 * Set per-page tag flags to allow accessing physical memory for the

--=20
2.56.1.987.g2ec0ab4260-goog



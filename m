Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E56A0606A685
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jrxrkHWw
Received: by kanga.kvack.org (Postfix)
	id 124506B05E2; Fri, 11 Dec 2026 14:28:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FC3D6B05E3; Fri, 11 Dec 2026 14:28:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2C9B6B05E4; Fri, 11 Dec 2026 14:28:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8E1A66B05E2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:28:46 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2DA75A0BBE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:28:46 +0000 (UTC)
X-FDA: 85532689452.19.E323C9B
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	by imf30.hostedemail.com (Postfix) with ESMTP id 61CB180005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:28:44 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jrxrkHWw;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 36k4cawUKCFkGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=36k4cawUKCFkGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797017324;
	b=NwGBsBO0arFBeEej0mmO1XTSHwPAgWXlGp8BHZHlB4STVWTZ6K7M5DzjfvxnBTlgZ+BeR4
	vFWWaYqSIxM+RNihFVPUEcC+ZEYk1cHE5tcBHZwonnCmwgS0xFbRezxE3wlo01LbhdJbDm
	blfLSxoYpclgH3XHBWY4Yd1JvCe9atU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797017324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=vwF8OSLdm1f4Z818VxhwRjfZReVhvdw0KZc4SA3PC9g=;
	b=aLwUQRsIIh4z5BVbnne79ZGfwLKXjFRR3MZHtahKsdKdaMBLKwiGg6oqd6RbppZhHW5lEN
	j1xi6pmYt1+MXqhPr37fASaAQRyrV9spMk66LE7D9jUyB6eJ33Y74/VEFxMngul7lRjCNE
	4AkKb11tcpDjzGtmtu4phBxStvn/ows=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jrxrkHWw;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 36k4cawUKCFkGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=36k4cawUKCFkGKFJ97FF7C5.3FDC9ELO-DDBM13B.FI7@flex--ptosi.bounces.google.com
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c540ed8974cso55539166b.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017323; x=1797622123; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vwF8OSLdm1f4Z818VxhwRjfZReVhvdw0KZc4SA3PC9g=;
        b=jrxrkHWwHqQPVxbTaP7YZ2bXSP2EYfXspTJt6IK0GH6v4XCoeJ0otwKVb+VXQz4RQM
         n+g4Qu8wMSRZLUcDyCtKjayji16o2gy1QznAe2R0JoiDKiXv38Apm9YX/LcxO6taPYjr
         TJBy1xbkZkeyABD1mR7hBtkIweYWSXh57WFjpOQNynMGgFif7b+dXLTJwV9eVumpNcvV
         V9zrOHMgi0T4p3XZ7xN34k9bj6/PJvUPGGOt0T+liIZFoW2o8xZntR4oIaZrNLctx7Rd
         AcV53wI4ldpI66b1Qo9J4d57d4H8omo0YcDze3S9j8cZNOoBi8kzVlXYP4hOx4TexzpP
         eD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017323; x=1797622123;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vwF8OSLdm1f4Z818VxhwRjfZReVhvdw0KZc4SA3PC9g=;
        b=v9HbThyIwSRcrwPV6prKxWhTiPsUJEMMzSwmpXBr1clo/CDUltuGS2HHZ3uWZ4eLZX
         RYi28mmxwUHlsWcYdGGD/6KPDutUCXOVd0MuGjuwfyiNE80e9z7vjXT5t+8CCvbED3Mk
         sgCK61jGBG1TwhbmD2PUT3f6hHgfube7s/am2DQF/Ya947tBuz8WGAIaMwCTnuDm2C/8
         wFplotLwQCSG+ycg+RbBMjq5AuwirQrckWlzYziQ0ElALtMXLdvEMUMTKVkzKK3TpbV/
         ahxXa4htBRW8OeiDKPrejKOOcDO4MGIfFwsgBR/Y4mN23fG5W2NSSAvy/bvysTDMQiHR
         ZWFg==
X-Forwarded-Encrypted: i=1; AL+hErHNUssMQvtcg2kNm2FpBi9MN9f1dSFtDgHYyNZE4RGxnBM/fOrNCkaTAwGsmoHrkFdjaFLHGN9n5w==@kvack.org
X-Gm-Message-State: AB4q+uHeRvJmsW1xjE5d1z2p5GVA/1BR56nYkedOwWH9nsyjlYF16Blc
	iBzptaBkbwocRSv+5yclu8wpalFjGsP+9bBf65b7pKMyA9eZo4ozXlBNPy9QTbUAemJN6Pb2Nni
	SNw==
X-Received: from ejcwz10-n2.prod.google.com ([2002:a17:907:b04a:20b0:c44:174c:fa01])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:ea90:b0:c52:4f3a:bb15
 with SMTP id a640c23a62f3a-c55d112c252mr280074366b.19.1797017322671; Fri, 11
 Dec 2026 11:28:42 -0800 (PST)
Date: Fri, 11 Dec 2026 20:28:31 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAN5OHGsC/x3MSwqAMAwA0atI1gbaCP6uIi6KRg1qLQ2IULy7x
 eVbzCRQjsIKfZEg8i0ql8+wZQHT5vzKKHM2kKHakjW4O3UeVc5wMOouAZuGqGVHUzdXkLsQeZH nfw7j+34asG0qYwAAAA==
X-Change-Id: 20261210-kasan-simple-skip-77228ea2c9d3
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-simple-skip-v1-1-975feb4d0c44@google.com>
Subject: [PATCH] mm/page_alloc: simplify should_skip_kasan_unpoison()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, David Hildenbrand <david@kernel.org>, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: sfickcyz7rchww8zzzcko1briaaupwau
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 61CB180005
X-HE-Tag: 1797017324-210453
X-HE-Meta: U2FsdGVkX19vmvXzuViOcFMQKRS8UTnu/ea/Se7Dmz8+TyPC1fYdk2TK9DvkAabgVkxCW5RdsMTg6GT39JjAbDapyVaT0bp7xkjC4azub5ek3NBqT08DJX3FM1cLenQ92+CVgt3b/Jqjv0SaRoZKvEXSLXVGMnagMFP4x4muUIJrOudXgptpXZohBq8jP3VAa3pKWMLS3MRTbQvqBIgC/Sk/20XoIm0CqH3vN0+6zHvHvnUAoZH3ITbXe3n95fwPJc+AySEkmlMM53t0rBN8KQwRRdMxrpvEiWX7+WGxbBoSdwUPFvmUhyU7EjWXrRThVh0xEmzercM+cNfT2GV5HgO/2qs1UW/kfGjFjquYdd7IYa+trFXkkR502uac4KEFvxJpQ1e7xOj93os+DUc8XgfVB6FlxUK6NDY4e32l/UJ+ABncFjnmc9w/cPaoeiBY/1fEqcQ+rUgEYwp67fWWaHdnBj4VSAj3CZS3czPpoqq6wc0LI4JQ4gxlXHTNqVW3u/CNi3PWwGr1RVRwEgkg+den/GP3kB44c6lAda8AzGKNOPq9lSBKRbDNlBbXxwrUTaSXdhL5KkGH82lLByEFNbPx3czZYYaGSjdCXdFUXgCzoXlNJuRSk3RwWMGt6xhpAmfhdCj/x6CVNxlaLQcdpvfyPcdBG6m2y+6WBuaF2udITC0q0ZNHKb+MH1ijBA6uljZ/1NE+3XKGBxIou6eWTe1C/ocX8jItEomAOvZeqopYQn9xR7W6ugAeUlxZ29x+TxdWMP3ZqIxEPOlAHI//F3eTSdmIVuPpu0l/CZLvreyWo0CaOWbs8L879zELFuno4Fs0IjangnvDvaRDXZ70DKwO5J6vbZbpxd+9TyFigcKyE9dLfRihuOFhHd1m2nEpxdulqjEm2ht8UGvHoNdjHVSbPqtUkr11OdzZ6biHxNcTQDHosie8Chl3wJg9mwR3v6eZm91wDJyreLKG2rZ
 MFuWAW26
 JILIU5XySy9pGNOgfB/dqJkHJroiCptw7s4kS1zmTU0PLGaw5e0vcxIFlYwWvFLvMrZQJ1X6e/dxABHBq7tscTI4ZrPS8161BZtvEHriDocPalOTsLztiVCft8d9AWqC20bnt5Px3QKytuO/EuwFCzPcE1JgdgCV5cE5wTQMzGabmMuUB23nm2EQY+Dc0M6swDP/vagRK+z4YPkAjdi7vMpHD/VE1P0Geb5FJuoXmjWobTewM+yEb5Vx/J4j5OdfO3HlFe9tPMdKzEXSZnMq3dICLoeiI2ssw42bXdXE2ljjNoVVJQrXXHiWK2aG9C0quIik3KHM78zJ5fn7je2098bXQzCPtXpWICaHbPoMiMeRb5N1ogfuE52n+DmSt9gdKF9wuBksEF7pmUnD7a4rXJdzJpyebryMpOg+uWtVvR3i+jTjT7OG1g6S5HrctNYuo4RaeCs7Me7MkRUf0ClnxjV55/S65ku5aX598pch2DyTqIOBMyp4tgNRraN0MtBl0y0Azsa85GM56/lbjyIRLwMP4QmIzNDFB67N+gUr/HoFRDDwVD2XkQ3bJc7GfxEsmUizES7Gyxmf3/eNhlrKwkDGsib27a2em/UMlA5DQdMkuvOCcC9mx3BOcuh7YY8A+m1J4U4P94uh5Hqb1VU0g2GLx6GxBfEfdCTWeA04pHDKdVCW2be3qNNpSc7DRiMMWqsBKmIzAx/rP7tMygDqdmQ02hnQl5r5Gh5ZzCPtKHGVJUQ+iZPe+firSbNp4yzN4PXpJtK0i+coPQBAOxsb8XTUHqe467zZDljvXPIicKQ8veDFnz0Ncdjj0luunMOJoRka00gFqko+LxHGCJmxo7w6qAboqLEfxcsxK/zinsRsEXK7rx63FL4QHoIMu45rZQmKGE3hPtR3djah4eYPuJaa9JQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 53ae233c30a6 ("kasan, page_alloc: allow skipping unpoisoning for
HW_TAGS") introduced should_skip_kasan_unpoison() to guard a
void-returning kasan_unpoison_pages() using !kasan_hw_tags_enabled() and
init_tags (__GFP_ZEROTAGS), so it had to explicitly return false for
CONFIG_KASAN_GENERIC and CONFIG_KASAN_SW_TAGS first.

Since then:

- commit 6d05141a3930 ("mm: kasan: Skip page unpoisoning only if
  __GFP_SKIP_KASAN_UNPOISON") removed the init_tags check,
- commit 44383cef54c0 ("kasan: allow sampling page_alloc allocations for
  HW_TAGS") made kasan_unpoison_pages() return false when KASAN is off,
- commit 0a54864f8dfb ("kasan: remove PG_skip_kasan_poison flag") folded
  the sole call site in post_alloc_hook() into:

      if (!should_skip_kasan_unpoison(gfp_flags) &&
          kasan_unpoison_pages(page, order, init))

Furthermore, __GFP_SKIP_KASAN is already 0 when !IS_ENABLED(HW_TAGS).

Therefore, remove redundant guards from should_skip_kasan_unpoison():

- IS_ENABLED(CONFIG_KASAN_GENERIC) || IS_ENABLED(CONFIG_KASAN_SW_TAGS)
  is covered by "flags & __GFP_SKIP_KASAN" folding to 0,
- !kasan_hw_tags_enabled() is covered by kasan_unpoison_pages()
  returning false when !CONFIG_KASAN or !kasan_enabled().

This removes one redundant static branch in post_alloc_hook() under
HW_TAGS and keeps the assumption that __GFP_SKIP_KASAN is HW_TAGS-only
centralized in its macro definition.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
(Based on mm-unstable @ commit 6e0881316159)
---
 mm/page_alloc.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..0bed264f4da4 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1793,19 +1793,6 @@ static inline bool check_new_pages(struct page *page=
, unsigned int order)
=20
 static inline bool should_skip_kasan_unpoison(gfp_t flags)
 {
-	/* Don't skip if a software KASAN mode is enabled. */
-	if (IS_ENABLED(CONFIG_KASAN_GENERIC) ||
-	    IS_ENABLED(CONFIG_KASAN_SW_TAGS))
-		return false;
-
-	/* Skip, if hardware tag-based KASAN is not enabled. */
-	if (!kasan_hw_tags_enabled())
-		return true;
-
-	/*
-	 * With hardware tag-based KASAN enabled, skip if this has been
-	 * requested via __GFP_SKIP_KASAN.
-	 */
 	return flags & __GFP_SKIP_KASAN;
 }
=20

---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261210-kasan-simple-skip-77228ea2c9d3

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>



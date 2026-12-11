Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2776A606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 00:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RAOzMxuC
Received: by kanga.kvack.org (Postfix)
	id 05B0B6B09C3; Thu, 10 Dec 2026 19:20:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 033FE6B09C5; Thu, 10 Dec 2026 19:20:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8A6C6B09C6; Thu, 10 Dec 2026 19:20:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BF0416B09C3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:20:41 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 41D63160887
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:20:41 +0000 (UTC)
X-FDA: 85529796282.04.148546A
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf30.hostedemail.com (Postfix) with ESMTP id 5AB5F8000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:20:39 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RAOzMxuC;
	spf=pass (imf30.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.214.178 as permitted sender) smtp.mailfrom=jeffxu@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796948439;
	b=TwDk9KDv+O3jFHX1/kFbkNooFJ9Yd7rXZe5sZ2JH/oNq7xQMG7b7I/Nevn9uhfNUshHjwO
	+rjoCygpDlc/mNIQihfXCltDM7XGNeg0dmU2J6iF4PevP3I5WRpWN/uCWKZt4RwaGxtQPz
	YVY2vPTDzvcaJUbcsP5WZja48l0jILk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796948439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
	b=frgfcO1ty1cvVDWj+w41LOAww4cq0ZqlLCo41v8aeMpVtTrApPVShLrZHiZSleR5v9iIlS
	V4vOqow/OiKRqDCssABO7CCukD0wayNx8OuYZzxq4tCo5wVt2mQuh6R6ycoeZAmsm7btZ+
	Mo10sHZmLg3iBL4hi9s+d9BFAPv43nQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RAOzMxuC;
	spf=pass (imf30.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.214.178 as permitted sender) smtp.mailfrom=jeffxu@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f07de402dfso550835ad.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948438; x=1797553238; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
        b=RAOzMxuCO3mDdfwQPZpcDwIJdowW8z8fNESsR027QWnJDNtKwnnGmve1R5Q6617eei
         6t3H4qyuYyz1KInmb73/pMcRHAyVAVrObO06Gj2d2Ax65Az/8YWLXVbZXrGYappyrpuQ
         ngyseG9x8AvVgIg1usOhR6vxxMPQzyZ43Yr0Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948438; x=1797553238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
        b=RWMGC7Pd9PZqEcyn2XuAebIvg0rmG/jSpJlTEo9jBEBrhyN8V54pFGX0mgffhHxaHi
         LdM+3zt63vNlxtmbVAjODemS7KQ9hjROOnUyGXOxx8xaHI1KQSu+I0N9AbMuSDO6h4Aq
         +qOntQInB3iao9L6EhlVnLlN4LsWKviY0TTfmlkXJJ0682n6JteKyLzlqFS8luvGsJn9
         yDYMLC6ouKMgFO4tAevPzrfHZIehww5XdYeh/jRJUgPEl6m+wnH+IUfWUKN7LFbPhd6m
         fVazKcWzRwAwzA4VtIfwBr914e9q0WeopUzBn4JWA3FboJfcuubK7SzNBrZWiniEm6lV
         Zyrw==
X-Forwarded-Encrypted: i=1; AL+hErGfW5b0h3FTdTpiFsZgrOaR8YwyRxC7DeiYLkPNTf85cBn/Lu5pfkfRCiuVsAqYyxwl8i7mLd0RYw==@kvack.org
X-Gm-Message-State: AB4q+uGDveSNeRtVANsOdOHHd4sYL37JnqB2QHezQ8xxQTWT5hAeyeJ1
	+1ctMynozwJXLoS5+eitKtTN3urQ+590M5fK5/R11nEGSGqe/eclFl3wjpbpyQxGVw==
X-Gm-Gg: AZFdTZfUUKfBUkLAb56m0rL+GujaYxPDXhoZdyP/XoeZi90g5xmOTGSoPjJowPvAd50
	Y8Zg6WHdwUWvyHbAkzKxWlrJZ3MkyXhBbdHTJzCPeLeZ5PzfEXWfaBhQZo9UbZsbOkppegX9572
	RWt+jP1trLyscLYZoG4Ivu4pAPpLeMxb71ZwncG9aD86L3wTwqSilrYh/qHH5dhVcVur9IGA73j
	fnn6VQBHYjXs/CkU/g4v1OrFci5JtFWtjskTue2gBheEowlhzpvANr715b1FWdL6ynWtYVuvtYZ
	B2UfDx+BDT1GiKX/KJk6bSzfUliAztJoB7iZkhBEgtYgB/cfMtCxBi2g8Vtvy4o/817SOEi/YSH
	cSUH6xEpmrjOv7WWmezdbtWD7maununznhiBPlo6sEUxdSDA4wLsHjFqZ78WRvtSDYrLf3h3tat
	KSseRUnkzpwa1IkO5N8hUD0OVmYEAj75n9gehxMcntvKl3xHLiM4v5Xc4Lx43I1Kz8zXA4zIUFR
	3DEYlBgDSxETCdrottt5fOnEnWvFIdbTWWkKbcTeNxzYqrJSbCduMAvB1dUC72PTEN/jncH776Z
	Bu6nuGnyV6X3bOqqYbs/i0L7qpmWvRZXD5qXuEIVg4F+ggOMJtkF6vyLYIm88FheKemsbQ==
X-Received: by 2002:a17:90b:5244:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b8ba9d72afmr1035928a91.6.1796948438163;
        Thu, 10 Dec 2026 16:20:38 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf05aa10sm345246a91.10.2026.12.10.16.20.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:37 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
Date: Thu, 10 Dec 2026 16:20:27 -0800
Message-ID: <20261211002027.1385448-3-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211002027.1385448-1-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 5AB5F8000D
X-Rspamd-Server: rspam03
X-Stat-Signature: nqxo5urwstgbqd78i8977zi4q7pj81bb
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796948439-502911
X-HE-Meta: U2FsdGVkX19Vjr+olGr/CJAqK2Eah/49dQFWjExlYOcDbPuID/P/l1WGmJ+EfoIniKPu8T/XHm4qxxzyzJiPFx6mFyPKjq4cQtQ7s5sDSZOwsrJvI4X5wRVErgcxu9e7C3scHaPEq3JTU7H8voI3RNMDehrEOhpw61JBv8HcWCw/ZemPTbHItKTa2cwMRLMVbhmkPpz7zC4/KMS6uPVAg4TdaEadLKicTT/c7t8tBRS85sCwp+dJJxYfKpm/kiWW/5L2v9WMBHEnDqevr6jDyzQXZk+pxL9w13+ga/4SGSfW5nH67YA1+uzXUmi0KsVjFo8CmfJ4Kay+k/EgkhvZ0ygKddbEAsIQ3Hq1JCdb+9MjOZdcK0dX5vaHils004IoaYMpwKfKP8dU8oyi9BOOiY8Okg7tXiHbfSKwAWm3P7Hha+Vlt94cxQesiViz5T26G5vW8yvM4Dbd/oNDohz7cxAh22IVSAAfNaGfxhl23IbvqFD5k6X8F3mRpYaNqd5ip1a+YbijXM8ftYTijw23cndbuT937kSg0/EJ/68hwBny4mIb0fKhpR3VIQbkmRN4RPcbdTp9uy+8k7dYrSgGLZpGp/CpJ8ynXvVRiBr0+GEuYzQzGrnphvLg/g1queimQudPtLzHxJmrrYzuCwjh7HNnfO2dkpQZyJ8nofvNQ9Rpe1MU9YIhWMCFGH66ULAroKHsRmbUGWTGceS5KnquOeS3ehMMruERcuA5vpxRgtJ5dL+hZAqWd6O78Bb1Z8VUQu1KQVQYYWf2F9YK6N9fr5MKI2kyHkrmC6BBvrlI+7upF3u5Whtazb2miYz2mUf1JBs/e3W6Ycyf85uSFBCR5zqehzRjF+dK9ebLdxw3XbeaJrxUDHFpzLaYIJ6rlhuFWmG2flX2q1rHtiXcmFMs1I/SbY+xyKgyD4a5IhfR44U6L174PztgKr5LZ2Z/5yF+OdrpsXH8ht5vDX3vZ/S
 3bXaFWVQ
 YSaoHyNRRVPhDXccM1VRXGDuEG9QeeEGQFhij9lJ3PvNl/lijCvaWxk0kqBldWAenPutT/RGR+XZ+YrXQH4GCjAPcIsuPClxnD0muihYTPeFQFs4QwkSj3Za7G5AR2wVxrKVx2j+FOJ32eQ3LSj+6E7Y3o5Onuz5RbL4yy6YRKoXjkg4eHNG/ls/iUr9c7dzmusZ2ILBE5nHeNcqBBmPg2uewizNmkx5BrjDmr+Q8+dfue5ap3eqiIHfCk/3TM6MAjer4zggcWUv/5KtJrf9Y1Mv7+MBtMnSw7lzbP8LIYL+yHRicrWghHFt3U6PrC5Y6llaA7rXZsDLOq2aUuUzrBco0Mh3uZvdVTUo1xMwRO5YUWzrK6bgSTKBPad5y2nW0bVH9xiGGbGKRmPBz7c2VCw7S5aeQgBUKUNTaZ+iKgHg1WwCtBUSJoiZKlE83tKlVszG9BBRp9w67NhJpzkTl4GVNTeIQomMmzXq/8yfJI8KOQzup07sZUxKZF7xpd6j8lUbQdGUKRDh4dzkYuKcsY+GBtcY4uiiqcxtQGDUUjm7mnxWahZ+FYvpee0Rs0Wapov7a+IQKvnw94V5Npm03N//RGHkf3y9dPHMNkBCge8ur8uzuoHkOsjmzYaEbJE6TycW8EyhbeAvPvzFUM/4u0yUK/Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:

1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
   and
2. Return a match-all (0xff) linear-map pointer from page_address().

Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
kasan.mode=sync, async and asymm.

Signed-off-by: Jeff Xu <jeffxu@chromium.org>
---
 mm/kasan/kasan_test_c.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/mm/kasan/kasan_test_c.c b/mm/kasan/kasan_test_c.c
index f34163e19bd6..7a19e8b82587 100644
--- a/mm/kasan/kasan_test_c.c
+++ b/mm/kasan/kasan_test_c.c
@@ -380,6 +380,44 @@ static void page_alloc_uaf(struct kunit *test)
 	KUNIT_EXPECT_KASAN_FAIL_READ(test, ((volatile char *)ptr)[0]);
 }
 
+static void page_alloc_skip_kasan_helper(struct kunit *test, gfp_t gfp)
+{
+	/*
+	 * Allocate multiple pages (order > 0) so we verify tag resets on
+	 * sub-pages as well as the head page.
+	 */
+	const unsigned int order = 2;
+	struct page *pages;
+	int i;
+
+	pages = alloc_pages(gfp, order);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pages);
+
+	for (i = 0; i < (1 << order); i++) {
+		/*
+		 * __GFP_SKIP_KASAN allocations must carry the match-all tag
+		 * in page->flags, and so in page_address(), not a random tag.
+		 */
+		KUNIT_EXPECT_EQ(test, page_kasan_tag(pages + i), (u8)KASAN_TAG_KERNEL);
+		KUNIT_EXPECT_EQ(test, (u8)get_tag(page_address(pages + i)), (u8)KASAN_TAG_KERNEL);
+	}
+
+	__free_pages(pages, order);
+}
+
+static void page_alloc_skip_kasan(struct kunit *test)
+{
+	/*
+	 * On non-MTE hardware or with kasan=off, kasan_suite_init() aborts
+	 * the suite before any test runs because kasan_enabled() is false.
+	 */
+	KASAN_TEST_NEEDS_CONFIG_ON(test, CONFIG_KASAN_HW_TAGS);
+
+	page_alloc_skip_kasan_helper(test, GFP_KERNEL | __GFP_SKIP_KASAN);
+	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER);
+	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER_MOVABLE);
+}
+
 static void krealloc_more_oob_helper(struct kunit *test,
 					size_t size1, size_t size2)
 {
@@ -2369,6 +2407,7 @@ static struct kunit_case kasan_kunit_test_cases[] = {
 	KUNIT_CASE(kmalloc_large_invalid_free),
 	KUNIT_CASE(page_alloc_oob_right),
 	KUNIT_CASE(page_alloc_uaf),
+	KUNIT_CASE(page_alloc_skip_kasan),
 	KUNIT_CASE(krealloc_more_oob),
 	KUNIT_CASE(krealloc_less_oob),
 	KUNIT_CASE(krealloc_large_more_oob),
-- 
2.56.1.987.g2ec0ab4260-goog



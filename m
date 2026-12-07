Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FD11606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rUE4Nv0h
Received: by kanga.kvack.org (Postfix)
	id 651BF6B05BE; Sun,  6 Dec 2026 22:09:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62EC46B05BF; Sun,  6 Dec 2026 22:09:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 517606B05C0; Sun,  6 Dec 2026 22:09:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 249666B05BE
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:09:33 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9D1DAA852A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:32 +0000 (UTC)
X-FDA: 85515706584.07.5792071
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	by imf19.hostedemail.com (Postfix) with ESMTP id C00811A0014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:30 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rUE4Nv0h;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612970;
	b=u5W6/7EZ6ZAhLMTOPC/nxuH+abGLAWpkbK5X5RF3i3eu3tqdiMll8F0zZCvir+w3l+iDz1
	MvNYAPdvwviwyKzSzCUh3GohkuLtBv9WNI0dHTG4ibt8UmPdyTJ/bBqrlHhEZjd9VevcEc
	dFIPTBti6CCVctRwLb8+JevUoDHLl/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612970;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
	b=3RqExaP59QZMfsSMOsA5SvKd2FC1P0E2ZaYub/DfKYNZHQI7jY3iNi8oxljM1tMgHK9mW8
	3p/e/reTRUU0uq+0JaDKbj7XR48ISBM0+QTbMgGVfK2GkFmWj78XsO9uBzvw1qIXtMOzY8
	rm9qVPneMRAZkbsBeUMei2vDRmLOwjU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rUE4Nv0h;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf19.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d86f5328so18635107b3.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 19:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612970; x=1797217770; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
        b=rUE4Nv0hk5kCm9sDnFm9QzdLn3AeeX6gyNHaLntSBnvEGm/Y8LsU8982pyfH4np4ge
         a9sapkPQgUlbuRpMqDADC4E7/u8T/B9svBbcUFVBNkg+KyPDKNMyq+MXCPajrVrB4mVc
         NSusSLjisCfo2cZqvEoLlJBiadTwZunB1oJCw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612970; x=1797217770;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
        b=C2ROcAdld2Os7EoOyofojOZst/lvXK04uGa1Qh1atA6kwGE8mhzMZXleeyDOiQd2aN
         E1qA3lYPRfMn5ndmsCztgs3Lmw4xg1FjYIyFlQlIagkmiQPuvs8h8eM3LufeAHONFRlM
         LCiiKXK2vBDfFwq9s/XZocRZnzr30KkRrO14ekwWq1MUWycoGyIy6ZhZOsQXe8QrCwgp
         NE7KsEowwHEcyt7G3QAc/SzRZK2STVPfw30FQ/xM/d1E608FrL5T5o0k1348yv9UTRUU
         jN9lFL491ZxwE37ii27Up6FOKZFax4ivWpkSdy5RKBIPR0hKNVVvLP59SOXJ9loGf1t9
         W3ow==
X-Forwarded-Encrypted: i=1; AL+hErGlfxnPE9s+wm/ySJ78jvgHsstSnyV3bijZ9nMXdAZPsQMjGTX2+PVblXpi5F3WBuHLYmGf60Kyqg==@kvack.org
X-Gm-Message-State: AB4q+uHlrPoaj9G+IRLkkZYTiH5pyPieyM1FLjg2Ztl0TnrB7dAu+vrX
	VBk6//4G947YkcUvfTRpWDUeZa6D5z2VGRuMedZazCRxwH73JyrN+iWthtqKaw50+F6ZWkaeHZH
	nmZv8qrNU828R21o=
X-Gm-Gg: AZFdTZdN4XhSYIqqfpcG1nkKpxhSZwRASy/vSGQb6/oZQ9b/egZrI/aYzxBJbMdOubg
	4/6EJPSEF60qXrbW5CEgr6iOO7X1lDldFSb7WgYKKiK1Kav2po+9CMt3d+bXH2YZnPvJusFHDrR
	4eLstUp96U20AX7oU3dSEKboGfW8w0H0PRH5zwMHWXRtIOkcaI041zA24FHz1eVtqxvrCM4sWbb
	+vSwjcFqnicTziX/fT3AI99CJyhp9GXFjqNVLylfctSZWehvJ8WVYVLNbcGP4Qd5y88VENduSqu
	n5dAI0SdzW3j/VFZWZ1NaYa9xRL4JfbrQecjYTm9CYiP7irqwqeIzrBBbGZ6A6utYsfuMfPF61M
	gbsz0P+0Jpyvd1LXou1RcliMY8WUjudzUZxC5gUyHdr+8Q9Y4tZaz9H9q34srA7RQ0v3gw0q3fi
	ARflLxFX9wZgnB0BVm2s8le6VHuetYyCYlAc7PUz0ZsBsTWO6bsWNWsxqr+GRoYoxPTAydj/Tnc
	L8WzVamol8BqqvBuEE2sfKzCDYn7WgkNSC6+Xp7sPCnAZzvTZZR9CU6ac3aEDQYZlmjJVBYeRXx
	gNiWFbf6E6F8QvNp6Ek5blwaU3GKw/p/cQA44h4rQAxGmpQuTbV/pw0ARBq6p01Et9/yAfiyZzm
	tXTbg1Ir0vDUQ3QuJQedhqq8R+XRPLMwadOFdDzKEhfOXArAQYquKewRGpPoAV6jilrbYb9KjKt
	Up8jtahfdjsNG3T67bCeeUMb2FihotwImjpS5KRQTk1f9rjVX7vIE5a1rM/Al6wzwEmMchuee8I
	FENEDeYNdHZ+zVtSuq8cFl1u/pkbV80eVX2vs29F9cf
X-Received: by 2002:a05:690c:6207:b0:8b3:5121:3d57 with SMTP id 00721157ae682-8b660e13573mr37497777b3.63.1796612969958;
        Sun, 06 Dec 2026 19:09:29 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d59e7esm40363837b3.19.2026.12.06.19.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:29 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:26 -0800
Message-ID: <fc642c2ac7003ef4da583c859f4f43d182a3877d.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 6/6] slub_kunit: Add a test for disabling
 KMALLOC_PARTITION_CACHES at boot
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 34ha5fpzqafsqhyrn8kmie5osbwtyews
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C00811A0014
X-HE-Tag: 1796612970-972550
X-HE-Meta: U2FsdGVkX181HxxoonY7vcDXgx0/xo0ARN0Il3Jcq4DckZ118Lyznlz48nJR6xojlF1LxXNkKbcqxSdwonA5abwRdoJmioRn7ltNQSzs2GBriUZ6KlH5zc9DGqnNYEtuF+d5phAB+2IsTXNSQ7VmdEMEkc3GktqfJe4vyOtuHAd0mC9/Hbv5+HQwD5hiRytC95CbHguYVYlD6elfLP3Uk7QTSP35APurMV1GlVQygZglYSlCyPK3g0gsL/bqcoh4W903JSlXa9fOPPwzlmbuUUf08y0SYWrK+6kMAwGVy6D0pzTa06U/XuF7DOOHOYYKxOI4+6HY2nqhhYJ6RtFMilsVgpHbePOI4dGJbx82wist50KReCOcURJwe6018+IMHYZE/rAr2kwyb7ZzFyuWR1dIx+92i44Co1+NBnnYrxTGlhJr0IGnezFMk8tYmWg5e0volguruMdCiUNM8An/I4bplky1n9btEafjnZvjDicPh/y9xUqwRzHQFYVLPoiMnXMLWK8aWZ6Eoll7BX8ezaVXvAIS0Je6zdnfeF+a6UgqyjfKlBgQGJgr35zrY3zN42KXJzUVSGit/RiAmcij8T1/kCPuOYECUtAOKZug9fuDcw9WS1Yw1qm7/hfL8BIn2cxjO42QxU/DsryyFJ3FeyRpmLDj7GHJSIaWVhilmbRubE3gwHn4wJ+M/N+OZfdKNMZ9IkfX2urCzVf6Xy01U6+xVaI4t3I1lgh5DjjIDWRIRrv32oSMTTSd1otPVlvnpi6VTaio+b1Ve+ksjTPhuZsr4w5qBTC6JMLsmsA+8XQZPToebOxHB9x1EHSvxr7Yq2z+5tODpGFiEN2It/DYMUFy0U/OBXfuESLVeoJT8Nt++QAShJMEpYZlJ7uyS+4y4kQlcloZV4mk1nZAYD1bJ6LFyOmIKTsSwFc9fLhkR8noNHFhBKvMLSuTiex2lxnh20oavEg51OfLL6vG7ve
 3quPeaT5
 2iTWqsqLyQm1alEb+mUs4n7IYgMNjQtJW5YfI/v9OM7ywZ2v+vWoWtF1ZWaMUmhaOVWSI+XijUYfoUt5LDFzYcF/5ibP20DsZ6PD9ZQVvNDVBsqDMRBxzn92F0xHBdBxzS9D7z48Fxa4yZzh1ti6jkAetZ7YzWKaE0k1nVzHTWfHYRgfLiXL89A157jObDVh9AxkbwLAfv6Nf1mFEk+ci33e5gw11U7H9m8eIG0/ZDcdcqf1eyjEnRqhxd2IFdYGyaNQvUYPPry0OAJSsGfeQadBpbuaAw+ucoAd7O7RNCtI3GfWHTWiemdNAUp3VUm639m0JL2cbPUx8tNL3cJjrK/uX2+pU4pytTm+4HvcWUu02RQmZvUnKs6Y8walI+TBjI8v4Liu6z4dKg0NsJ0oFqbcbKijHbDEWijsKFOskAs5+/KTumhryuCw/bZ240Gsn1rSlPg1sGR+KboYA5Z4/z7BdhYa9Rf8kgI6EtBsCyE3lsZSKs6K/8pYr8/su40kyP6QTZ0oq64FZlB0Y2VY07DZywEgoPG8yPlCIM7eqDOeSN8MFrImKWOg+1U2qsX14GpbxlY0r9kx+Inxk4etxG4iA5xl4dAzUNhzeNQJZkdOHwC4F2TcDgac96VcbYInhFbLGXZtPEYwV7XC2dYhQYBokvKJB615E6Pm54oU03g3OOeHZHAvSp2csJZOXzTEc5pLB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that the kmalloc partitions are separate caches by default, and
alias the normal kmalloc caches when they're turned off with
slab_hardening=nopartition. The test is skipped on kernels built without
CONFIG_KMALLOC_PARTITION_CACHES.

Make kmalloc_partition_enabled global and export it to KUnit so that
the test can see it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 lib/tests/slub_kunit.c | 45 ++++++++++++++++++++++++++++++++++++++++++
 mm/slab.h              |  1 +
 mm/slab_common.c       |  3 ++-
 3 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 30820e041d34..4409e727659a 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -359,6 +359,50 @@ static void test_slab_buckets(struct kunit *test)
 	kfree(p);
 }
 
+/*
+ * Each partition copy is a separate cache, unless the copies were disabled
+ * with slab_hardening=nopartition: then they alias the KMALLOC_NORMAL caches.
+ */
+static void test_kmalloc_partition(struct kunit *test)
+{
+	enum kmalloc_cache_type type;
+	struct kmem_cache *s;
+	unsigned int idx;
+	bool found;
+	void *p;
+
+	if (!IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES))
+		kunit_skip(test, "requires CONFIG_KMALLOC_PARTITION_CACHES");
+
+	for (type = KMALLOC_PARTITION_START + 1; type <= KMALLOC_PARTITION_END; type++) {
+		for (idx = 0; idx < ARRAY_SIZE(kmalloc_caches[type]); idx++) {
+			struct kmem_cache *normal = kmalloc_caches[KMALLOC_NORMAL][idx];
+			struct kmem_cache *part = kmalloc_caches[type][idx];
+
+			if (!kmalloc_partition_enabled) {
+				KUNIT_EXPECT_PTR_EQ(test, part, normal);
+			} else if (normal) {
+				KUNIT_EXPECT_NOT_NULL(test, part);
+				KUNIT_EXPECT_PTR_NE(test, part, normal);
+			}
+		}
+	}
+
+	p = kmalloc(64, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	s = virt_to_slab(p)->slab_cache;
+	idx = kmalloc_index(64);
+	if (!kmalloc_partition_enabled) {
+		KUNIT_EXPECT_PTR_EQ(test, s, kmalloc_caches[KMALLOC_NORMAL][idx]);
+	} else {
+		found = false;
+		for (type = KMALLOC_PARTITION_START; type <= KMALLOC_PARTITION_END; type++)
+			found |= s == kmalloc_caches[type][idx];
+		KUNIT_EXPECT_TRUE_MSG(test, found, "allocated from %s", s->name);
+	}
+	kfree(p);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -553,6 +597,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
 	KUNIT_CASE(test_slab_buckets),
+	KUNIT_CASE(test_kmalloc_partition),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
diff --git a/mm/slab.h b/mm/slab.h
index 9fbbd6ea5755..179a82d52f8c 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -401,6 +401,7 @@ extern struct list_head slab_caches;
 extern struct kmem_cache *kmem_cache;
 
 extern bool slab_buckets_enabled;
+extern bool kmalloc_partition_enabled;
 
 /* A table of kmalloc cache names and sizes */
 extern const struct kmalloc_info_struct {
diff --git a/mm/slab_common.c b/mm/slab_common.c
index ddae8721ba4c..bd966d8afcc6 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -422,8 +422,9 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
 EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
-static bool kmalloc_partition_enabled __ro_after_init =
+bool kmalloc_partition_enabled __ro_after_init =
 	IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+EXPORT_SYMBOL_IF_KUNIT(kmalloc_partition_enabled);
 
 static void __init slab_hardening_set_all(bool on)
 {
-- 
2.56.1



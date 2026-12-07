Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5654C606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IH5t5jps
Received: by kanga.kvack.org (Postfix)
	id 455376B05BC; Sun,  6 Dec 2026 22:09:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DE886B05BD; Sun,  6 Dec 2026 22:09:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F4FB6B05BE; Sun,  6 Dec 2026 22:09:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EE33D6B05BC
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:09:29 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6F83A1A07F6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:29 +0000 (UTC)
X-FDA: 85515706458.22.549E291
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8E2D4100004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:27 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=IH5t5jps;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.175 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612967;
	b=XrGwYhUN+75Ll+pHqgsYGE0H/nlM1/VnrLT85ZiYb+maYDMnbxGSuZte9t5FBdHADiyXyJ
	u05lYoXR+TtlLrOZSv4j3iW8yVIfP+/Fbi/vOoHEagGdJhs8fzJirp+uXxiuIS3eKajjEm
	Y7D6/qa+FOslAfSwJeA6LCoEMozV07s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612967;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
	b=WcBsulUOAbJF83VQSKYdoUqxLulcBjYkT6TkVtzSZceiSG16FjnvwE0zIJ7kCuWA7yU0/P
	uK5Vv9oXalDqqsOEZqU8VQhP8VYsowdxnV+LHYPxwyk9BMUMZo3Xrp9pzENAtSLzg/OyDS
	ky0TeMki337nQ6DZTLBLUFtqxx7hnjw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=IH5t5jps;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.175 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b0d126f631so22018577b3.2
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 19:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612967; x=1797217767; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
        b=IH5t5jpsCLwIzG7C5Kfl800j93r9RFK148ctea+ZeMYzpgivQNJoSB9yn8nMZOllaq
         b0Xd6YwgsZXqpNzKw9Ne/SNbiHwG2g0gkA/QAqlijPyLoz8Gy3muQ615hCSlDMTUdDed
         UXMxGu4CwIPl554FOcb3aJVQsYT848qcchz2g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612967; x=1797217767;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
        b=Lqmiz6ZPP9l+Gzu/HgfyYnWDgH2GB7wBOir1P1/Kv3vJCniWM8qnUtQMxOXVM9Ufk6
         i/3eRFs+cdbTieaKekzKSaKLbTJtIfXfbeSf08qiTXxxo/+xk+KAfdLV22rYYts6sAZP
         p+pzK3Fa8zZTXEiEuTltWTk8o4qzRsGVNtbyM6SHn6KVB/c5YV29Y7B4aIabY4KruHq2
         J2GOMbQIdot3IYYEJ3aGh3VUxhyadfr+nsfxLIbYnnOVc1invOkx41+i51Fq+kSf4aMP
         9PC46Ou27Islyk9T3EziA+78TDeLip1JpxC6qkXHRfzQwngBcobPkaBKzceBXPX7b74D
         SxLQ==
X-Forwarded-Encrypted: i=1; AL+hErHLAO9hfa8pv8bR3IxA2qUgV3LD3Z+e6HfGFa5B82HxNm5mxchV0yfZMuFKaCgGrEW8QApkF+Btrg==@kvack.org
X-Gm-Message-State: AB4q+uFojqI7LgkCJORTt1fdUGoIPm7CFt/VzEiohMGQPPG79Mp7KBUt
	KhzyhaIfuRYsswpmSjr1IgFAc8Qb8Lu3jR2sJ71RKThJfapI6r2AfwW1/tZCxQiEa1s=
X-Gm-Gg: AZFdTZeAjKjyGJJhbFnmls+wFpxJ8LWrA5DguUxsTfurcNrLXRBfMjbLlg6A0k04Ohr
	9rMfK4AkoHIEFXlAIZ3vrZZSVV99jvzu3MjjVMZtAJERdn5wVLkymUwUWkSAbn6BWftayuYyvMp
	/uYwN3uy+PTbfkEo3AyrZr06UvDKuOGcTZWUhM+B4/sASboQbqze842+jcA75IegNtXIM01LCeA
	L0YEsGVbzc/IPfQL6XCXROO1BQIFKInK499pnco9t4wR9ESVZOsS3o4xG0sIVKX/2mB6sZRyV02
	ec+R97XrYuFKaGAlZPQrvfKNFPQyCjVu6SE5xXjwF4tgoIoamPKt44i6c+ZdC28jP4cIZVTrmk/
	O55faCKWTlWnaVG3qjCg7Ev/M2xwVq5h4eBxHmp2wYUYxBOKr9VtQLvoXLF53WodUzwD0s22eGX
	GBwK1V8xtqzrhYlAzCKHEwOYxtwJQ7hTS3iaun2EgLMiGoc16Zb8bHZLLHYvT6uLv4gnorVk7iO
	DOzlP2ga8Jem5KFaiKcMJ6xxKLHqz2QXtSECyuqEpX8YsU/HNvuKH7zpojnaTY00kKN7nLIhMQF
	rIBLPEwuUpfE7SNUVH0TqaavTsPl8k7qzd4x/Yn3jF+4BdABfDOfY2ybHs+W3B4pM1aIvHG8XY7
	NfHA7hbwlRlJ7EqvviY1fEnT7yBC9xD85I1xL/2lYkdEpgP4LYXu+w3zwrsO46LVDB4EvhFif7b
	1ZQ1CjoWNBc9AmBiJY7Ddqj1hJQhJBrONPMsg3toVXDdTEVWRjTtuDiC/18szYaaopwl9J81As0
	3fZOVEPLYJVFBotxwyZgyo=
X-Received: by 2002:a05:690c:7443:b0:8b4:c545:7cd4 with SMTP id 00721157ae682-8b660df9862mr39279597b3.66.1796612966532;
        Sun, 06 Dec 2026 19:09:26 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6603fedbcsm40285797b3.2.2026.12.06.19.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:25 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:23 -0800
Message-ID: <b888236ca1176e84a5ad3557b0adb4f1833c7e00.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/6] slub_kunit: Add a test for selecting SLAB_BUCKETS at
 boot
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8E2D4100004
X-Stat-Signature: wk1honpqpmimq5pp7gt5uf34bjzcepgj
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796612967-507629
X-HE-Meta: U2FsdGVkX18genUjpYpyNWjGjGqi5vm3ei7Mgud3uBhiOY+oF8ebnGOGvMvqwUK8j/3mESkox3iQ3PWWYOWhuZZuKMNKiAcRhdYGi86Rw8n9NGUhG7sqkWSdjL2jluYT42eCGz4PBwf0236nfiqQmxnDnfQZQqAP1WoNieHlDZBLtGxYTAqZ9U15PWxlibXDAg9AzPrG/3qHkKvwjqfVP1qAqYcWtlRsJPId9zTv+pa0RVtmcBIYNBxvLsj+uiu7yw6KKpXx1NPa/Y9NyPO5iyB7scVxxbSL70DVLwowf3mINzmvlTJwIY6i4BkNS9CzoiSikiwg2bioSV3xhfaEw3NEzYkjW6u+Rbs5ocEYDdkaH0ZxjoIyJPCNw+HMmtAJHSvCa7Pg/5fK47lT/aRa5uz1CHHnvf8lTzcJ6sxNGMHtPeK4TmtfDq8bNUY2HIwPfdmU5/coVOCSCSzTajbAVRJah8XJn+wdHJgAEnB/5qsS0grv8qjSMdQh3ajZjeSQHmFMnT16Z48/hn21GWrYaB0aWeGGgiBs6dw6t5nNFTU1NRvI/3SECnP0cP2zrNS+V75pMnVxb+9IVjzZ4FzSsMlRG4G22myfSgkQ5QeNy7DrJP1/IKIlbdKo9NJX/2+j0Ka3GKL2AhfrKIeyAr1CKXibTlQWvmc5ntP0HhAUyRmXvh2mKT4na5Vf1Yh4H/nlUFx1glTRmoSMjyMC0w20iZ6los/7NWc+3OyDLgHdeXStuOD1wGO6NIGfqIX4K9Egj8AzwdVvLJNumW+RwaCosKzls7YvphxBLvFYBfKf1oQIdhFpVaCIUHkypteR83XGVy9fhmfMcdD0oE10WNIn0Rnb+wMK30dlIM249nto7t2eUS+BDCy/Z6NvxyBKYHCYvFSInwKwva9rqJE4Vk+hZKBfAuqCRGFIcQKKixKcQe8j5sPMTzNjX6lPwUhNRbupsOZ2bAE+RkTUDeIt/p7
 d3rQ4sEQ
 EJrMzriR9gVcu49j/B9hQ/JvX63Rkbr2ozJ4SDQ+f/JliKSHFe4gSS1zBnm95bXPZv2kYfkupJEtTW0tqJf2+P0PtkQ6oguRK8uKQ6DUtu7EU4OlnVNThi1TDMSx4JepR3v3LJoubPcAur+LxTf3cytyhWXNZAV66AazysFil1JOPInkGxdbIFzXi5lYNSnKB2lkDk8LYvxFfgJfZTE+hARg59SUoa2fQyunW0+nDaY6sFT237pryV1EZy/i32iyqDWZX2QgVQ4eGgDx4OD56OAS1qORxYkaAGyf18D6K16OWhQSW2w86eg2O6ZsLMZ5TOmORVL5v+q/LNjGAU4yFaPwQFioB9EMk+XBMedK5K50wpLTjgrs5+DpPssJAy7m8e9O3bPfztqd2hiYFty2a2UOpFflu/fZUtsMoaDiRpg79on3cCDLKLthaFBVq3NEanYEsDh0f3kw5TiA3oYzCcHoUvnQhO1yKKUeVVi4lAleoCbF6507BHBjvMhAIdZP5lXqAdBGMNeaQewmxsnMLXKAsBKNjFqLA6vxrkjCo/YWV2r3xtVAACZYVFCChSIk8Aqpon2osCGMNlrx9lLYkFaID4vReJYF96t/iAZjJRfJQl19/RRO3fbSRuzC+OD+mgcyG0hrhR1pX4dvUiKHmUYTwMP3CPFtLlP/TWg1wrFaH9180WrvWZK+z4RCSKI1mghNy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that memdup_user() allocates from the memdup_user buckets when
they're on, and from the regular kmalloc caches when they're off, as
with slab_hardening=nobuckets.

Make slab_buckets_enabled global and export it to KUnit so that the
test can see it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 lib/tests/slub_kunit.c | 37 +++++++++++++++++++++++++++++++++++++
 mm/slab.h              |  2 ++
 mm/slab_common.c       |  4 +++-
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4c..30820e041d34 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -9,6 +9,8 @@
 #include <linux/delay.h>
 #include <linux/perf_event.h>
 #include <linux/kprobes.h>
+#include <linux/mman.h>
+#include <linux/string.h>
 #include "../mm/slab.h"
 
 static struct kunit_resource resource;
@@ -324,6 +326,39 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_slab_buckets(struct kunit *test)
+{
+	unsigned long user_addr;
+	const char *name;
+	void *p;
+
+	if (!slab_buckets_enabled)
+		KUNIT_EXPECT_NULL(test, kmem_buckets_create("TestSlub_buckets",
+							    0, 0, INT_MAX, NULL));
+
+	if (!IS_ENABLED(CONFIG_MMU))
+		kunit_skip(test, "userspace allocation needs an MMU");
+
+	user_addr = kunit_vm_mmap(test, NULL, 0, PAGE_SIZE,
+				  PROT_READ | PROT_WRITE,
+				  MAP_ANONYMOUS | MAP_PRIVATE, 0);
+	KUNIT_ASSERT_NE_MSG(test, user_addr, 0, "Could not create userspace mm");
+	KUNIT_ASSERT_LT_MSG(test, user_addr, (unsigned long)TASK_SIZE,
+			    "Failed to allocate user memory");
+
+	p = memdup_user((void __user *)user_addr, 64);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, p);
+
+	name = virt_to_slab(p)->slab_cache->name;
+	if (slab_buckets_enabled)
+		KUNIT_EXPECT_TRUE_MSG(test, strstarts(name, "memdup_user-"),
+				      "allocated from %s", name);
+	else
+		KUNIT_EXPECT_TRUE_MSG(test, strstarts(name, "kmalloc-"),
+				      "allocated from %s", name);
+	kfree(p);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +552,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_slab_buckets),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
@@ -533,5 +569,6 @@ static struct kunit_suite test_suite = {
 };
 kunit_test_suite(test_suite);
 
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
 MODULE_DESCRIPTION("Kunit tests for slub allocator");
 MODULE_LICENSE("GPL");
diff --git a/mm/slab.h b/mm/slab.h
index 47a6cc8b22ff..9fbbd6ea5755 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -400,6 +400,8 @@ extern struct list_head slab_caches;
 /* The slab cache that manages slab cache information */
 extern struct kmem_cache *kmem_cache;
 
+extern bool slab_buckets_enabled;
+
 /* A table of kmalloc cache names and sizes */
 extern const struct kmalloc_info_struct {
 	const char *name[NR_KMALLOC_TYPES];
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 3659ad7f3f7d..9fadd8e723ac 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -29,6 +29,7 @@
 #include <linux/memcontrol.h>
 #include <linux/stackdepot.h>
 #include <trace/events/rcu.h>
+#include <kunit/visibility.h>
 
 #include "../kernel/rcu/rcu.h"
 #include "internal.h"
@@ -418,7 +419,8 @@ EXPORT_SYMBOL(__kmem_cache_create_args);
 
 static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 
-static bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
 static void __init slab_hardening_set_all(bool on)
 {
-- 
2.56.1



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF439606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GsbsAKF/
Received: by kanga.kvack.org (Postfix)
	id DE7BF6B05BC; Thu,  3 Dec 2026 10:25:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBEDE6B05BD; Thu,  3 Dec 2026 10:25:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFB996B05C1; Thu,  3 Dec 2026 10:25:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F09DC6B05BC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:25:26 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7541C406F4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:26 +0000 (UTC)
X-FDA: 85503045852.20.4E2FBF1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id BD6D8A000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:24 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="GsbsAKF/";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311524;
	b=qplaVrVvhmNmjXFSWlsF1+AYjLFk32VnSUa1PIb3+E2Y3yFG3YNG2UCNUsKZB5mTrdqpr5
	BSt6VUIBb4tKsfPdZColetGl2cQhrDTzrS+i3l5blxh9qL2C81tYL5g/1o10v09ZKsGg8O
	ENb46arFEkdqW3+cvGS6Pia3z2ASFq0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311524;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZHKtmx4NNpDiRDG0xqbYZT/rahqhwZPdKoPyUU0pw7g=;
	b=BV/DihGjlSr8aFPJBT6FGewK0uKK7zyITYdJiZtEZY2lau4edN5wsQwQjqZEjGwI24QapN
	qvY3AMk2nXEVy0IF8BNbpN+FLKZP1OesFwnY1c1Uc+cJeeKgNYncLL3WYpt3q2VP97hzu2
	ZKzEBS27SnRPS8tzjbR95YblThvSyag=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="GsbsAKF/";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D72CA1570;
	Thu,  3 Dec 2026 07:25:20 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 88E013F7D8;
	Thu,  3 Dec 2026 07:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311523; bh=oDxU1EAB/KDJgy2myOs7E2OhIaNzhgXUDSwvJeVejuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GsbsAKF/0uipgnKF5S+m+v2b9pnovS0y0MuvUcwLiiYff5neWk0eS1WFGtYYQ7ojf
	 o8+cIChWZXHtMkn/h7oSBXh2JTgkSBpucloK3c/9B7ayloShmoS5XT58bYXkI4pN2A
	 xgDYBx9AajL7iaKkT+s7Nj8/YIpnScu59oZvMl2o=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] mm: kmemleak: annotate the lockless accesses to the enable flags
Date: Thu,  3 Dec 2026 15:25:14 +0000
Message-ID: <20261203152515.2270778-4-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203152515.2270778-1-catalin.marinas@arm.com>
References: <20261203152515.2270778-1-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: BD6D8A000A
X-Rspam-User:
X-Stat-Signature: g8r8hektyxipnxanxisbodeoufj56qdx
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796311524-781130
X-HE-Meta: U2FsdGVkX18neT7WphARrshT6YFnLszJk16v5b/55KhzJhtR9X+zdkY4BmSX0FdK0/DIvDACuGfBZqRq9BAgkex9UEnKFzHJSmLTxTEwQC/zsv+aMPg7cNCrC2BpoKJ2y2/punRysTVl6gxr7mIY6BcaNw2RDgbFkb4ntNijqBSExi1XHptGjRwVrGbOdj2r8lhr1Md5XshyqntTe8HkoYo70KAAf5Z6CLEnbhNnDVl3KOQ7CvRbjrahkH4rAovPb8LEvWRocoqMPyN3tGC3seFFhChMJ+4+lDjYZ8srmOrpmp2qXjGrP13MsfiSoauQu7qmxC0oLsmS8kH1U75pbI4d/rBk/qbLqnrHsLWo+e82YAB7y6t2sa36/5Pew0hz0HNZ+ExoPbRfT8cCQ0SMKesFggbryr2Y9cJngeM7C2nuvncBvC8CUtuFNbHRF9EVMAWM2OHuTlI95hCaUOwEUBAE/8tfQaGaV2ZD6SsYEH0HnjQcNep5injKFSsZFPaQ2PQAH2TNVmYSXj+E9qZnyyUppHgmaAZa1dziHUoNrJKpojOph0nOgjbx2A+yFiw9H7aAMNu8zTlqdvG+zcJXGACfnNzifysCPYgxhFuHJqW3fBzI0DGOPp4zbORgEBm8LNFLvMV4lmzEgnls7Hlrn11ho7QDhrmHyKW7CN9n72rOS2U2QN9nz8qGO96hzU7Sir/NUdR8wp9qVFueaVVlB/5qZ7V9TILru2GkjEUHVf2W0GuRD64gEbYibydrG+oPuvzV+bqDyV8jztZxRlEDGP4d2gL6o87/8P+VpLoqiHAMGMSyvB2e9Ele3TPCE+0SPRPdujVk21oXX5fJShxR9f4+zEEWDHTRt87dpnf5yEtC+HUZB433pTeQiuqsjug9uA8OifGcGYVVtPiiQ1mWDMZPCTX6s/xt5mhnwAzvljD04bRuVsC9JhtKJwvENqDhtizVbvNW+qmU8i2TDBU
 IJGcKdyV
 SHkNf8jm7V3+lBqDi6o2ij/Zs7S2nY6/KNR+oR7jYJ2lpuAMuch0tAxVNx1urT4uy4PWYfQe9gCYlo3MyVKJefVmhpK2ybwnZjFpahIBqTGrovMCPnMk20Yv6pfTMuxtx9ohWl9NXAIeWrVY9RdCFEyQqZdZM1mvD9jpqp6q0OOOOloUCbUPsE+boSThs3RhUyzHAyWsuRNbccxeQC7WhckkFodt8MPYg2DngsDU4535vup69tLNa6rx6CyMCY27xjP6Mlr6dbD75jufWzpdjAxiSJSplWh/hN+ZsgJzqCjRqGDuQl+/UpFL1Smq3IKgh1xjGpUJfjmrRaLYr7elBKdnZaNONS0sm16mw2QgeoRRsbbRLKeNXtNoE0vKTfaSjrhyEzUBfAUOw7WAPp6Jy0DP/uHTR2fAw9vCQrOVXU/SVXE6juW5Oqu6QchksItLD53EM2S0YY30ODrPKxjRUfCYBug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmemleak_enabled and kmemleak_free_enabled are read without a lock in
the kmemleak callbacks while kmemleak_disable() and
kmemleak_do_cleanup() clear them. Use READ_ONCE() and WRITE_ONCE() for
these accesses. No functional change.

Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 46 +++++++++++++++++++++++-----------------------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 0fd3ea174367..9af4fbf704a1 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -315,7 +315,7 @@ static void hex_dump_object(struct seq_file *seq,
 	 * Frees are no longer tracked, so the object may have been freed or
 	 * unmapped. The callers hold scan_mutex, under which the flag is cleared.
 	 */
-	if (!kmemleak_free_enabled)
+	if (!READ_ONCE(kmemleak_free_enabled))
 		return;
 
 	if (object->flags & OBJECT_PERCPU)
@@ -1121,7 +1121,7 @@ void __ref kmemleak_alloc(const void *ptr, size_t size, int min_count,
 {
 	pr_debug("%s(0x%px, %zu, %d)\n", __func__, ptr, size, min_count);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		create_object((unsigned long)ptr, size, min_count, gfp);
 }
 EXPORT_SYMBOL_GPL(kmemleak_alloc);
@@ -1140,7 +1140,7 @@ void __ref kmemleak_alloc_percpu(const void __percpu *ptr, size_t size,
 {
 	pr_debug("%s(0x%px, %zu)\n", __func__, ptr, size);
 
-	if (kmemleak_enabled && ptr && !IS_ERR_PCPU(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR_PCPU(ptr))
 		create_object_percpu((__force unsigned long)ptr, size, 1, gfp);
 }
 EXPORT_SYMBOL_GPL(kmemleak_alloc_percpu);
@@ -1162,7 +1162,7 @@ void __ref kmemleak_vmalloc(const struct vm_struct *area, size_t size, gfp_t gfp
 	 * A min_count = 2 is needed because vm_struct contains a reference to
 	 * the virtual address of the vmalloc'ed block.
 	 */
-	if (kmemleak_enabled) {
+	if (READ_ONCE(kmemleak_enabled)) {
 		create_object((unsigned long)area->addr, size, 2, gfp);
 		object_set_excess_ref((unsigned long)area,
 				      (unsigned long)area->addr);
@@ -1181,7 +1181,7 @@ void __ref kmemleak_free(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_free_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_free_enabled) && ptr && !IS_ERR(ptr))
 		delete_object_full((unsigned long)ptr, 0);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free);
@@ -1199,7 +1199,7 @@ void __ref kmemleak_free_part(const void *ptr, size_t size)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		delete_object_part((unsigned long)ptr, size, 0);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free_part);
@@ -1215,7 +1215,7 @@ void __ref kmemleak_free_percpu(const void __percpu *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_free_enabled && ptr && !IS_ERR_PCPU(ptr))
+	if (READ_ONCE(kmemleak_free_enabled) && ptr && !IS_ERR_PCPU(ptr))
 		delete_object_full((__force unsigned long)ptr, OBJECT_PERCPU);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free_percpu);
@@ -1235,7 +1235,7 @@ void __ref kmemleak_update_trace(const void *ptr)
 
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (!kmemleak_enabled || IS_ERR_OR_NULL(ptr))
+	if (!READ_ONCE(kmemleak_enabled) || IS_ERR_OR_NULL(ptr))
 		return;
 
 	object = find_and_get_object((unsigned long)ptr, 1);
@@ -1267,7 +1267,7 @@ void __ref kmemleak_not_leak(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		make_gray_object((unsigned long)ptr);
 }
 EXPORT_SYMBOL(kmemleak_not_leak);
@@ -1284,7 +1284,7 @@ void __ref kmemleak_transient_leak(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		reset_checksum((unsigned long)ptr);
 }
 EXPORT_SYMBOL(kmemleak_transient_leak);
@@ -1298,7 +1298,7 @@ void __ref kmemleak_ignore_percpu(const void __percpu *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR_PCPU(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR_PCPU(ptr))
 		make_black_object((unsigned long)ptr, OBJECT_PERCPU);
 }
 EXPORT_SYMBOL_GPL(kmemleak_ignore_percpu);
@@ -1316,7 +1316,7 @@ void __ref kmemleak_ignore(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		make_black_object((unsigned long)ptr, 0);
 }
 EXPORT_SYMBOL(kmemleak_ignore);
@@ -1336,7 +1336,7 @@ void __ref kmemleak_scan_area(const void *ptr, size_t size, gfp_t gfp)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && size && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && size && !IS_ERR(ptr))
 		add_scan_area((unsigned long)ptr, size, gfp);
 }
 EXPORT_SYMBOL(kmemleak_scan_area);
@@ -1354,7 +1354,7 @@ void __ref kmemleak_no_scan(const void *ptr)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (kmemleak_enabled && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
 		object_no_scan((unsigned long)ptr);
 }
 EXPORT_SYMBOL(kmemleak_no_scan);
@@ -1370,7 +1370,7 @@ void __ref kmemleak_alloc_phys(phys_addr_t phys, size_t size, gfp_t gfp)
 {
 	pr_debug("%s(0x%px, %zu)\n", __func__, &phys, size);
 
-	if (kmemleak_enabled)
+	if (READ_ONCE(kmemleak_enabled))
 		/*
 		 * Create object with OBJECT_PHYS flag and
 		 * assume min_count 0.
@@ -1390,7 +1390,7 @@ void __ref kmemleak_free_part_phys(phys_addr_t phys, size_t size)
 {
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
-	if (kmemleak_enabled)
+	if (READ_ONCE(kmemleak_enabled))
 		delete_object_part((unsigned long)phys, size, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_free_part_phys);
@@ -1404,7 +1404,7 @@ void __ref kmemleak_ignore_phys(phys_addr_t phys)
 {
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
-	if (kmemleak_enabled)
+	if (READ_ONCE(kmemleak_enabled))
 		make_black_object((unsigned long)phys, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_ignore_phys);
@@ -1533,7 +1533,7 @@ static void pointer_update_refs(struct kmemleak_object *scanned,
  */
 static int scan_should_stop(void)
 {
-	if (!kmemleak_enabled)
+	if (!READ_ONCE(kmemleak_enabled))
 		return 1;
 
 	/*
@@ -2413,14 +2413,14 @@ static ssize_t kmemleak_write(struct file *file, const char __user *user_buf,
 		return ret;
 
 	if (strncmp(buf, "clear", 5) == 0) {
-		if (kmemleak_enabled)
+		if (READ_ONCE(kmemleak_enabled))
 			kmemleak_clear();
 		else
 			__kmemleak_do_cleanup();
 		goto out;
 	}
 
-	if (!kmemleak_enabled) {
+	if (!READ_ONCE(kmemleak_enabled)) {
 		ret = -EPERM;
 		goto out;
 	}
@@ -2523,7 +2523,7 @@ static void kmemleak_do_cleanup(struct work_struct *work)
 	 * the memory accesses below is guaranteed by the kthread_stop()
 	 * function.
 	 */
-	kmemleak_free_enabled = 0;
+	WRITE_ONCE(kmemleak_free_enabled, 0);
 	mutex_unlock(&scan_mutex);
 
 	if (!kmemleak_found_leaks)
@@ -2545,13 +2545,13 @@ static void kmemleak_disable(void)
 		return;
 
 	/* stop any memory operation tracing */
-	kmemleak_enabled = 0;
+	WRITE_ONCE(kmemleak_enabled, 0);
 
 	/* check whether it is too early for a kernel thread */
 	if (kmemleak_late_initialized)
 		schedule_work(&cleanup_work);
 	else
-		kmemleak_free_enabled = 0;
+		WRITE_ONCE(kmemleak_free_enabled, 0);
 
 	pr_info("Kernel memory leak detector disabled\n");
 }


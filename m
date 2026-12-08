Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A05EF606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7tgUZt7
Received: by kanga.kvack.org (Postfix)
	id 2C85F6B05C2; Tue,  8 Dec 2026 01:37:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A0426B05C3; Tue,  8 Dec 2026 01:37:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B5456B05C4; Tue,  8 Dec 2026 01:37:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 67C5E6B05C2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:33 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A1E94A0B26
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:32 +0000 (UTC)
X-FDA: 85519859544.21.4981E34
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf14.hostedemail.com (Postfix) with ESMTP id C9E6D100010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:30 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=g7tgUZt7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711850;
	b=UXX+oHzwNWzlMFPAaVt4gkDyc/Te3CVMI853/L6Ub2an5BvuMMM50G7NAdf/1lt8/nGlmU
	DF7J0w7GRAsMbebfBzl1j00YuiNW1Vw/iV1+Zm/aDfmz712a5s4g/faBCy7tte/lAnSJy3
	7MObS8hffQKHoy2PUm7anX/opU83yis=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711850;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gGGVi5GltblLcxQ0B0V04T3OsaAqbfKEcpkxbIGUN7E=;
	b=qhmYJY4E5yySN0f6n7vK8oqRJ6FT8+vqH1hpBjiMG4q6sB3q72MusVuMbsZwq9ZTgzJXbH
	gaK3xPCnDo+aQluhUXakgIbjhRG37pmX1hNzN/rm6FIbUlDBXKD2OekX6HECjLlfwkwKIH
	E29wDSMO3LJmhUUcXLfxtGVPSVu4gXk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=g7tgUZt7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso7474098eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711850; x=1797316650; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGGVi5GltblLcxQ0B0V04T3OsaAqbfKEcpkxbIGUN7E=;
        b=g7tgUZt73lKXAIbVkoXNgZgFIAsDraV4tQgie6DqwEhMiozt2fG3WIYvwtY52pXIC/
         wNTj2TLIVgQaPAgWqklEvWIU9ksaqLLIbKy5KXx/f21H9lL3bDw5t3gTndph+iIJSY7/
         veNWm+AE6T2rc7fOeIz8wSbdQMi7W6humEwdg1odSYnVptJq2/iqWgf0iPXXfC6kJh9S
         v868oyhh7R/suHesZuJPQXCzzuXc65AljZz9AAa7HyDBkmXyAHIDy/jQAQlUPWgBXmGd
         HkXisAuMIWQV4d1dlDIgYFSt1nmAKdoKR+giZmNzrI4GD5uG4OHAZWAIw01MStlyOAW4
         gLvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711850; x=1797316650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gGGVi5GltblLcxQ0B0V04T3OsaAqbfKEcpkxbIGUN7E=;
        b=rLAZCULWlwoZtmZrhTYZFCxeFM9ULmMaqxh+2iNsolV9pUEjDbmmhqN9koHERCrpR0
         nY8oihLlEHxs6EJeD9bGIc6vw/N7fcODhxt+In1md4DwllSF/0Ay48PwlGE2j90WJD9R
         gF13bHN+hJMUeE2n6iCH0DiY7A51if8nQ532ZMk8qv1fWOTGVbgWjlqXhhVNwP30/v7+
         2X/JZ8xBr85yLkGQL87kK8inVgjjuzDtknWR5/Gd0PCNUf375UgN8Qd69OuwJ4VESuWZ
         NfAHa8QIv8MdPmve0iI/WhYSx7DynlbShVRF0Z8ncYiIT00quBs7WH1qDak/k/Q2p8B+
         ckeQ==
X-Forwarded-Encrypted: i=1; AL+hErFUc/Ty95+LYendGhc4s4fW8byPrAiiKITXr3NWdNhjcHNP8Xb2SVZtUNywWyNyVEybk1AR76zfFA==@kvack.org
X-Gm-Message-State: AB4q+uEJ/XEZswDJeJ87TtkX9QjuikmhhlsC/zqrRhpxkiRQHJdLyazS
	x8j4h0++r5yRspuWK7i9yrAOOeJcQCLm5W2zm/YEsmbi+gc2OSQiGR2M
X-Gm-Gg: AZFdTZc6u/2jLLRhgTsNvj/VO1y5LTSErBkn38RNJ6NBnn351BWoP+8OwjJJbFp1rjI
	/P0USg+o/SqgP1x+AsfsBXn0SsgumAIaGCQW/3/eU1mJoqNZcmbBWkML0l/AoVsYH+Ops5O2Zn1
	03deWnoNTqtTwXyyb+N+1tr8OU0ExpKrzkI714EOxRJm5J5zm3gHCjRCuUaIitt8ZrtpIKYLWa8
	CAdDf9pM1vH8ydxUfPJurdMpeSpMKm0bmtNcsnSGDspH47C9WvD6UdNKwP5ycEzM6IRPGLIyme8
	lROLMkLGidsZKVho6jnEwP6STLu5LWSwGqsy6+IlmAgYNfQih34Bek6MZKPxg1zwJqv4dcyJlKw
	LSwM6Z8dusDRzx6y/e3KDI02qnj2peMwgPi8s3iEtPpRlC5L2ONURtTaMFjz/nDU3wgsQF5Bb43
	+PMBY2vj2dK1NMhAWwRRpUeyInnJV9Lf2FYv9rJcUQTE2sTCi5Hj2L2shnTszTZB+ODlQ9jkxIg
	KhmmZhNtQj2cZJH39wjBkIUfYNvY+Fe2Mf5ZIVU7SmEbGXmjKDJQgGGirORDO8J+GizA16SaEYf
	uf0ACjstHDMH1VeqdTorI07/yhb5Ly7HTmDuWEtaJQ==
X-Received: by 2002:a05:693c:87ca:b0:386:b54a:7f6e with SMTP id 5a478bee46e88-3875215e121mr2054983eec.6.1796711849507;
        Mon, 07 Dec 2026 22:37:29 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:28 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v6 7/8] mm: zswap: Refactor and optimize zswap_store_pages() batch operations
Date: Mon,  7 Dec 2026 22:37:13 -0800
Message-Id: <20261208063714.20814-8-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: y7rgrhz7ikseyu7xjtnq66eyxxg9g7aq
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C9E6D100010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796711850-753944
X-HE-Meta: U2FsdGVkX19qDYmYFgtz/KyJAFrOJkVjxQ+P81C0eCv5T3cNkPKfHpQ75SQRbZlwMX0hjZYS4quLdeiL2+aMrWN7LN2UHRggoza9Po9mmZSyX2blBF1yBjtTwnK/z3UhGqKkKdkj8Ujll5pVkeYjFnYSEKvaOf89OoNCOmGeWIxmSXtmmWqqNc2mBaBq1V79H33b8ywUx0f5S0MgzjeybVyJOi+jMP8mKo1sS4agZEoqEsxLzCYH8wPK5DD2BDpi4MYL8WUeqTH2o/b6a1wk71lB5PGXKbLqCtvro/CZ/FON6fhURyxg0Aes7OFa1+NLRQ6a+5e0a08AiuEA6bBLNUNg/uoTNfOY3k1af4abUGvDBnl1ie0OXCo0k/GULq4HcrzT1CiziWCV6BQxW+qZdWNlrHoLKt+69MWO4pwRNSnkBgtRbftbM/umOH3Rt7/iSu7OBeGAiZnjkfDULb6BVdBXV0QY/tv6bm2Qd/tZEeCLCv/irS4bF6c94P2lKDFNvhDhWWEGjTZ9nJeADMDom6H2Ub+y5bG02yKCxYFIyGtRSDUxh1mBoGmKmAyMLt5cmWYWnBMU0e8nrn3NHhqlkoLDowWpbOw2GYEx4X82JjsjPFbBdwha1FQWjKzkjJ98AK8yB7gVb5nQRo0L5J+kFIDiGQGvxAueOuvgxk8an+UeCCBBN2CMUjD7aeOFd0ksZ9ol8HIcqAICimLtGEOxRVMlPxFTBmsK6+XrC0gB6b/r6hEszzPM6wfrofPNY3qOUZIWFC/6KtvwmqK7en8373LQs7iM+oTJ3YcB22vx5++aIZEp2NJx+4Jd0h0kZxctDF59Il1jbKURRF8ViyXKHSk9DBGb43AIsa3Xl+aPbdyBBlULAKhq3AGA/17cuFJk8qN1Ymtst9TesttmVdtFWHqDd3OUC9Bu4YgNDfU2xJN1FY1/mCWBw21iS4GsGUN3LgXz42UWL80hmGBlsfY
 KxGm8D1Y
 uCKgy0/UcHsrXRjHv5OL0BmWyNisHIEHh2lggL7r/9e02DZF8iCS8nlZzDeVwjcEqvZakXWlMkyGaQXMPsfb1txzkcZt95adxXkX2WtlHzPLBByW25VcIEl67WpuyBSvAIdfNGI3KSURLRuybX/usNYIUJkSPvrdmYylTaEdStXscvNlwoK3ToVdavT0PVDN3GwUCpaZoPa+D8EWHn0a/hVYxvNalvMW5Qo8pzdkpmaWtWxcrlScQjLsJYmHfMaQidp+dajQa9XDo/3XFbauBRZ00jfP5hwFhRRsiDJTRLxg+khcRnJGsYSjBTypznnn4rO6/RBWJNrubD2EksNQiYfGrJ9SWeqpImsfw1rVJrJAxs/f/ueZkU2bv6geRedhuZKpddKDzaPCQn7N9joCDJPnh7CmIya880SR3s70V7nuhx1n8L3Hfu2XlrfFgK9xyDYOyc3YueFJFZsxUiGnh/M54VwKdsT5HegLCJWVbAHcst9zXEGU7xfsmLfigfXFoPPySD8h0K5a6JapO+u4rAAdVAL+24D9SCDdrF9dKUOAJR8m/RaLvkLF6IbT0W+Hz9wos478g9TWr81oSQpMhP4DUbIztGXHA5102h+VFErgRyclXwwCbgvqDFt33re+Onl1WtekyRwYIxKl2yiN4RuL1RzTWjra7M+CRK5iUc7ujr8U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The various stages of zswap_store_pages() are broken down into routines
that work on a batch of data when a large folio is being processed:

 zswap_init_entries()
 zswap_tree_stores()

The struct zswap_store_context is used to pass constraints and data
among these batching components. The resulting code is highly simplified
and maintainable, where each of the batching sub-routines of
zswap_store() can be optimized modularly.

For instance, the zswap_tree_stores() now does the zswap atomics
counter increments, getting pool references, getting objcg references
and objcg zswap charging at the batch level. A new
obj_cgroup_charge_zswap_many() is added to enable batch charging of
compressed bytes for multiple pages/incompressible pages in the batch,
in order to accurately update the MEMCG_ZSWAP* counters.

The next commit will implement batching of zswap_compress().

Subsequent RFC patch series will be submitted, that implement ideas
building upon this batching framework:

 1) Replacing zsmalloc with SLUB allocator, comprising of kmem_caches
    for a finite # of compressed size bins. This enables bulk allocation
    of compressed buffers in a batch that belong to the same size
    bin. It gets rid of significant zsmalloc latency overhead (locks,
    compressed data spanning zspages, etc.), without compromising memory
    efficiency.

 2) vmscan reclaim batching of hybrid any-order folios, that will submit
    a batch of folios to zswap_store()'s batching framework to optimize
    storing of batches of pages from different folios, in addition to
    within large folios.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/linux/memcontrol.h |  13 ++-
 mm/memcontrol.c            |  16 ++--
 mm/zswap.c                 | 185 +++++++++++++++++++++++++------------
 3 files changed, 144 insertions(+), 70 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b357..a8bbdc28a9bb 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1250,6 +1250,11 @@ struct mem_cgroup *mem_cgroup_from_css(struct cgroup_subsys_state *css)
 	return NULL;
 }
 
+static inline void obj_cgroup_get_many(struct obj_cgroup *objcg,
+				       unsigned long nr)
+{
+}
+
 static inline void obj_cgroup_get(struct obj_cgroup *objcg)
 {
 }
@@ -1952,7 +1957,8 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_ZSWAP)
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 #else
@@ -1960,8 +1966,9 @@ static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
 	return true;
 }
-static inline void obj_cgroup_charge_zswap(struct obj_cgroup *objcg,
-					   size_t size)
+static inline void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg,
+						size_t size, u8 nr_pages,
+						u8 nr_incomp_pages)
 {
 }
 static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074a..a20d5179fbfb 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6371,14 +6371,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 }
 
 /**
- * obj_cgroup_charge_zswap - charge compression backend memory
+ * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
+ *                                from compressing a batch of pages.
  * @objcg: the object cgroup
- * @size: size of compressed object
+ * @size: total compressed length of a batch of compressed objects
+ * @nr_pages: # of pages that were compressed to store in zswap
+ * @nr_incomp_pages: # of incompressible pages to store in zswap
  *
  * This forces the charge after obj_cgroup_may_zswap() allowed
  * compression and storage in zswap for this cgroup to go ahead.
  */
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages)
 {
 	struct mem_cgroup *memcg;
 
@@ -6397,9 +6401,9 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(objcg);
 	mod_memcg_state(memcg, MEMCG_ZSWAP_B, size);
-	mod_memcg_state(memcg, MEMCG_ZSWAPPED, 1);
-	if (size == PAGE_SIZE)
-		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, 1);
+	mod_memcg_state(memcg, MEMCG_ZSWAPPED, nr_pages);
+	if (nr_incomp_pages)
+		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, nr_incomp_pages);
 	rcu_read_unlock();
 }
 
diff --git a/mm/zswap.c b/mm/zswap.c
index 175fa5b016b1..e6af4c483f3e 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -492,12 +492,12 @@ static int __must_check zswap_pool_tryget(struct zswap_pool *pool)
 }
 
 /* The caller must already have a reference. */
-static void zswap_pool_get(struct zswap_pool *pool)
+static inline void zswap_pool_get_many(struct zswap_pool *pool, u8 nr)
 {
-	percpu_ref_get(&pool->ref);
+	percpu_ref_get_many(&pool->ref, nr);
 }
 
-static void zswap_pool_put(struct zswap_pool *pool)
+static inline void zswap_pool_put(struct zswap_pool *pool)
 {
 	percpu_ref_put(&pool->ref);
 }
@@ -1603,55 +1603,58 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
+/* Functions called by zswap_store(), that operate on batches of pages. */
+
 /*
- * Store multiple pages in @zc->folio, starting from the page at index @start up
- * to the page at index @end-1.
+ * zswap_init_entries() co-locates most of the zswap entry fields' setup under
+ * the assumption that all phases of store processing will succeed.
  */
-static bool zswap_store_pages(struct zswap_store_context *zc,
-			      unsigned long start,
-			      unsigned long end,
-			      struct zswap_pool *pool,
-			      struct obj_cgroup *objcg)
+static inline void zswap_init_entries(struct zswap_store_context *zc,
+				      struct zswap_pool *pool,
+				      struct obj_cgroup *objcg)
 {
-	u8 i, store_fail_idx = 0;
-	bool ret;
-
-	zc->nr_pages = end - start;
-	zc->folio_start = start;
-
-	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
-
-	ret = zswap_entries_cache_alloc_batch(zc);
-	if (unlikely(!ret))
-		return false;
+	struct zswap_entry *entry;
+	u8 i;
 
 	/*
 	 * Co-locate entry initialization as much as possible here to
 	 * minimize potential cache misses.
 	 */
 	for (i = 0; i < zc->nr_pages; ++i) {
+		entry = zc->entries[i];
 		/*
-		 * Set pool_idx before the xa_store() below publishes the entry, or a
-		 * concurrent reader could resolve a stale pool_idx left by slab reuse
-		 * to an unrelated live pool.
+		 * Set pool_idx before the xa_store() in zswap_tree_stores()
+		 * publishes the entry, or a concurrent reader could resolve a
+		 * stale pool_idx left by slab reuse to an unrelated live pool.
 		 */
-		zc->entries[i]->pool_idx = pool->idx;
-		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
-							zc->folio_start + i);
-		zc->entries[i]->objcg = objcg;
-		zc->entries[i]->referenced = true;
-		zc->entries[i]->nid = zc->nid;
-		INIT_LIST_HEAD(&zc->entries[i]->lru);
+		entry->pool_idx = pool->idx;
+		entry->swpentry = folio_swap_entry(zc->folio,
+						   zc->folio_start + i);
+		entry->objcg = objcg;
+		entry->referenced = true;
+		entry->nid = zc->nid;
+		INIT_LIST_HEAD(&entry->lru);
 	}
+}
 
-	for (i = 0; i < zc->nr_pages; ++i) {
-		if (!zswap_compress(zc->folio, zc->folio_start + i,
-				    zc->entries[i], pool))
-			goto store_pages_failed;
-	}
+/*
+ * zswap_tree_stores() stores the batch entries in xarray and adds them to the
+ * zswap LRU list. If an error occurs during xa_store(), localized state
+ * unwinding is done to erase prior batch entries from the xarray and delete
+ * them from the zswap LRU list. Remaining batch cleanup occurs in
+ * zswap_store_pages(). As batch entries are processed, we maintain aggregate
+ * statistics to do the accounting in one bulk operation.
+ */
+static bool zswap_tree_stores(struct zswap_store_context *zc,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
+	struct zswap_entry *old, *entry;
 
 	for (i = 0; i < zc->nr_pages; ++i) {
-		struct zswap_entry *old, *entry = zc->entries[i];
+		entry = zc->entries[i];
 
 		old = xa_store(swap_zswap_tree(entry->swpentry),
 			       swp_offset(entry->swpentry),
@@ -1663,13 +1666,11 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			zswap_reject_alloc_fail++;
 			/*
 			 * Entries up to this point have been stored in the
-			 * xarray. zswap_store() will erase them from the xarray
-			 * and call zswap_entry_free(). Local cleanup in
-			 * 'store_pages_failed' only needs to happen for
-			 * entries from [@i to @nr_pages).
+			 * xarray. Local cleanup in 'tree_store_failed' needs to
+			 * erase entries up until now.
 			 */
 			store_fail_idx = i;
-			goto store_pages_failed;
+			goto tree_store_failed;
 		}
 
 		/*
@@ -1680,22 +1681,10 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 		if (unlikely(old))
 			zswap_entry_free(old);
 
-		/*
-		 * The entry is successfully compressed and stored in the tree,
-		 * and further failures will be cleaned up in zswap_store().
-		 * Grab refs to the pool and objcg, charge zswap memory, and
-		 * increment zswap_stored_pages. The opposite actions will be
-		 * performed by zswap_entry_free() when the entry is removed
-		 * from the tree.
-		 */
-		zswap_pool_get(pool);
-		if (objcg) {
-			obj_cgroup_get(objcg);
-			obj_cgroup_charge_zswap(objcg, entry->length);
-		}
-		atomic_long_inc(&zswap_stored_pages);
+		total_batch_comp_length += entry->length;
+
 		if (unlikely(entry->length == PAGE_SIZE))
-			atomic_long_inc(&zswap_stored_incompressible_pages);
+			++nr_incomp;
 
 		/*
 		 * We finish by adding the entry to the LRU while it's already
@@ -1710,17 +1699,91 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 		zswap_lru_add(entry);
 	}
 
+	/*
+	 * Each batch entry is successfully compressed and stored in the tree,
+	 * and further failures will be cleaned up in zswap_store().
+	 * Next, we do bulk accounting for the batch: grab refs to the pool and
+	 * objcg, charge zswap memory, increment zswap_stored_pages and
+	 * zswap_stored_incompressible_pages. The opposite actions will be
+	 * performed by zswap_entry_free() when the entry is removed from the
+	 * tree.
+	 */
+	zswap_pool_get_many(pool, zc->nr_pages);
+	if (objcg) {
+		obj_cgroup_get_many(objcg, zc->nr_pages);
+		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
+					     zc->nr_pages, nr_incomp);
+	}
+	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
+	if (unlikely(nr_incomp))
+		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);
+
+	return true;
+
+tree_store_failed:
+	/*
+	 * We only cleanup the current batch here. The cleanup of other
+	 * batches in the folio is deferred to zswap_store().
+	 */
+	for (i = 0; i < store_fail_idx; ++i) {
+		xa_erase(swap_zswap_tree(zc->entries[i]->swpentry),
+			 swp_offset(zc->entries[i]->swpentry));
+		zswap_lru_del(zc->entries[i]);
+	}
+
+	return false;
+}
+
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1, i.e. @zc->nr_pages. Each phase of
+ * zswap_store_pages() does batch processing of @zc->nr_pages in the folio.
+ * State unwinding is kept to a minimum as a result of the batch processing: a
+ * batch proceeds to the next phase of store processing only if it passes this
+ * stage. The batch cleanup is consolidated under the @store_pages_failed
+ * label. Errors in storing a batch result in folio level cleanup occurring in
+ * zswap_store().
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      unsigned long start,
+			      unsigned long end,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	bool ret;
+	u8 i;
+
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
+
+	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
+
+	ret = zswap_entries_cache_alloc_batch(zc);
+	if (unlikely(!ret))
+		return false;
+
+	zswap_init_entries(zc, pool, objcg);
+
+	for (i = 0; i < zc->nr_pages; ++i) {
+		if (!zswap_compress(zc->folio, zc->folio_start + i,
+				    zc->entries[i], pool))
+			goto store_pages_failed;
+	}
+
+	ret = zswap_tree_stores(zc, pool, objcg);
+
+	if (unlikely(!ret))
+		goto store_pages_failed;
+
 	return true;
 
 store_pages_failed:
-	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+	for (i = 0; i < zc->nr_pages; ++i) {
 		if (zs_handle_is_allocated(&zc->entries[i]->handle))
 			zs_free(pool->zs_pool, &zc->entries[i]->handle);
 	}
 
-	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
-				       zc->nr_pages - store_fail_idx);
-
+	zswap_entries_cache_free_batch(zc->entries, zc->nr_pages);
 	return false;
 }
 
-- 
2.39.5



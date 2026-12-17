Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B81E606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XSRBQg4k
Received: by kanga.kvack.org (Postfix)
	id 960886B05DC; Thu, 17 Dec 2026 15:58:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9377A6B05DD; Thu, 17 Dec 2026 15:58:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84EE26B05DE; Thu, 17 Dec 2026 15:58:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 535A46B05DC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:39 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1B5F9A046A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:38 +0000 (UTC)
X-FDA: 85554688716.21.C80F456
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf29.hostedemail.com (Postfix) with ESMTP id 675E9120005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:36 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XSRBQg4k;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541116;
	b=T2YIaJtugWzTdKwFIYdJV1/dwIt6RzbuRsWtcONgAxFMksjAZtYANKNZtgc3z9gr3ouAxH
	i1eGRF04pP66tS0GlOO7c0rLJyQLPpJAc9wvo+nzs3Uv5umkOz4ph0QbUdqBhmujO1vzvr
	bxvz6S1+awTYQNBUcXNtdOUO4xuD9zs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541116;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NmaRsa50THtfKQrCkUJh8LKWO2dD78xYQPVJ9ff/FjI=;
	b=kEdZKgELL7YONqhJjcdSGqk/+7MU3UPuAy39N4D4v1w35Cmk2sZSC3ifhbi2cdCZ26RiVK
	OLlbesgyOqJjzznRAOgXDmBE41yp/vxURpg0oVKCobpmlj+BLd7+rqmXIzkSvu9t/OV0GX
	W4KPWaE+r4hExBZWb0eCDURQxy0w20o=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XSRBQg4k;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-680a7dc3eb6so436371d50.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541115; x=1798145915; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NmaRsa50THtfKQrCkUJh8LKWO2dD78xYQPVJ9ff/FjI=;
        b=XSRBQg4kGZva3yXeaOEYSNWnOzFGd1oSLPEzZxRz88QwasOsJE/cfdfYU8kPj1TmJD
         lsa/4VeOOo23KkKGFHCCJ76OohkM9XbJFURVZddPCz2A+hHg2zadl5Kc+Kqd82y63Omf
         cLiPEhlk3lLUw7B4rvnKD8y6Fw5zvoQVUCYf88J55sZu/MU20ydsfe7LfxNCtO3eXkJ0
         qBJH6VsBfDZYbmYRFDeEWLLlSaAt3i7zvdaoqdTZPXpmupEkypqmw8YyWuu9zJpkBttJ
         If5WVbif3qwV1XwF/OxE3Ni/VSHAh6A+TI406fD3QHonWXh2/SLf3BXzN+ePhCtmy7r2
         srdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541115; x=1798145915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmaRsa50THtfKQrCkUJh8LKWO2dD78xYQPVJ9ff/FjI=;
        b=BEAwpgW6HJWHozh2YS1HxtFwn16VRyIF+Bfm62MtT7qOBH9RSiazWagRSH5NuT8FwB
         RFv8kqllFslQbg0kAGZBlz9FqVixDTIjxmTut8rjdzb22NlRPwKgvWI6gOelWx4yvX0f
         geVk8jcLNkFyy5wv8+7n5uY9qKREYPaYjQltVo1miFfIdBJjzWlmwYmHwpTS/zlLzx3a
         Ce//MJuL5Fqd79OYH+LusMC0fY3v16wQiFfayEbcYTTFQ9MKKRXK7Y4YgXumymCi3yMd
         cgxBd5ZFZDzepYJ79o3nPbujA8hI1DIMuRC00pCh1S4ozAzjaC2RtDGBIyTC4mjQkQTB
         +Edg==
X-Forwarded-Encrypted: i=1; AL+hErF9yOP+fR8WEbBfDIwDNXFDLlE+G6UZxQ8kCGHJI6pllaAQ35BcZoWVqTrLs2EgfETglQM7IcLutw==@kvack.org
X-Gm-Message-State: AB4q+uFuLfBDtWVZulVnZcZ4GwLVrqgHHTUocuaki+YM/7gNzf5KoZlH
	IVBnhy6i1yJnhbtfhYUR0rM/KvN9eP/uz9Ad9DwjuVqYAvzWP6okiEI=
X-Gm-Gg: AZFdTZeki7kKxWH/TPdjPSZXZ/DPQng2gz2jCqb5lEFNuQavZEkCueR4hA91EcctJSu
	PpZLtb1TaoOnbT7ClRKmxaE89haAyrJcVDftxhSWx6J+8EDiPPpq2ztCD803xDHPa6xxzfpnWEY
	g8LdRUrq6M1YxnKcA+SZZNVYhdLaDghAOO4MGhVX8nGhQwuYCb3Ni+XcTfkx2NBs+0zrzNh3yrA
	vSCcS0hSAiCtYfmHu2sCm+mujqtH3f58ucfo3BntGemSpwgyxxTtMOop8YbPV980Htqj1+He1Bn
	x7+y0NfMECPV3EfVvShEUYQX9mg6Pr0s2N1S5dljrAf6BKxj3xp+xVr7W/CPGMudXVm5uRklFr2
	eI0H/2joBTi7TYLuVsuX68RAarD4zC3vAh13RwflFjFup2y8vxXPX1C+r0ffi1jEr0dP7bIJBzI
	s7Tve6x2N/fjWFrldUb1Ksy1PqxfSoNL45jfG+I1ED5aczNxIneMo/FLL+OUoekCOHRR6rJxCov
	uymy2DimVXiaL4mHlTWmkeNfmQgO+9HhmMtWbJGjRU5RJjm30wFetma37rp7KfFpamiUscXW57M
	Fryj3B1oKxX8R45Iq4u3XVrNLYs1by1QzB0OZzntH7IKuD/ayyg1uBbk0ryI60D8ZT1EEVj+Fm/
	AL2ZOv4jNy6F5IfkayQ==
X-Received: by 2002:a53:ac82:0:b0:680:1799:488d with SMTP id 956f58d0204a3-680bd376717mr1383045d50.13.1797541115432;
        Thu, 17 Dec 2026 12:58:35 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa884969sm2307097d50.19.2026.12.17.12.58.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:34 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH] mm/damon/core: apply probe_hits_wsum filters to node_eligible_mem_bp
Date: Thu, 17 Dec 2026 12:58:33 -0800
Message-ID: <20261217205833.42732-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pfmnwmcm8xdmo797zj6pncrmmmif9w1y
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 675E9120005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797541116-32152
X-HE-Meta: U2FsdGVkX19gw1D5Qzs5XVB81Uq3NNJam05Kim8Iitp+ECJ3ye8A5ddy2BQRPPBPCx43Uuz4Fv9vlZCEvnaj9oXl3U6q5+c0X4psbOaTpbedbZfPyrFl6DtWz1JOmdyflHL+deiEcMhOxc7zXbbMOGmxHn5Y16Rduh+0EZUG+bTNazhVXoF33jmTj/OcIGs9rnHud/Rym7JKtdelpWEv1uYLwZdm35tU8FFa+orKbJr3UXo/HwbCUrWOZrsclOiq4ySWv0EQyP1a7K0oVFnVV04Qaf8Q3jJSkQcojh1fht/NO2l3bsfrj43NsMrRHK0bUjLvj3gZH5iQ7lDWXxpzmI0ikuVkMWrSPtGlkiHgyhfgL0vcD/jEjq2/32keYcfVdS1YrpEKdgHLUI+fLSqPPe97LgRLkRBSK5UYyKs3D1edj6YtM4eqYrQue3PLVQd6V67JVLW+LfAHvrYnGM2PUE8O1bvdT1uJ7w2QLbCmkVqkjyCEBG2wOVyJV6an7gptCJiYGbYQxargpfjB2ANvYt944EaXi/V5Ff0u0F7627R0uRoFczwUW7I0C490jiZebs7V/Z8U9tdO7UL4c/kaMQEZWTs8O3eAs2KoHQZLovfr6k0AExf2PXnoBCQkHheOWF3rlMuUJDv3ZuiIs2qqRm606oVD6gb8R4CW0P43ZDKWbrh3RLlHXgyTR2HzruX/W4+aqBxTbyxXmcZsnqfQr5JLo9O97o/sT/5qvMSaPp13G1ojnZfBqw5+viV3EleNTaso02oTu27kPMCtd00Zq7yioHKpsPdmuBsSjWng3zTaSZ/E8Kj6R6+gWIcDykR8SuQgpSVA/IpSFWgyOkUQcdrnpB1m1Spez4ypi/+fuP5cF8igDiKW3lGMt/TELvecjEZ5W8sG4aTV7omimnmDZSbQWxUMD0HREGjO6vatThA3OwvmtHeGxF1Kw0txNH5/UYXWSochG/Fxxw4iyaS
 Wax8WJXA
 H74CoIkvWwIEkVXaLbGeR2D5nILI3IsVlM4dNhtlcWSL9DCldJ7BKT/uQYmt6Cydutsw00E7HKwp0eTCGDvpHo9CY1poFtBFVjmrI7okB9Sj5mE/xwv7ZAQ1YRuiDftrK0PiutdOet7FNuEcjkZRI9gjVTbP3CPqSQ/hzk1fNm2Tt5j34pGGcO4np29NCf3iICUXgHpdA3N7kczPnFXx/HxGdr1TwX8WIVPDGT6WpLbzNsQ0Yk3UhvVVaB1+QUojgfJqWutBPrm5hqFChWfLxbkIJYqucCE10z5ikdzNJwKJQKpTxK1Y92W2lSqNAJ5PDGS/k8+wSWuPO53i9bi++pBYuIw0Z8al9MOykz3hojQj7rvtfkNss2z8FZb0Y8M/YmdiKhTFisD5GW2V8fJmV/OsdlxzHCaCI5pTu9gSmhV1OPdbAXVPVcLIOAcm8RJJOFY7GryhZz3meyJg+XJhnfnYsFqbi4Ng6t5eXaDGbfH7x+vwMLqJ6zmEWloOl3tn+sloheQjH1pYSQTYKIKbZOnn4G1RlSvIdQwCQtpfobL83vYiPFionnuC9DkBP0fzqMJ2lcUDbxockqImNVtEc+6tTUCAIez7QtnFSFCn6mSgC2CtgjzhRLeuzgauNpx3PsZF+dA8BKERhHjhM5GPqORjGy3LQgBOKRSn0QzPp1zqktjSOeroogSTsLbLxxCetTXIRGQ9qyXxShmkg4sen0G/Gwp+7YmjIjb5oEq95VsLZwT6L6LVd3ETmoyD5KWr2kXpZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

node_eligible_mem_bp currently tracks a scheme's access-pattern-eligible
memory ratio on a node, excluding core and operations filters.  When
probe weights are enabled, however, nr_accesses is not updated, so the
scheme's access pattern alone cannot distinguish hot regions from cold
ones; its probe_hits_wsum core filters take that role.  Without applying
those filters, node_eligible_mem_bp counts cold regions alongside hot
ones and cannot track hot-memory share per node.

Extend node_eligible_mem_bp to evaluate the scheme's probe_hits_wsum
core filters alongside damos_access_pattern_eligible() in
damos_calc_eligible_bytes().  Unrelated core filters (such as addr and
target) and operations filters remain excluded; when no probe_hits_wsum
filter matches, the result follows the last participating
probe_hits_wsum filter's default (or passes if none are configured).

Update the kernel-doc and design documentation for node_eligible_mem_bp
accordingly, and add a KUnit test covering default pass, ignored addr
and operations filters, and in-range vs. out-of-range probe_hits_wsum
filters.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 Documentation/mm/damon/design.rst |   4 +-
 include/linux/damon.h             |   6 +-
 mm/damon/core.c                   |  31 ++++++++-
 mm/damon/tests/core-kunit.h       | 103 ++++++++++++++++++++++++++++++
 4 files changed, 136 insertions(+), 8 deletions(-)

diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index 70baeef7ec91..4d6799f57c1f 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -774,8 +774,8 @@ auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
   (1/10,000).
 - ``inactive_mem_bp``: Inactive to active + inactive (LRU) memory size ratio in
   bp (1/10,000).
-- ``node_eligible_mem_bp``: Scheme target access pattern-eligible memory ratio
-  of a node in bp (1/10,000).
+- ``node_eligible_mem_bp``: Scheme target access pattern and
+  ``probe_hits_wsum``-eligible memory ratio of a node in bp (1/10,000).
 - ``hugepage_mem_bp``: Total huge page to total used memory ratio in bp
   (1/10,000).
 
diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99ae4a05ee05..9fb2a1f66af4 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -149,9 +149,9 @@ enum damos_action {
  * @DAMOS_QUOTA_NODE_MEMCG_FREE_BP:	MemFree ratio of a node for a cgroup.
  * @DAMOS_QUOTA_ACTIVE_MEM_BP:		Active to total LRU memory ratio.
  * @DAMOS_QUOTA_INACTIVE_MEM_BP:	Inactive to total LRU memory ratio.
- * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern-eligible memory
- *					ratio of a node in basis points
- *					(0-10000).
+ * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern and
+ *					probe_hits_wsum-eligible memory ratio
+ *					of a node in basis points (0-10000).
  * @DAMOS_QUOTA_HUGEPAGE_MEM_BP:	Huge page to total used memory ratio.
  */
 enum damos_quota_goal_metric {
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..66d55efb3445 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3211,6 +3211,28 @@ static phys_addr_t damon_phys_addr(unsigned long addr, unsigned long addr_unit)
 	return pa;
 }
 
+/* Evaluate only probe_hits_wsum core filters for node_eligible_mem_bp. */
+static bool damos_probe_filters_pass(struct damon_ctx *c,
+				     struct damon_target *t,
+				     struct damon_region *r, struct damos *s)
+{
+	struct damos_filter *filter;
+	bool pass = true;
+
+	damos_for_each_core_filter(filter, s) {
+		int err = 0;
+
+		if (filter->type != DAMOS_FILTER_TYPE_PROBE_HITS_WSUM)
+			continue;
+		if (damos_filter_match(c, t, r, filter, c->min_region_sz, &err))
+			return !err && filter->allow;
+		if (err)
+			return false;
+		pass = !filter->allow;
+	}
+	return pass;
+}
+
 /*
  * damos_calc_eligible_bytes() - Calculate raw eligible bytes per node.
  * @c:		The DAMON context.
@@ -3218,9 +3240,10 @@ static phys_addr_t damon_phys_addr(unsigned long addr, unsigned long addr_unit)
  * @nid:	The target NUMA node id.
  * @total:	Output for total eligible bytes across all nodes.
  *
- * Iterates through each folio in eligible regions to accurately determine
- * which node the memory resides on. Returns eligible bytes on the specified
- * node and sets *total to the sum across all nodes.
+ * A region is eligible if it matches the access pattern of @s and passes its
+ * probe_hits_wsum filters.  Iterates through each folio in eligible regions
+ * to accurately determine which node the memory resides on.  Returns eligible
+ * bytes on the specified node and sets *total to the sum across all nodes.
  *
  * Note: This function requires damon_get_folio() from ops-common.c, which is
  * only available when CONFIG_DAMON_PADDR is enabled. It also requires the
@@ -3240,6 +3263,8 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 
 			if (!damos_access_pattern_eligible(r, s, c))
 				continue;
+			if (!damos_probe_filters_pass(c, t, r, s))
+				continue;
 
 			/* Convert from core address units to physical bytes */
 			addr = damon_phys_addr(r->ar.start, c->addr_unit);
diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index e7cef4792923..777c2b5536e3 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2000,6 +2000,106 @@ static void damos_test_filter_out(struct kunit *test)
 	damos_free_filter(f);
 }
 
+#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
+static void damos_test_probe_filters_pass(struct kunit *test)
+{
+	struct damon_ctx *ctx;
+	struct damon_target *t;
+	struct damon_region *r;
+	struct damon_probe *p;
+	struct damos scheme = {};
+	struct damos_filter *addr_filter, *probe_filter, *ops_filter;
+	int err = -1;
+
+	ctx = damon_new_ctx();
+	if (!ctx)
+		kunit_skip(test, "ctx alloc fail");
+	ctx->attrs.sample_interval = 1;
+	ctx->attrs.aggr_interval = 10;
+
+	p = damon_new_probe();
+	if (!p) {
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "probe alloc fail");
+	}
+	p->weight = 2;
+	damon_add_probe(ctx, p);
+
+	t = damon_new_target();
+	if (!t) {
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "target alloc fail");
+	}
+	damon_add_target(ctx, t);
+
+	r = damon_new_region(PAGE_SIZE, PAGE_SIZE * 2);
+	if (!r) {
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "region alloc fail");
+	}
+	r->probe_hits[0] = 1;
+	damon_add_region(r, t);
+
+	INIT_LIST_HEAD(&scheme.core_filters);
+	INIT_LIST_HEAD(&scheme.ops_filters);
+
+	/* No probe filters installed: pass by default. */
+	KUNIT_EXPECT_TRUE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	/*
+	 * Non-probe core filters (e.g., addr) are ignored even when they match
+	 * and would reject the region.
+	 */
+	addr_filter = damos_new_filter(DAMOS_FILTER_TYPE_ADDR, true, false);
+	if (!addr_filter) {
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "addr filter alloc fail");
+	}
+	addr_filter->addr_range = (struct damon_addr_range){
+		.start = 0, .end = PAGE_SIZE * 4,
+	};
+	KUNIT_EXPECT_TRUE(test,
+			  damos_filter_match(ctx, t, r, addr_filter,
+					     ctx->min_region_sz, &err));
+	KUNIT_EXPECT_EQ(test, err, 0);
+	damos_add_filter(&scheme, addr_filter);
+	KUNIT_EXPECT_TRUE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	/* Out-of-range region (wsum=2) fails allow [5, 10] filter. */
+	probe_filter = damos_new_filter(DAMOS_FILTER_TYPE_PROBE_HITS_WSUM,
+					true, true);
+	if (!probe_filter) {
+		damos_destroy_filter(addr_filter);
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "probe filter alloc fail");
+	}
+	probe_filter->range_min = 5;
+	probe_filter->range_max = 10;
+	damos_add_filter(&scheme, probe_filter);
+	KUNIT_EXPECT_FALSE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	/* An unrelated ops filter must not admit the out-of-range region. */
+	ops_filter = damos_new_filter(DAMOS_FILTER_TYPE_ANON, true, true);
+	if (!ops_filter) {
+		damos_destroy_filter(probe_filter);
+		damos_destroy_filter(addr_filter);
+		damon_destroy_ctx(ctx);
+		kunit_skip(test, "ops filter alloc fail");
+	}
+	damos_add_filter(&scheme, ops_filter);
+	KUNIT_EXPECT_FALSE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	/* In-range region (wsum=6) passes allow [5, 10] filter. */
+	r->probe_hits[0] = 3;
+	KUNIT_EXPECT_TRUE(test, damos_probe_filters_pass(ctx, t, r, &scheme));
+
+	damos_destroy_filter(ops_filter);
+	damos_destroy_filter(probe_filter);
+	damos_destroy_filter(addr_filter);
+	damon_destroy_ctx(ctx);
+}
+#endif
+
 static unsigned long damos_test_apply_scheme_stub(struct damon_ctx *c,
 		struct damon_target *t, struct damon_region *r,
 		struct damos *s, unsigned long *sz_filter_passed)
@@ -2572,6 +2672,9 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damos_test_age_ms_filter_is_core),
 	KUNIT_CASE(damos_test_age_ms_filter_interval_changes),
 	KUNIT_CASE(damos_test_filter_out),
+#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
+	KUNIT_CASE(damos_test_probe_filters_pass),
+#endif
 	KUNIT_CASE(damos_test_apply_scheme_quota_sz),
 	KUNIT_CASE(damon_test_feed_loop_next_input),
 	KUNIT_CASE(damon_test_set_filters_default_reject),
-- 
2.54.0 (Apple Git-157)



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A997606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KesfLDb0
Received: by kanga.kvack.org (Postfix)
	id 5E2A56B05B8; Mon,  7 Dec 2026 23:30:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 592776B05B9; Mon,  7 Dec 2026 23:30:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 480F86B05BA; Mon,  7 Dec 2026 23:30:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 64AE16B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:30:34 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5388FC0B7E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:30:33 +0000 (UTC)
X-FDA: 85519539546.02.BD69095
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7BEE9C0003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:30:31 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=KesfLDb0;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796704231;
	b=pjeQ0PPs9gtiUDGW8BmekaayXkX9cFHewu/px8I3oaDy2pz1wyhhV35vL7NLZ0niq0Byyj
	kC/mQhoDNUYp1xd80PDVplozAVVu7J8Fn8bceOUsF6ZyM3l0xz5LhOWwyxsgka6bXa4QKD
	n+SNrXSsA81PTXYY00tjv7QwB1hKDNc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796704231;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=/+ygjdETKVRGBS63s+OawNkKWA8qb/vLDaSFLXsWdT4=;
	b=fAvw+yAkxfBXWSoCpGvqdYEh9pVfXZCFluqU5homnOPtS0xNQBHdxZKwoLuey5sqMGniWK
	D6OSS3ERjuDxpQgAgWY/ZONGgtE2qqDET6168LLirsFFi2mYjuIioqOWD7z9Gs7YGCj03w
	/Bxar5oy48R1tQI0lJ5IWhBF1fSYV7k=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=KesfLDb0;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4cd576f2aso30780437b3.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 20:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704230; x=1797309030; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/+ygjdETKVRGBS63s+OawNkKWA8qb/vLDaSFLXsWdT4=;
        b=KesfLDb04ISGyIphKb3Br3MATMXt/ycvYgoLMGldF5cQLWSENcOACWqyZ7BeOKhZXM
         N5k50kkpBtlUKDFW8SivjR8nJUVwX8fbvV31p34OvGYCBBEeyuutMPn1I71IKp1F9I5a
         FiR20oDniPr/WDYd8tm4MEijG/UawI/RSkKME=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704230; x=1797309030;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/+ygjdETKVRGBS63s+OawNkKWA8qb/vLDaSFLXsWdT4=;
        b=21nHiTnNiknqSkl4RysnZeGZxLqTZ84myLkf/6NAz4BBAofg6+9lQPuJAa51sHbFAl
         3QS+MjcrRzaGo6G5v7TozuNFMWeyfOHZfO2ldCS/bPh2NhNtKM70c8TMJvkBCSttbh5F
         9xzOx0Jsjy0YQifLjmabeNnG0EsbwoO6OLup7DWVz4xY903jS09GLZyB3NxfFw27X0Zz
         KLKueAJPRwpdPCnBf6k9VCDKZWr7z2q8rqJfh3M9VMV/n/OLhEpPkzwstal+EvDt5e4I
         PavqPuwD5eKazUjsu3Vg54lfOORhyY3Uy4nucx8CwnNfIbNnRRRCGf17u3JwLon3ZuD3
         B8bw==
X-Forwarded-Encrypted: i=1; AL+hErGxxhuTyOMP8oNStujmJ3FAx20RI39fLDq4y3R1J91jE4vUFGhj9bkayQ7XPdmU0vQ/L0NKPDZBvA==@kvack.org
X-Gm-Message-State: AB4q+uFpclUGN8PA3qAnXTY/nYcBGVEa/X4NdirNkls5IBKwkvTEwfjF
	DD7GLHKtUz2PqgtxaSw7tphinB3eW2Z4Evu5nYRpGrjREcQDzMIm5a2sg0RZERV19j8=
X-Gm-Gg: AZFdTZfGKxvJyXTTgjLvj0BxlT+iFLUbMdSzRGsRl+1m8mMAHLfUDhw/hFMFDY0nW92
	yOg/0hSkRKU7bafPBBk8xkU72OGxPIE+sWMCLTS7et/03cV7YEoeNnsHIuPByCDb7thalcEb65A
	mxmj1sDEdK3O6cJbIXEYWyGn/VERBM2PtERi/Uoeu+/nV2ul3sawlZ6rZ0lk6nrNOGBXABSyV8d
	ltmJoA1r/clZAoQADQpD8FbYUIxNRJ8rCTspGoIi0gkAmhEk7Pw135Nr9/7TSqw1Jw7VM8liEvX
	hauyzHaAKwyLIQ9OuVtLynjFcWuucJr60AP8UlkOlw9PkQnrbwLkD5yyOfxsi66+Xw0wj70cxK6
	3E7a9ifXzOKnUZ7pKzpPOML8XiuYiagC0yA2EQ+14lxACW2kwIsspRcqtARvS+FN8yFSHI14oDW
	5DZcv8MUBTzFnlgyqLz1R1+uuH18uo7Flq8MJFxTaE/qoj5iO8O7e4cTU7LPq9oF1B9eO7XVNB/
	Mxcmt2y6jbE9VzMt760Z0lVuPSNu0rSOwr/kTB2w51p9lddU5Jcpj/bxlbeBP6oSy1mgedUOG5K
	Dl6181TE8eXXanQWETygSrMwHlchX/Lums3cM17b1Jv+fbxI09SRUjPO6OBuGeu/SUaRrGNdBls
	cdi06yy/i+a0I6bF0qXVfMFO+x984h1NDFLieLOk1riAi0yanvaYLHnLkwfEac/yiepzBLICAc8
	5Af34EJG1RJlOmgqbuLAe2lx7aU+uoLNUijJr+cD1qkXHSldUnpvZJH+SHCEyOuViMTtTcg601r
	PXzBO5MYSvJMyeFjuHK6PBQu80k7djJ6k8EQlDL7iMb
X-Received: by 2002:a05:690c:9c06:b0:8b1:8738:bd32 with SMTP id 00721157ae682-8b659db0c96mr60974507b3.4.1796704230466;
        Mon, 07 Dec 2026 20:30:30 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d36a34sm54730667b3.11.2026.12.07.20.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:30:29 -0800 (PST)
Date: Mon, 07 Dec 2026 20:30:26 -0800
Message-ID: <6343f6e1254d75be39b27e612af5845b4a951ad5.1796704193.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm: page_alloc: support __GFP_ACCOUNT in the bulk allocator
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>,
    Vlastimil Babka <vbabka@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Brendan Jackman <brendan.jackman@linux.dev>,
    Zi Yan <ziy@nvidia.com>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    axboe@kernel.dk,
    urezki@gmail.com,
    willy@infradead.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7BEE9C0003
X-Stat-Signature: 3xuatmywxodneyh5tid6k7jjgsqy8gkg
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796704231-684433
X-HE-Meta: U2FsdGVkX18C9jWru4CSKTkvSSWJAamrj4f3E6wO16ocE74rMjOelIbO3J8MH9sd+Tyy/XxnD/3s+25lsXVqjELnyicg2M1+StvFTx7D4xHDNuELNQ0Qry8Agp7mTpzT9DrGqZVpTt75jbpkQ6OyJgutwRn+U42p7kJ/AGOmdpWWNngxvbTPwhgsJlTjkDMRvX5XzZS0s4FXVbZL3egu8OWwo9C+tkXS3pdOaE86JipyAf3LMUkTsBDnsF3toH+IeEhWF06SlCXQh1qa6/fKll9loso5ByNteR3lEb9QNMsk1yd+M8TO5qB2FcUa5lWfMyt0tCV/e/MKL2d8nZE+K/x/BxHWDPoFonJr777BOE0WWAavVltqq2JkEXH4kB3VTKAS1i2HX97VMrcv6iijdjOcJa/h4T5XuHsrtlRaHUVWHMnzVmqp+xOTVWXX3tUVjItOJPKpRWjSkhSJFQTeEuFpW6iYxGsmrQUFXjwPdZjc7eaz9IDjTw8LNFXG+YJFzPwyCJXkW9DR3lD+nyE+GtMcnxfW8kx/yLdATi9J4Ka1APHExEZGuXts3KWbp7oA8DesXe/mrFmXV+JrUTjTGRUAgjmiicPbDBjSVsHS4XWINVl7u9pG5i2o6PK/YugWSX789OmDO/BZtad2Tbd3C09fXML36LPidUBDakki16n5iB4KbD07EP74I4X39Adv77bXZ7q5F6MqUIzGEErG3OzeGyiYNb3bS+AkXrKOhFxB+Z+zG3tmXvIi+DLBVvaDm9JJGcahQnrLjmU+SNkdFTGmLlMANwwQKwu3ADPXQ/n81A9smS9jHpc9F81PzIeRwK/HU4jSsfnIatUkeFrzauIUp7Xh7rw4miKLOPH8NfyspdIi2FGlYLlkwg1hNObTOgDke2zaAQiDU6mrmWjl67YQiM1DdRwQAFU/SSP45MURgjERW0AVTa0VQ5Kxrs4+Ls/VVNKDOI7Lx3oJnvL
 zHexHYUJ
 BjaVfW3tF/M4wUcSQuFc4TQzf1Q+4teJwLL3S+7ZSeQRZI05GE3PgKloIg/V3WuQd0V/EsprqGWbfgh8D8xBqwdU6zrmeqFy+Y9uW+4xgAh1nEGLsT/FvmT+BHDKM3KXa+0CEqUW1WlHBkDYl4NL5gxagD2NieeXLF5D7LmKnZQZpgEVbmI5Bj3CScL+xexbuzn/CBGrqXz99DCb/aX9fUS6vT6MRGjta7GeUw07nw8fBSiCyyPylNdz9kZ/6ZBBZ05Tj47RCgwbCDTr8pjXhINOPI29g/WAGIdnlOOANU8NkVUmbLUe41Y/HL9BRkW1Py4Wi/Vsy//Jh19z9aFMzfdv/Qsr5qbLSF+kZzFAZuqi99JxuTxRP+RaULwAXmGkIlrJzFnBjFfTnofQhbQmiktgn1n/iKSYqpkbZQvuHxu7u6HLFnjwWtCTcwEnQqJ+glhwD09eORyntVLWCLEqLhTJAb5WvqLMVr2mdTutE8/25Ty5wj3tsD0FH+6C7JO3COnygwvBQsfErbQYuzLxOhbyZDBIRbHG9yOsGy+WWf8WEt41Qzw7OStFAwEt+/DLT6TysXw5HInMzm+3ho8wIOXU1+w5M9XKlVkJeeVZ95ZZYqsdYF3/AQ4AgMRJtmXFoGI+aedgWe5Qr2vrk8dYnJtvpNW1zqFI303jguJcrNv26JAvB5Po1/GvA+M2eRsG9fZmDKAM6CYarEvR1ZD46orzaqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I ran into this while looking at adding charging for copy_splice_read().
io_uring regions and the vfio migration drivers (mlx5 and virtio)
already pass __GFP_ACCOUNT to alloc_pages_bulk(), so there's some demand
for this beyond splice, it seems.

Let's allocate the batch as usual and charge it afterwards with one
obj_cgroup_charge().

The batch charge reclaims if it has to, but it doesn't retry, call the
OOM killer or force the charge. When it fails, the pages are charged one
at a time with the caller's gfp instead, as they are now, and those that
still can't be charged are freed. So a cgroup that is at its limit with
nothing to reclaim sees the same reclaim and OOM behaviour as before.

A couple of things worth noting:

1. Since the pages are allocated before they are charged, an accounted
   request gets at most 512 pages per call. That bounds what a caller
   can hold before its cgroup is charged for it. It also keeps callers
   that were held to one page per call from now dilly dallying under the
   pcp lock.
2. The pages to charge have to be next to each other in the array.

Here are numbers with gcc 16.2.1 on an i9-14900HX in a four level deep
cgroup. The splice rows have a test patch that makes copy_splice_read()
pass __GFP_ACCOUNT and top up a short batch one page at a time:

                                           before  after  not charged
    16 pages allocated and freed, ns/page     139     47           38
    splice through a 64K pipe, MiB/s        22267  26773        29488
    same in the root cgroup, MiB/s          24495  28995        29134

Signed-off-by: Chris Down <chris@chrisdown.name>
---
This is based on mm-new with "memcg: speed up memcg_kmem_charge_page()
and friends" [0] applied, and the numbers above were measured on it.
That series charges kmem pages through the objcg stock and lets the
stock hold whole pages.

[0]: https://lore.kernel.org/r/cover.1796670031.git.chris@chrisdown.name

 include/linux/memcontrol.h |  9 +++++++++
 mm/memcontrol.c            | 41 ++++++++++++++++++++++++++++++++++++++
 mm/page_alloc.c            | 28 ++++++++++++++++++++++----
 3 files changed, 74 insertions(+), 4 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 72a2a385b357..f9c6f5654f02 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1800,6 +1800,8 @@ static inline int shrinker_id(struct shrinker *shrinker)
 bool mem_cgroup_kmem_disabled(void);
 int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order);
 void __memcg_kmem_uncharge_page(struct page *page, int order);
+unsigned int __memcg_kmem_charge_bulk(struct page **pages,
+				      unsigned int nr_pages, gfp_t gfp);
 
 /*
  * The returned objcg pointer is safe to use without additional
@@ -1899,6 +1901,13 @@ static inline void __memcg_kmem_uncharge_page(struct page *page, int order)
 {
 }
 
+static inline unsigned int __memcg_kmem_charge_bulk(struct page **pages,
+						    unsigned int nr_pages,
+						    gfp_t gfp)
+{
+	return nr_pages;
+}
+
 static inline struct obj_cgroup *get_obj_cgroup_from_folio(const struct folio *folio)
 {
 	return NULL;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d47c1d98282e..de6be3856a28 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3375,6 +3375,47 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
 	obj_cgroup_put(objcg);
 }
 
+/**
+ * __memcg_kmem_charge_bulk: charge an array of order-0 kmem pages
+ * @pages: pages to charge
+ * @nr_pages: number of pages in @pages
+ * @gfp: reclaim mode
+ *
+ * Returns the number of pages that were charged, counted from the start of
+ * @pages. The caller has to free the rest.
+ */
+unsigned int __memcg_kmem_charge_bulk(struct page **pages,
+				      unsigned int nr_pages, gfp_t gfp)
+{
+	gfp_t batch_gfp = (gfp & ~(__GFP_NOFAIL | __GFP_HIGH)) | __GFP_NORETRY;
+	struct obj_cgroup *objcg;
+	unsigned int i;
+
+	objcg = current_obj_cgroup();
+	if (!objcg || obj_cgroup_is_root(objcg))
+		return nr_pages;
+
+	/* The objcg stock takes the number of bytes as an unsigned int */
+	if (nr_pages <= UINT_MAX >> PAGE_SHIFT &&
+	    !obj_cgroup_charge(objcg, batch_gfp, nr_pages << PAGE_SHIFT)) {
+		obj_cgroup_get_many(objcg, nr_pages);
+		for (i = 0; i < nr_pages; i++)
+			page_set_objcg(pages[i], objcg);
+		return nr_pages;
+	}
+
+	/*
+	 * Mimic the way retries, OOM kills, forced charges, etc work for single
+	 * pages
+	 */
+	for (i = 0; i < nr_pages; i++) {
+		if (__memcg_kmem_charge_page(pages[i], gfp, 0))
+			break;
+	}
+
+	return i;
+}
+
 static struct obj_stock_pcp *trylock_stock(void)
 {
 	if (local_trylock(&obj_stock.lock))
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..51108e1ce179 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5187,6 +5187,12 @@ static inline bool prepare_alloc_pages(gfp_t gfp_mask, unsigned int order,
 	return true;
 }
 
+/*
+ * A __GFP_ACCOUNT batch is allocated under the pcp lock and only charged once
+ * it is complete, so it can't be arbitrarily large.
+ */
+#define BULK_ACCOUNT_MAX_PAGES	512
+
 /*
  * __alloc_pages_bulk - Allocate a number of order-0 pages to an array
  * @gfp: GFP flags for the allocation
@@ -5222,6 +5228,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	unsigned int alloc_flags = ALLOC_WMARK_LOW;
 	unsigned int zonelist_iter_cookie;
 	int nr_populated = 0, nr_account = 0;
+	bool charge;
 
 	/*
 	 * Skip populated array elements to determine if any pages need
@@ -5238,10 +5245,6 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	if (unlikely(nr_pages - nr_populated == 0))
 		goto out;
 
-	/* Bulk allocator does not support memcg accounting. */
-	if (memcg_kmem_online() && (gfp & __GFP_ACCOUNT))
-		goto failed;
-
 	/* Use the single page allocator for one page. */
 	if (nr_pages - nr_populated == 1)
 		goto failed;
@@ -5261,6 +5264,10 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
 	gfp = current_gfp_context(gfp);
+	charge = memcg_kmem_online() && (gfp & __GFP_ACCOUNT);
+	if (charge)
+		nr_pages = nr_populated + min(nr_pages - nr_populated,
+					      BULK_ACCOUNT_MAX_PAGES);
 	zonelist_iter_cookie = zonelist_iter_sample();
 	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
@@ -5326,6 +5333,9 @@ retry_this_zone:
 
 		/* Skip existing pages */
 		if (page_array[nr_populated]) {
+			/* The pages to charge have to be next to each other */
+			if (charge && nr_account)
+				break;
 			nr_populated++;
 			continue;
 		}
@@ -5354,6 +5364,16 @@ retry_this_zone:
 	__count_zid_vm_events(PGALLOC, zone_idx(zone), nr_account);
 	zone_statistics(preferred_zone, zone, nr_account);
 
+	if (charge) {
+		struct page **batch = page_array + nr_populated - nr_account;
+		int nr_charged = __memcg_kmem_charge_bulk(batch, nr_account, gfp);
+
+		while (nr_account-- > nr_charged) {
+			__free_page(page_array[--nr_populated]);
+			page_array[nr_populated] = NULL;
+		}
+	}
+
 out:
 	return nr_populated;
 

base-commit: 322dd7b72d346339df1dbcb3fd48a9842b8fa2a0
prerequisite-patch-id: 213e8c8c84b6de5e90657657d822dff57955777c
prerequisite-patch-id: 1a0f825ce22d567d33d0ec09ede4d81455038425
prerequisite-patch-id: 477d03b4413a66ce16eeae204064778b78383469
prerequisite-patch-id: 8499e9bc1751ff73c8ca923289dee4dad4b0b89b
-- 
2.56.1



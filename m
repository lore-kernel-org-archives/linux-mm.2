Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7BC6606A681
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZjuO+O1j
Received: by kanga.kvack.org (Postfix)
	id BA97B6B05B0; Wed,  9 Dec 2026 12:25:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B81E36B05B1; Wed,  9 Dec 2026 12:25:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A96846B05B3; Wed,  9 Dec 2026 12:25:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 82FA16B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:25:43 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 185C91A04A3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:25:43 +0000 (UTC)
X-FDA: 85525121766.11.EA49EC2
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id 36195140006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:25:41 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ZjuO+O1j;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796837141;
	b=tpwt8/Xw60gz2LDbEEi6KvcNwAdUX9p9Vy1wRYDLV10+jT5kqeQrAnydtMFXPK1jDrabMg
	Ot6IqKiXBdm/lTO74dVQNZUhbyPTDxL8lLCVpxSuYCLOWebG76Z8kgJgjMWhXyeHh01kyh
	tlxsPFl0tXh1InCMme5Q8sWZdp1UPAM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796837141;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=kjYaUJ3b7yyUSdzItqFOB5w+VfFNOZn6bwPbeUmnKeI=;
	b=3WXiwJxAubn/dkrG/V48O7yFFerOi6nIBhsEzEx47e0lFio3/Ri/9/MSCXAIdEbD9MNyyS
	yZcjxp4MtX5ZXoJpWoWANqnRaFfwZ4nCObZ4qKFm2xHRGEkb44yqG4GHLstq1DMNcosma1
	1HezxkNPxXA+dTe4rqkAODWH41q5bKk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ZjuO+O1j;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b6fc6923f7so16217977b3.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796837140; x=1797441940; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjYaUJ3b7yyUSdzItqFOB5w+VfFNOZn6bwPbeUmnKeI=;
        b=ZjuO+O1jAhznZAqkHpa/7j5IPoklzMdqNhvANmyRLTBLFPPgw7OTZp5hngL5wAuJDC
         1ka4/Pe0DeEnTMzNqhE66n4ecYk67ibX9xmJqwDkJ2OD01mjgDjlSFUvz0tJNEWjpgqN
         F0vMMAB8JYja8NjEFcCmm7eH3MQLgo9gaAugs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837140; x=1797441940;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kjYaUJ3b7yyUSdzItqFOB5w+VfFNOZn6bwPbeUmnKeI=;
        b=YY0bG8kJHX/cdvfc+U8cMLGuAOiS7zEduWhhfIgm31d67z7HfMsM1E1e/RWFqI/kOL
         AP3GOnAdbWteiFZILzIMQfh7cHnFDFdoFumPi9WUnUlxIZpTUyJAy+gJwXucvgPxs3SJ
         1uE6sV1enqu6J1RWHTDUUOS9j1FzMJn8rbxqPJg0Nc6nm2ic79iDFYcc3dX7vDwDJ19/
         lJLLTbwujBF+je3V6tevI30Hy2EhisTg66cGIOr5rjHbnznllSgvf3XlXLn5tDosqjDH
         3lnCrCqq7nv1hwz4eTfc4msoQUHeDQzy21tGC2P2m/xSpy4BzcoC7TIAZoOw5zmwN+DH
         6dYQ==
X-Forwarded-Encrypted: i=1; AL+hErGg63R59t8V56UQV37KATV45uhuYK3EvO0jySQFYOviNL4kjMwTm4mKjX1wE6I0RMMZBlHfY1bD0A==@kvack.org
X-Gm-Message-State: APuU4Z+LGtqieFmh9ZR2MZbvA3/qM9eM/V1nNgTS4/8dL6EiU3Smo9r2
	TmOT2jE/93qaNaVNfjy4xHNvPDE1z1efPeN3AnCSSMIijoyE54Vqnkb9G8TT6Ffpbio=
X-Gm-Gg: AZFdTZcMCYTdT11iR58eU0y0aUJf4HiusdtNCKQ1lmd+q+cZxC/0yGgZXt1V1IuKTuG
	aRtUZRWjwOulQhEcUykqsFl4Ex2vOgawaf+mnbqBcSvL7vqiyLJpi6AJqhK7ERcFOfwt9VovwCs
	4IV/TVx1A40ND+ThaHc+e/d9+cLZJymGprPS5k0keioKiIU+u4ipzP/z3+FB79+/NSpteZDNTKk
	DlFcpbQbBqyhWh6cjIPjARju7nQSXELlwv2z+46+smq+XhD5lwI+2+Ir1fpP3CsyPIg0JNdGnn8
	NMTYeZvzSfEUI34PU27Orlidi9ZTIwq+cij29f5FRrNKGSiUir4ZiYzpUzJGVpg4L2uiJU1yZDO
	zSGBpnep/gN4TkXerOzmPZdHxKdmlkvRBGEcEKmo7lmecR+pmEPe/AoEj1nX5V9+53IyiAYoYjg
	zbQT6wACPm7pphUzMmm170oHM3iuiAusjzQhisi6iLLaY2HadPUs5XgilmIah6satnL6pm/fLyg
	+/ken7/UOVpkY02P+metuiB1Pl9VgBZ2KZVaMI4FHl9vNPeVWki7My4cZYLeSuHtvTN2MP0GmQa
	MJXpjL+HzDohNr+BgFckuJi2CZ4cVNGMuCHFjm6gK3VxaEK5WRnLfP48v3+7P4J0sibLEmnlSG9
	Av0YUXN8LuUzyTvFFdeXgXTm6pjFtMJzOKSEJJ/wdceE6KY3HituEVakq+sDXRgLeyUVvMk6xNt
	nRuIAXLqasVwHxxfBvZQLYZEsZwkcPl8M1aHxpR0p2wejtsr0nIK1ZRJuTphFi2iSyDWPA5x011
	2Eg29BoZ8DMrxnww+K3ZZEbxg5yadaZhGJejixh
X-Received: by 2002:a05:690c:4392:b0:8b4:bc98:aa51 with SMTP id 00721157ae682-8b735b46cd6mr12703667b3.45.1796837140105;
        Wed, 09 Dec 2026 09:25:40 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ed8b1sm12582297b3.38.2026.12.09.09.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:25:39 -0800 (PST)
Date: Wed, 09 Dec 2026 12:25:37 -0500
Message-ID: <90c77ebc66d42ed2f9a1a4991409db84bf27f838.1796837105.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2] mm: page_alloc: support __GFP_ACCOUNT in the bulk
 allocator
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 36195140006
X-Stat-Signature: djbsoecnd6uh97rhfntw6muim7n4uw7m
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796837141-140398
X-HE-Meta: U2FsdGVkX1+DjphOCkgYEoUTuWRAToeQPBfFbYG+BZ9DjRGVzZVuYG7XgUIjJB6IKaAfZV7nLOt4JhcfXFctrS2YpjGyoaGY3mwsoacZFYfSM1lInIZf1K+dAN382sxgqiZCrDnhUE1HTYVoOOeKgC7zBFSPXLeeztrmX6N9JDdPSSEAoe0eeqjDO8a66bn/ROJllDEtAGS8l9QxowI6ZtBzdt3XLGbzIx0NJeVyY+nGj5QIeXb5QU8mr4liBA9WLTorU5SX3p0JbBn3GjeIfberY70aA+1rZq2Wj7XyGxnU6MgUOJCQ3meXoGEin0COg4ZCuFC2dMMD8fxIscFCs0JfSWsSFYqJzzUKw+6eooTmbtlweKtq1DWrz1p+FuGB/GgaLpLGZwrXR+X+MfSf/LsjMTQB4zp2SBLc9NHR5Je4ODRy3hAb8jVUuV2GF2a/Ofkjzfg5wLa3vojnWJLOlxaPHi1wxEcCJderUQVfczoXbwiJr3kyX1gFB0+bVrZk+FRh76moEZ3/cfOb6IbtlKi6IPcrAHCNXad9kmvqSUkMsBVbIH/5glB6LSsGZr/UwxHdz1AVeGYktkGmMSbxf+LN30SoWV8/7QO5Vx09Sd/gDeLiIqGsd/EyJ2gpJR/KYAzcin7856zep85VEoiJaeL4HWJ4zI5o5WvNxIq+l7x9GVs5ia/YA7VJvRE1P3s+M2y9KvYO7MdT+gZDYje2HC7VWNJGAhpB44r+U8b3x2u1KBh+Nh+to6qPiQyQMlXTjTR4gUEqKOJlM0053w92r/ggGLmmzsM32RrHiQkqELscUWi8kw9MSUrW8JHEsc6LbK3h6666/CIvzvQbQ+z4fDjug8RCg9BuKR06gOrtZIQK8VWFg9TzH0DaGyz218EqBEtFkc07Tw4DdYLA1DFvZmUwCB5TulbQCv6SJBvUtmMKEq6v4zq/d43BeC+lh5Z4Vwf6PnDKxzVEC1JT4ND
 B5D4cgq+
 iQr+Z8R7z+38O9eDgoNMi5LjO1/F/3IX3sa+c/eZumbMJtJXCggpjPJIemztU3NOgTeRvJHnraU8uDdyz4JAv9qRT0O8URjJkt5fkoHytHrmb5k2nZYpgFMLuPTK99B9DLIajG3PD1ubnGZH0mFhP75Xstce7pS6l0eu3bsLQlOKSYEqnHqIq6F2W/OMZOrcalYjm8WsQ1+cxi3avea+CWv0SMR03G+q/0KHHicwZ2dA1gMeNJxhVKNeC3RAUaYWsrFxFWDoh3HRRFsGhx99464261DlCfdDP+iDoe19qX4wKUwcq7EM4Dz8dT+zfwAGLyOIZtW7fNbe1biC9sYpTlEJ1H46F7V5BC2Nj4gU+/C+QyZyh2BtjGBdFBkVL6uF8rCOD5YuHWMa1iHLOsQQQmgEWD/p8LJpwlHxfYVNj+5VP09oTz4AqM5Gf/KZU8YYhArd13dDaUfloGDv/y2S3raGcqvujpYgPOL3pRhwL/hLmYtIfByH9lZIh9RzZf3vox/QizSPra3Ny0sr46rP4Vv4jUpo7XUhbdT22d/JU3iASBDwde5DRgWb5dlGHbl+mngRmnl2OkR5bMliOBnUpHBjNK9CMg2FntfkGNR66B0Rp/IFpOc3EkO/kbApLqWuOJVFUu/V291R30htqHbpQASTg9yD3pnlXY44u/A9WT6GCUp3RpCwxerFu0c59kNIvUK40OPDSZXyz5gNdtTwIEN37+/o2rIBCROGNDeCCi85CMqHI5d4wO+dKdOMQEf7tnAj9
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

The batch charge reclaims if it has to (and may try once more after
draining the stocks), but it doesn't call the OOM killer or force the
charge. When it fails, the pages are charged one at a time with the
caller's gfp instead, as they are now. Those that still can't be charged
are freed.

So that is to say a cgroup that is at its limit with nothing to reclaim
sees the same OOM and throttling semantics as before.

A couple of things worth noting:

1. Since the pages are allocated before they are charged, an accounted
   request gets at most 2M of pages per call. That bounds what a caller
   can hold before its cgroup is charged for it. It also keeps callers
   that were held to one page per call from now dilly dallying under the
   pcp lock.
2. The pages to charge have to be next to each other in the array.

Here are numbers with gcc 16.2.1 on an i9-14900HX in a four level deep
cgroup. The splice rows have a test patch that makes copy_splice_read()
pass __GFP_ACCOUNT and top up a short batch one page at a time:

                                           before  after  not charged
    16 pages allocated and freed, ns/page     139     46           37
    splice through a 64K pipe, MiB/s        22408  27895        29520
    same in the root cgroup, MiB/s          24921  29589        29613

Signed-off-by: Chris Down <chris@chrisdown.name>
---
v2:

- Cap accounted requests at 2M instead of 512 pages (Sashiko)
- Fix what the changelog says about the batch charge retrying (Sashiko)
- Rebase onto v2 of the memcg series and measure again

v1 at https://lore.kernel.org/r/6343f6e1254d75be39b27e612af5845b4a951ad5.1796704193.git.chris@chrisdown.name

This is based on mm-new with v2 of "memcg: speed up
memcg_kmem_charge_page() and friends" [0] applied, and the numbers above
were measured on it. That series charges kmem pages through the objcg
stock and lets the stock hold whole pages.

[0]: https://lore.kernel.org/r/cover.1796765403.git.chris@chrisdown.name

 include/linux/memcontrol.h |  9 +++++++++
 mm/memcontrol.c            | 41 ++++++++++++++++++++++++++++++++++++++
 mm/page_alloc.c            | 28 ++++++++++++++++++++++----
 3 files changed, 74 insertions(+), 4 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index c0833d853da1..d818fbdb7776 100644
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
index 5b6e9138c2e6..e37e317c5995 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3385,6 +3385,47 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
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
index aa1ed599c7c6..1009dc4c502b 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5187,6 +5187,12 @@ static inline bool prepare_alloc_pages(gfp_t gfp_mask, unsigned int order,
 	return true;
 }
 
+/*
+ * A __GFP_ACCOUNT batch is allocated under the pcp lock and only charged once
+ * it is complete, so it can't be arbitrarily large.
+ */
+#define BULK_ACCOUNT_MAX_PAGES	(SZ_2M >> PAGE_SHIFT)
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
 

base-commit: 5de611897f30f5c33d3bc62b67a5c51c225917b4
prerequisite-patch-id: 213e8c8c84b6de5e90657657d822dff57955777c
prerequisite-patch-id: 1a0f825ce22d567d33d0ec09ede4d81455038425
prerequisite-patch-id: b79457852cd4d83ad0370eed3afdf388ec528387
prerequisite-patch-id: 8c6cc69c3aa5b9829abe2580a53c899af6690acb
-- 
2.56.1



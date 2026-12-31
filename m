Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9ADAC606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 10:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XZxv4SQD
Received: by kanga.kvack.org (Postfix)
	id 9BB606B05B2; Thu, 31 Dec 2026 05:51:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 991966B05B3; Thu, 31 Dec 2026 05:51:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 880746B05B4; Thu, 31 Dec 2026 05:51:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0580C6B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:51:34 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 666251A029A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:51:34 +0000 (UTC)
X-FDA: 85603962108.23.DAF9474
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf29.hostedemail.com (Postfix) with ESMTP id 09983120010
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:51:31 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=XZxv4SQD;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf29.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798714292;
	b=V1xlJR1ZqrV7bG1PnSmAT+MS0ohFhiTQ3J/wvaxmm8g9LfJlWFYM/CkZ6P+YQtoyYpzLkU
	Z36g9cD9F7gR6W48f/zWkcEeeqCioFeDJlwRNZLlEvEfEpBiqp9xlciJnCTWpty1E1KZGa
	kx3OqIuVDZ5kyb6VjAqY1BIRcLFduAI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798714292;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y09JbKvfMO9UPdVenUJB22n+aeeL4ge33yWMMRFJEiA=;
	b=Zpw4h8ErkJYaAGfCSAWeGg0QFJIvrxbC4Fuq99/cLu0BiU+k+YsoU/u2DK62mn+JSE7+am
	kSy42cPJPUnj86wSNhx+lp9Y+NdHVuWLlF84wOwFongNW6eTjeJ65ovDmqFvgG5B5kvj86
	PO3z/Vav6KjohJ6/lyv+hSibtaw6L4o=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=XZxv4SQD;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf29.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so4039530f8f.1
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798714290; x=1799319090; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y09JbKvfMO9UPdVenUJB22n+aeeL4ge33yWMMRFJEiA=;
        b=XZxv4SQDCpvTdOdKKPph+efdoentwpw/7umubbCf/l4OH6Dn32Vbv5+UkKQApaqm0L
         3Gbu6Rxx7VkrZAEmL7NdYtRXIhClxG6QJYy9M1kQU9kuu+yK/K5mld6sm//NNexT/1l3
         8nuMf9Ir67xJjsl2Q2bOJbvEFF/sbL4ZdXwzsaZ6wPyaxD+tvnXhmghVik/IgjVQLKSM
         MSRFoprVVKZtNhp5NF7qGS4YRbBV6aDjXQxzRi4hG8X2qjMCeUs/wW3hdbFQQv+NjLPR
         7Fi5e54df8SW5eBvmNhZKb1TcGUbxQaJ41AlOlfrmqnXEkKNPAvnagOtZLkoqcFfPgG/
         ZHNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714290; x=1799319090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y09JbKvfMO9UPdVenUJB22n+aeeL4ge33yWMMRFJEiA=;
        b=lkznRJSinvagu6jWwnkBl4A2xg32nq2OM7CjyQKVnn5vInZ9mizsK+IoDsBG4nqkOO
         JbMaEET2Ix69qc8bzP6q8UvtKAjP/4SXslgsxSwuSCO97InRkYfjv1WwsnVejQXkVur0
         ybp5xK1v96o9KoPBVkT0+BaC2Nw2BPfOvDvKRCX5GQ9dbh+MwHTn+kCywiPjaNQuTPZK
         iKyC4TGzoqYH2ifIbBulYFuROMx0kxs1FyN0iw43vGIdkZnMOA/N99uysyPZv65SBSot
         zxASdhg3JNR74J3/duj3PJYmnLvDobaVANh2Ylvl8Xgpu8T1IT4Vfr/OaHQo9qAr2wIz
         EXoQ==
X-Gm-Message-State: AB4q+uFRGwvjc8q/TMybPjbLEcza5s4QM44T39Yfy3ZZSG8VhT9iBxv5
	6gJKUEzu6pE/+tRX5cQTFPgmYdYfcrC2bK7SlIFUMhZ3wBXn7xX5kRkCGxcSDtoYhgJWZGxtE+I
	Gsp0Mvuc=
X-Gm-Gg: AZFdTZeF+yBViHSNIgs00rsafMTCDcgixtTh/dqnw/Vzw6QGUL+HX4u2zNcSCkKaWR4
	ROUEf9e1pWNBskNpJCO5ai7FZnJWyab1PuRZXTpXonybnRv12kQr7/wvGLbnofi+PzlUzvWBN4C
	liWgvv/m3SU2GBikXkSYMXBLAdnWfjIk5RtMDbNyykGgGApAKtbd8ZKIGYD4DnvzSgLEbb/3ksi
	+GUUvK0BLjY0A0gZVNjqfc+8w+PKZ9kfesWfydkzQR8xqrnexV0Pod+gnOMQl9h2UMEPmYsLzlP
	065KpStZkUc1J/TkpeWVAr/LR6PL865UObWZshj+INigkywI0HtbyuBCyezYjnCFmyuxCP+HFJ1
	IpQNRufZAL8MKwM6LmnWP7EeP71Z9pot8/nynDA/sE3YHEBfkjHavk4MYs9FBdjgc+H41Vt0Nem
	x2e5Uc4aWUDcGEjrRLQt63nOSNLEXNQHE0Wv/7UXtqlat5vGvjNyX4mMnIC7FPbs7F8En2FWE4v
	Yz2P/hXlf4HJjZOnH2nbuXYQbyWrn5h76g3wthVRJuzK85AgZzBeOIHPAtYX6xiQx7zgn7RQDK7
	3XDde4Fbyx4lytrjMN/CdW7H01OmCc4Pyc4OYGmoZCJJ6Jo43RaEXE++JSvzNA==
X-Received: by 2002:a05:6000:2011:b0:4e3:a4e:4370 with SMTP id ffacd0b85a97d-4f00deea025mr43971076f8f.34.1798714290449;
        Thu, 31 Dec 2026 02:51:30 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm74671273f8f.50.2026.12.31.02.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:51:30 -0800 (PST)
Date: Thu, 31 Dec 2026 11:51:28 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azYzsGozPa-4Mr_l@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <sashiko-outbox-293833@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-293833@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: nm9zayjbid1h1yuhrd9ueu3izahfcim9
X-Rspamd-Queue-Id: 09983120010
X-HE-Tag: 1798714291-671803
X-HE-Meta: U2FsdGVkX18lsk0bNwDy8H0vpqrLSjS62fpL2M8A8MQi7ifrp5po29kkdiesh6rZwJfEf4zU3jHMGwYUedScVxb7ixaAnCzqNksUViYqP++sWIFPazODfCZCld16woe/lksc0l+IeeC51zbFsl6wsgHVv2egcq4sfv7s2vc9asQLlnB71haN9FtAzZMQfzqqOPCAZTw1djA8RUCGBJq3n11IA8MXUYybcMtJrDXqPuuFWFtbCM9lvvA042RI+NoqBWSWNkujAu1f/YC47Ff+txU419WJuTT9VW+6/WMexJRCTEbbH1VI2LwiE4MP139mVIoAyyP4JQDVc1aIB4WtnYlbR4FXjsOy6tNzC+8lZGm6Z5UYY3v1c+CqvshmW9/adNd3NZ1LwhEo9zWoUza+VSmlr5ZCVjwpoaVUXNB9LT45drkhJAEpRWwj4UwWav078opakj4dheO8TTsLd45Y+NKW4LIYnjDKI0FHBmoLWjgPdDOAu5EosMRCAkh+sK+EI8ENKTPsEdWEPZ6WALSk/mwCtU60LBzEg7YO6ChbltuVFzE3LFoVaaL1a4tePyDUbXT4Ld5epI4E5t/0NKj/MDW/AHZLc1tR7SXisA039lSZRi5hQmsGKpdBeiIero5+Z7cqxx78K9Mkj0AXVXCwBw6vUfmPgEMv1N7XlOp3LHyKEwIvmza9iAI8tzBKn9R0M7miKGtmCS9rM2ym6nc81siU3z1Vb7boizVT7Q4g6z9DkJ+zRgs5zJkJ1t2zAZvZ8ndU9t7td57R/oLDEAtVZYYFNPRDsDevxLkYfn9szBKW2fFj063WtWaymmdiyDb7L9ZkCdtZLxhWKgzLpy01f6z1JUoGnSmXwL2hFZz7GZd9kUFGrWmbIB4Nzl/xPYsY7cVq5egeqHMuws1RvB7y8VRyAqVzYrESManzX2uV9Zejb14bHTmTlqtFD4D8VwztUEq+yw/RzvDzM+F/2uv
 5LxBCoyA
 kMQyx+zvdIvswjcd9EtLwyiZ2KLGRgkt/Szj+cGLqP0clXhJPwtdgZQR7LAaC5qccap12KB12HMR2GEaI2kc0muihrppOQ7JlswQwLYLLiGi6b3gSmqClicOLttODuQ5j0oUHubfDEgCvuSx/KGMxKC96lMttJQPvfnZmhFDRHEiScf1rCJT6oEyg6bSHId+zmxY37uzq73LOu98rz2G139uF8wXWM4Ed/IHTTh3oFSWk/KLSPYItBrPsw+S38sbfxH4BmDefpJ6fgdaygUwj+kk4597t/Mo5ycAcOL3I5FxxHTXbw7DA7vhxVKDTo6awe2agx+kQfkmN0v7IMroSnXHVZ3boTInl0vtxMn03xG3qB6zUN5GIVeZRMJOTCOHNnkQtzk1/sGHLyQYN6dLnmQXsfuUSRzHAMtBOISO781ehlBIk0n0WhcOVYeXM+MKzrKNEOvvr7gkELY84Q8YgXeoFUcBlsVhfRP6VB0yC0KTVCTZfOfw2adzUvyqpu8UqnnQB150qtB6GfkHsjUNXpXm815Ab/Hsd+GtIu2nGV9jOWQyj4/hxldJ4SP+Nkd0d8z/peZGfuKdMh/df7xOuyTAsKPezX7NfhR4URL3llLKBTQUj48NHeeuZOnTvJKM0QG2Sx3+qJrONXmdX9oq16OeO0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 31-12-26 10:00:02, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> The "Cc: stable" trailer is missing an email address, which
> scripts/checkpatch.pl rejects and automated stable pickup can miss.
> Should this be "Cc: stable@vger.kernel.org"?

Fixed

> > diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> > index 886ca2fe62106..a2703af7b71e8 100644
> > --- a/include/linux/memcontrol.h
> > +++ b/include/linux/memcontrol.h
> > @@ -360,7 +360,7 @@ struct mem_cgroup {
> >   * TODO: maybe necessary to use big numbers in big irons or dynamic based of the
> >   * workload.
> >   */
> > -#define MEMCG_CHARGE_BATCH 64U
> > +#define MEMCG_CHARGE_BATCH (SZ_256K >> PAGE_SHIFT)
> >  
> >  extern struct mem_cgroup *root_mem_cgroup;
> 
> [Severity: Medium]
> Can this leak offlined memcgs on CONFIG_PAGE_SIZE_256KB kernels?

Is this a real thing?
Hmm
arch/hexagon/Kconfig:   select HAVE_PAGE_SIZE_256KB
arch/powerpc/Kconfig:   select HAVE_PAGE_SIZE_256KB

> With PAGE_SHIFT == 18, MEMCG_CHARGE_BATCH becomes 1 and MEMCG_STOCK_LOW
> (MEMCG_CHARGE_BATCH / 2) truncates to 0.  On a second 1-page uncharge for
> the same non-root memcg on the same CPU, refill_stock() sees
> stock_pages > MEMCG_STOCK_HIGH and writes 0 to stock->nr_pages[i].
> 
> It then uncharges the pages without clearing stock->cached[i] or calling
> css_put(&memcg->css).  When that memcg is offlined,
> mem_cgroup_css_offline() -> drain_all_stock() checks
> is_memcg_drain_needed(), which skips slots with stock->nr_pages[i] == 0.
> 
> The dead memcg CSS reference then stays pinned indefinitely until other
> memcgs evict the slot or the CPU goes offline.

yes, all correct. I will fold the following in
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 56bfb621034a..e9e9bef6520c 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2327,6 +2327,17 @@ static void refill_stock(struct mem_cgroup *memcg, unsigned int nr_pages)
 		if (unlikely(stock_pages > MEMCG_STOCK_HIGH)) {
 			WRITE_ONCE(stock->nr_pages[i], MEMCG_STOCK_LOW);
 			stock_pages -= MEMCG_STOCK_LOW;
+
+			/*
+			 * Odd page size configurations when MEMCG_STOCK_LOW
+			 * is 0 need to clean up the slot to not leak the slot
+			 * memcg ref. count. This should be compiled out by
+			 * default
+			 */
+			if (MEMCG_STOCK_LOW == 0) {
+				css_put(&cached->css);
+				WRITE_ONCE(stock->cached[i], NULL);
+			}
 		} else {
 			WRITE_ONCE(stock->nr_pages[i], stock_pages);
 			stock_pages = 0;
 
> [Severity: Medium]
> Will reducing MEMCG_CHARGE_BATCH to 4 pages on 64KB kernels cause an
> atomic contention regression on many-CPU systems?
> 
> On 64KB kernels, per-page workloads such as socket accounting
> (mem_cgroup_sk_charge() via sk_mem_pages(), which rounds small buffers to
> 1 page) hit hierarchical page_counter_try_charge() atomics up to 16x more
> often and trim refill_stock() down to 2 every 3 uncharges.

Yes, this is a price to pay for a smaller caching. Long run we will need
to make this more dynamic and adaptive to the workload.
 
> Commit 1813e51eece0 ("memcg: increase MEMCG_CHARGE_BATCH to 64") already
> measured a 38.5% netperf throughput drop on 72 CPUs just going from 64 to
> 32.
> 
> Folios larger than 256KB on 64KB pages also bypass consume_stock() and
> refill_stock() unconditionally, and on 256KB kernels (batch of 1)
> try_charge_memcg() never prefetches stock at all.
> 
> [Severity: Medium]
> Should the rstat update-count thresholds in memcg_rstat_updated() and
> memcg_vmstats_needs_flush() be decoupled from MEMCG_CHARGE_BATCH?

Maybe yes, but that should happen outside of this simple fix IMHO and
with some solid data to back that additional complexity.
 
> [Severity: Low]
> Should the userspace MEMCG_CHARGE_BATCH mirror in
> tools/testing/selftests/cgroup/lib/include/cgroup_util.h be updated to
> match?

Yes, it should. Is the following sufficient? I do not see a consistent
use of PAGE_SIZE in selftests

diff --git a/tools/testing/selftests/cgroup/lib/include/cgroup_util.h b/tools/testing/selftests/cgroup/lib/include/cgroup_util.h
index 5307f3bf32a0..5248f9dda8bb 100644
--- a/tools/testing/selftests/cgroup/lib/include/cgroup_util.h
+++ b/tools/testing/selftests/cgroup/lib/include/cgroup_util.h
@@ -22,7 +22,7 @@
 #define DEFAULT_WAIT_INTERVAL_US (100 * 1000) /* 100 ms */
 
 /* from include/linux/memcontrol.h, which userspace cannot include */
-#define MEMCG_CHARGE_BATCH	64
+#define MEMCG_CHARGE_BATCH ((256 * 1024U) >> PAGE_SHIFT)
 
 /*
  * Checks if two given values differ by less than err% of their sum.
-- 
Michal Hocko
SUSE Labs


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BE46606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BfCqRwBg
Received: by kanga.kvack.org (Postfix)
	id 72AAE6B05B5; Thu, 17 Dec 2026 08:52:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DB356B05BF; Thu, 17 Dec 2026 08:52:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C9F06B05C0; Thu, 17 Dec 2026 08:52:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E86566B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:52:51 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 70421C02CB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:52:51 +0000 (UTC)
X-FDA: 85553615742.28.FE442CE
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by imf12.hostedemail.com (Postfix) with ESMTP id B175640009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:52:49 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BfCqRwBg;
	spf=pass (imf12.hostedemail.com: domain of 3L-kjawkKCPAlSjmfkSZmYggYdW.Ugedafmp-eecnSUc.gjY@flex--tarunsahu.bounces.google.com designates 209.85.208.71 as permitted sender) smtp.mailfrom=3L-kjawkKCPAlSjmfkSZmYggYdW.Ugedafmp-eecnSUc.gjY@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515569;
	b=dcc6BgWhy5+wi+VekmJGQNxvrh7ylOQtPyBehelrAVV9lpMAV6FvUxV/1dd2s26m0G/W99
	/14b5neIkkTO9fnLYywfDVBeSvlLbhV6lqQxbmkcIf98L1K7QEnxqge6SK7colMC1XBfbt
	U8PB+dVQU0oGd9EYXt42tKu+phDP+Uk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515569;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7k4/ZnoUJO2xDlrmhPZNlGu2o6Q/T03oMYx4HekHjSg=;
	b=osG5wQvPE+xVE4jJNs//PNQmDaNflUfeqJ5G79VBkQDc/nBLFMseF2OKH8iGJAdeVfvbLK
	d1JwNHIzAT//cScvrDjrEhCxGKRCOaCOXKg7c3Deg2AJpU4y84zklxOaecD2Zd6srBXjZ+
	4Ep7jc40DQ5ivNEVSgzu69hmQCgWn4E=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BfCqRwBg;
	spf=pass (imf12.hostedemail.com: domain of 3L-kjawkKCPAlSjmfkSZmYggYdW.Ugedafmp-eecnSUc.gjY@flex--tarunsahu.bounces.google.com designates 209.85.208.71 as permitted sender) smtp.mailfrom=3L-kjawkKCPAlSjmfkSZmYggYdW.Ugedafmp-eecnSUc.gjY@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bc4889feefso669354a12.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797515568; x=1798120368; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7k4/ZnoUJO2xDlrmhPZNlGu2o6Q/T03oMYx4HekHjSg=;
        b=BfCqRwBgevcx5Q2ugXMrwiKEkw3JWOSQHQzGyru2TvILRs2aqeaRLak+02TwaQXYCr
         fbvB0ZGpPGObUlt26mi74nV74kbIaLJGbL7JWKfPU8P6wI94Y593F3oDgkmz8ZP1ib4s
         H35zTQu3F6em3STagobqZ6HjWIn+zRXCH/dIa2TZ0d1lnrrqJTZqmWOAROq02nlhcVrG
         PY3oqgWYBGHzG2cu4SS9+2o7bzMT512ohBCm49jugsN8fiydCrrp710UrObjBRee8j52
         wlYnt/q3oqETViZ8Txg+WURvQ/5TfvtNwoWcM6QLL+/Bmzm5ZuMyIIXL+3m7oaAXS8DF
         ZACg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515568; x=1798120368;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7k4/ZnoUJO2xDlrmhPZNlGu2o6Q/T03oMYx4HekHjSg=;
        b=KPrLcdqHJfgl+TDUJo80ID779LrI4adFgjV4q03dhWRhdAVgNfsBA7QT56ktGPvxln
         sQHtCUGifEHdeXTS7DgzeEOuD95UCOvSczuc+iXvR1pLVYMGGVPpUhYPKy1vpTZAndDl
         qSA+rHf1TK+V1qyhhYl70gilMRROh7eGpYRt6XaDOCpiQpmERiWLFirxkSzmVNw8AtSE
         vbMSTuo6IRnQlrURqipwf4BZOmOrlhYJ23OBfjqZljgJQVVQbVrdWKPN+1JZt2aG+r67
         uF0FqumLhhUqv0f4VVVGriw1xKNONv6eiICfwxXukd+/0ObheLYWD67Yr5AZj3IvrqON
         gJ2g==
X-Forwarded-Encrypted: i=1; AL+hErHYOtsplE/o/t8WvHgE4JVhYUlg55TPEQRysoXGHCGhdx6BN4CuoGwyOy5r2AJ4hiuLdWnpMDX1Vw==@kvack.org
X-Gm-Message-State: AB4q+uG6eYjsN+Vyx1D5UVx3NqydX96MTSbI3Ml+fgIbjclg414L9/Nw
	8TB0GC0euvTQQsIWvKxHpsyKOTiF8sydGOxWankbO1jbwf/Fx0uEc/W+VgihxA0tk0g6ZdshwUl
	9Na1f6o71A1HLp7DODw==
X-Received: from edcqb14-n1.prod.google.com ([2002:a05:6402:c4ce:10b0:6bd:6f34:6fbd])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1d4a:b0:6bd:2ed4:d0fd with SMTP id 4fb4d7f45d1cf-6cb3576c7dcmr1181398a12.26.1797515567284;
 Thu, 17 Dec 2026 05:52:47 -0800 (PST)
Date: Thu, 17 Dec 2026 13:52:46 +0000
In-Reply-To: <f92620d2-8349-43e1-a1e5-8f5dd2a04ca4@redhat.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210074617.442306-1-tarunsahu@google.com> <f92620d2-8349-43e1-a1e5-8f5dd2a04ca4@redhat.com>
Message-ID: <9huzjyl8t3o1.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating
 folios out of CMA
From: tarunsahu@google.com
To: Mukesh Pilaniya <mpilaniy@redhat.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B175640009
X-Rspam-User:
X-Stat-Signature: f7yofffaz7gpkwadxstjssr848z9qcri
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797515569-643834
X-HE-Meta: U2FsdGVkX18U86BQAlfxtSi+gNBn2giinVOUlNcFqtv9KreyhwwMAIGSxSuZ1epEeKqhYoXI8JCuk3rN2trkYSEuq5Bu5aJDZARD1gJirahhPs3NXbbq91QQLmxPzX+55tNTXmpJ4Y6NV4XyIMe1iFJhceBmWjulwpc+9sh90VXJwrXss5UzIce40Q2n9vUis6bX3qwPLosyJy8k7BY8Aer65qK8eCLestM75t36K2DB0RHrlb1r5hT88SmftcX24jf1OY5hgY3GguMWMQxdpOAUnDJiqj+oeEeBZOJQZeLusm1XHTJ685EU2BEqAK98mqq9gqDmvggE5H1ZWdrVaMJlCwjJZPi/LWSgKsqCfoD8iE07Dfh4FOSKbzpehrnTnQHZJ16DtzlRRXiAENe50gFR4kj2ZOMyvaEQnlFpTBFcbm/UcB8LMiSURDUxrumAuKGjkZdzgc33OO1J7LECdreeA45NKc5x2Nw2R1pH7/KWJCZX+20kp+dags3DqT4hqY8hm+SW2kvI9m9nIFXQpDUs806IrzSAGvELgnHbwv3YDWhzxemX42wzGVwE0yjMxqcouO9uqazF2vJjUpRfWHoFhFhj17g3u3vGojs/++JapAR98Y0ROf3DQLiHMoo2iYd4vHYWKQCyswQ3Ktv/6EapE2V+XJUwxFLLl05rgAIzlKBtjlizoSscVaj7cNVksYyUwEBP4deXf9HTW/7yn6VicARyBG728LpCkOB+HRjDLsY1r1wXGhgn2ct9xy6jhTsw0TNXigqQvSlOYfk2OaoB9K/UNYo+jWQzXuaeYifAwbMq3EG8PUVI3krCt6XO5l9526bh4NyLbHMlRy/eORvjNNDQh3YQ31IHPgeTaL5uRPNhxcv9pB3P3wEBU6O2zL3o42rKUfE9PZBOG4DlrmAYNb6C8N9TaF6k4hew3p8QuqH/XlHjdYot9Vf5N8cwY8etIZYt4HjAp3yYM3U
 gcvmpqdU
 x+9inyD0rnTUw1G5rrt/JJKHdrCDf4ksGFGpZCRJoVzjlhlQqYbVdEyZKlXbb6pDMiAeRsyWcTGHS1oU4sX9FCvXPjG8tyghlxGM+aafpIS734gUNgk8o66LAlwL3rgA+1ACF/W/Bzd52vNRv8nOHa7SD5LKbbbH3S//N72XnHDt65QSyB9SG3yf00StfJoaA1bBrgvfMSTGrbVQ97CKG5vIfCsVAvBm/b+Cpt+s6lTH6F4AHTwnMdWiN3VBHsCmiNMufr8TG9E0+OfnpibgH4G8WZAB8m1FN1AOFIZFl1n4na7e5wqNmhh5nGO7m54eUi1DwaPdOf6Agph7xlxd5GbyQ2kAuBv8nZvCW669gaeXbD2fRXypjsvJ4JuHi65vB5sE9s7Q1yYBbiY/oFZaFxRQgKAd+1mfkSzUl6KycYKulNc+o1zbfCTnmwT64fGhfHTcKXEgLY1W1wOEj8lwANymJ0RdYsXF7aWfXM2ey3ig6Mzg4WYJ+LoEAvuJB1mcGZXtVc8VQHxsZ4ikechv0OtJTA1vY+iFT7RdnQVakmGtGWTAieix5cndQb0W3++0EMd+sJyIi2vBUV/zThPRr4AHrQB/CigfOLr65dxxEm5vwFez3X5lY4ICPINudhU/hGCpJyBXNw7RZdnfPbvhnybmSu3X6xPu9li2cxk0Ld0G0rB4TfT6+9GFn5jdVMx6Pa8kBjzxrgiaVCMctFomMKOAyPg5zfe26HTPCtZv88x6JloqeqLdpNBzJmN4boWxmTyMDHv/F71lve5rCDhhkUdYRIUQshB83FcUsT8KKcDECABAuOka6WhFbc5GSc+oWIuustCFmZpsjhfhh1NrFJlN2hw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mukesh Pilaniya <mpilaniy@redhat.com> writes:

> Hi Tarun,
>
> I read the patch against linux-next; I did not run it.  The flag looks
> right for the migration target, but the comment and changelog promise a
> bit more than the patch does.
>
> On 10/12/26 1:16 pm, Tarun Sahu wrote:
>> memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
>> and MIGRATE_CMA (including KHO bootmem) before preservation using
>> GFP_USER | __GFP_NOWARN.
>> 
>> Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
>> migration target allocation (including order-0 folios produced after
>> splitting a large folio) can enter __alloc_pages_may_oom() and invoke
>> the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
>> left.
>> 
>> Preservation is a recoverable control-plane operation. If non-CMA memory
>> cannot be freed through direct reclaim and compaction, failing
>> preservation with -ENOMEM allows userspace to handle the failure
>> gracefully instead of killing unrelated tasks.
> I think that is true for the migration target, not for preservation as
> a whole.  memfd_luo_get_folio() fills every hole with an order-0
> shmem_get_folio(..., SGP_CACHE) allocation; under PF_MEMALLOC_PIN it is
> GFP_HIGHUSER with direct reclaim and no __GFP_RETRY_MAYFAIL, so both
> OOM paths are still reachable.
>
> The vmalloc array/realloc and the KHO metadata allocations are
> GFP_KERNEL and OOM-eligible too.  If OOM picks the caller there,
> .preserve() never returns and a memfd that another task still has open
> stays frozen (SHMEM_F_MAPPING_FROZEN).  Could the changelog be narrowed
> to the migration target, or the other sites covered too?  Skipping holes
> with SGP_NOALLOC would also remove the biggest source.

Good point. I will narrow the commit message to specifically cover the
migration target allocation in memfd_luo_migrate_folio() rather than
preservation as a whole.

Regarding hole-filling during preservation: rather than changing
existing sparse-memfd preservation behavior with SGP_NOALLOC, I agree it
would be better if hole allocations in memfd_luo_get_folio() also fail
with -ENOMEM instead of invoking the OOM killer when no memory is
available. Since memfd_luo.c already uses internal shmem helpers
via mm/internal.h, we could expose shmem_get_folio_gfp() internally
and pass __GFP_RETRY_MAYFAIL, e.g.:

diff --git a/mm/internal.h b/mm/internal.h
index ...
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1463,6 +1463,9 @@ int shmem_add_to_page_cache(struct folio *folio,
 			    pgoff_t index, void *expected, gfp_t gfp);
 int shmem_inode_acct_blocks(struct inode *inode, long pages);
 bool shmem_recalc_inode(struct inode *inode, long alloced, long swapped);
+int shmem_get_folio_gfp(struct inode *inode, pgoff_t index, loff_t write_end,
+			struct folio **foliop, enum sgp_type sgp, gfp_t gfp,
+			struct vm_fault *vmf, vm_fault_t *fault_type);

diff --git a/mm/shmem.c b/mm/shmem.c
index ...
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2689,9 +2689,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
  *
  * vmf and fault_type are only supplied by shmem_fault: otherwise they are NULL.
  */
-static int shmem_get_folio_gfp(struct inode *inode, pgoff_t index,
-		loff_t write_end, struct folio **foliop, enum sgp_type sgp,
-		gfp_t gfp, struct vm_fault *vmf, vm_fault_t *fault_type)
+int shmem_get_folio_gfp(struct inode *inode, pgoff_t index, loff_t write_end,
+			struct folio **foliop, enum sgp_type sgp, gfp_t gfp,
+			struct vm_fault *vmf, vm_fault_t *fault_type)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index ...
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -173,11 +173,13 @@ static int memfd_luo_migrate_folio(struct folio *folio)
 static int memfd_luo_get_folio(struct inode *inode, pgoff_t index,
 			       struct folio **foliop)
 {
+	gfp_t gfp = mapping_gfp_mask(inode->i_mapping) | __GFP_RETRY_MAYFAIL;
 	int err, retries = 0;
 	struct folio *folio;
 
 	for (;;) {
-		err = shmem_get_folio(inode, index, 0, &folio, SGP_CACHE);
+		err = shmem_get_folio_gfp(inode, index, 0, &folio, SGP_CACHE,
+					  gfp, NULL, NULL);
 		if (err)
 			return err;

>
> FWIW, migrate_longterm_unpinnable_folios() in mm/gup.c uses the same
> mask, and before that commit memfd_luo went through memfd_pin_folios(),
> so this was OOM-eligible before the Fixes commit too.

I will remove the Fixes tag, Agree, It does not make sense.

>> 
>> Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
>> full direct reclaim, compaction, and retries, but skips the OOM killer
>> and returns -ENOMEM to the caller.
> -ENOMEM is right, since migrate_pages() failing does return it. But the
> comment makes reclaim sound more complete than it is;
> __GFP_RETRY_MAYFAIL just retries while reclaim is making progress.
>
Okay I will reword it. I am just trying to say

"__GFP_RETRY_MAYFAIL retries direct reclaim and compaction while
progress is made, then fails with -ENOMEM when MAX retries are done with
no progress instead of invoking the OOM killer."

So will also add it in inline msg.

>> 
>> Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
>> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
>> ---
>>  mm/memfd_luo.c | 8 ++++++--
>>  1 file changed, 6 insertions(+), 2 deletions(-)
>> 
>> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
>> index b8b995f65e8c..91aa938299b8 100644
>> --- a/mm/memfd_luo.c
>> +++ b/mm/memfd_luo.c
>> @@ -138,8 +138,12 @@ static int memfd_luo_migrate_folio(struct folio *folio)
>>  {
>>  	struct migration_target_control mtc = {
>>  		.nid = NUMA_NO_NODE,
>> -		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
>> -		.gfp_mask = GFP_USER | __GFP_NOWARN,
>> +		/*
>> +		 * Not movable, so the target is neither in ZONE_MOVABLE nor
>> +		 * CMA. Exhaust reclaim and compaction, but fail with -ENOMEM
>> +		 * instead of invoking the OOM killer.
>> +		 */
>> +		.gfp_mask = GFP_USER | __GFP_NOWARN | __GFP_RETRY_MAYFAIL,
> For an order-0 source this holds.  For a large one,
> alloc_migration_target() swaps in GFP_TRANSHUGE, which carries
> __GFP_MOVABLE; the target stays out of ZONE_MOVABLE/CMA only because the
> memalloc_pin_save() scope in memfd_luo_preserve_folios() strips it.
> Could the comment say so?  The OOM part still holds
> (__GFP_RETRY_MAYFAIL is not in __GFP_RECLAIM), and moving the pin scope
> here would be worse: the hole allocations before it need the same scope.

Good catch. I will update the comment to note that for large folios
alloc_migration_target() ORs in GFP_TRANSHUGE (which includes
__GFP_MOVABLE), and the caller's memalloc_pin_save() scope is what keeps
the target out of ZONE_MOVABLE and CMA.

~Tarun

>>  		.reason = MR_LONGTERM_PIN,
>>  	};
>>  	LIST_HEAD(source);
>
> -- 
> Regards,
> Mukesh Pilaniya


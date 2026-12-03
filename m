Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39BDC606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F+sTDkjy
Received: by kanga.kvack.org (Postfix)
	id 5CB8C6B05F2; Thu,  3 Dec 2026 13:20:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A35C6B05F3; Thu,  3 Dec 2026 13:20:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 491CD6B05F4; Thu,  3 Dec 2026 13:20:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C57396B05F2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:19:59 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4B1461207EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:19:59 +0000 (UTC)
X-FDA: 85503485718.25.E533A2E
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id 396E616000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:19:57 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F+sTDkjy;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of fvdl@google.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=fvdl@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796321997;
	b=KWPrinGT0xQhq7vxc1hdPxtjGTrXm7FdPWuF3XrGFrLwKZpP63XW2+PRPvmDjiDhaiZRaB
	2TPtprnlscTv7Z5dU9nG3o1wBOfmNeTFHG/cpFkTOLApjO/dr0ZP8DKZy34hA4rrJWZpeC
	gH8CwI1LXNp1dv8KWgJTI5B6NhQ9aCM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321997;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AILquAknE50Q9w2XC4wKnGVVS8Ugy7fvQTwwhaTD/EA=;
	b=pvOeqgBYGHWOAixcJ2qvAfH1t0FDG6q2BQoRH15BxPzZsnsIw8foVugdrwFUi2OZoZzLE6
	UNU+peKGIgJjOhgWUo7aG0QN2MiGkyMh2cvTF6fjQyVQyR6Wa9Lu57DEc1j2pBkJHE8Dlo
	nE4xdQsM7mZnGAS/8I+SI8OQMUMu7Js=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F+sTDkjy;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of fvdl@google.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=fvdl@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55c7445cf85so4411cf.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 10:19:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321996; cv=none;
        d=google.com; s=arc-20260327;
        b=Q3vcdXA/3uDzbwm3sAXSeB1VrWDrfkxGpmm3xoG4j6lt+3+xk30uqMAxGE5ZYdgIHB
         HTBdAz2YV+wmkJvayWd1EcWdzVdWtNKiIKznyjTCotyGvSGKSlcv+dgMT10fpCCfqt8S
         MDR/IaQeHoFJbhxs4TL+ZOIw6Hef04X5NDuv6csh91YF+QeX555VoZAtkOrq/VnuXkC7
         au0Zb0AqPlbWaUp9+HllV3Wkgynew8PFRJy/sCSmxTqTk5noyQai/tPEK0HvLMEPeLnl
         YatgxVkOyRBNmxD/IJ/4mir7SSk2MizdsMr8AjGv24Y40ik1qCtx1NDaSMMxNSyh5/7S
         abIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AILquAknE50Q9w2XC4wKnGVVS8Ugy7fvQTwwhaTD/EA=;
        fh=R6HzkS4D0FmStoP55InlFjQLzjLfM0MuPQcs52lugqU=;
        b=L+XmAl1sfEtkHb44Dcs3SvwIQI9UpuoUsJ+Rb7PMk5Hkag3U8eqKn+UyE61ZoZj7l6
         aI5jNe+w3n+U/yY0oCYhYKsJrn/UnoxkNid0fWOoLaa9yxqKF/8A/cMPFquhSH0Bh/JC
         KtcSSKyFP3H90DHNwAOLYvhuQvof5f2F17/EperPNtkhqAxTJnFVp506wHfOrwhMEtpb
         fuAeD4vY6bcEDgXFNCLn/Zh/JCV069M520AcMDAMEANvbfxmfLYcX9uKVU+o5GycTyfk
         rLeV5Cr++EJOiUuEs7rtXiN7IjcOT+/6oGiw2lYXcxG7LQpZXx2Q93ZpNv3Cs+GnQcLt
         dSqw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796321996; x=1796926796; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AILquAknE50Q9w2XC4wKnGVVS8Ugy7fvQTwwhaTD/EA=;
        b=F+sTDkjyaPapyPJsXHn2B513BCs2NCOL9stKsrT+xcnHTO5+3LmFfvU+pg8DiGuuGN
         D4vSYIVdc+2j2uyP1BbBkNXyOujPGW1JglzRaH0Wc4uLfZYIxKKtz1iYtgB/yb+Wrn/P
         WLPmnuM3BPYOmmadFXJym0fYyNrrEhmwuAgFcyPQKUzHFviUbbedgI8Gim+CVA68uvLK
         EiD6bxYw0Exy/Qzc43CbL6phDy7uzFvVTcVgUlHS/lhZE131glpcEwrZaZHWKW0aEH7w
         2A58gBvw82LlX3wfMdLPHN/cmdk/JpnmD4O1Bzo0mbVicTG34/qnwfClIkyIGxcX2Fsq
         lyAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321996; x=1796926796;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AILquAknE50Q9w2XC4wKnGVVS8Ugy7fvQTwwhaTD/EA=;
        b=MygLrK0eD2ZYuqXmu+TxgNyE8Xe1wS/RpaDYvhA2M8xTDX03OVcEHiN+Ygk1bDjIvQ
         ICl/kLVU1m/EvWT8Od3Q4lZ91+lPHmd76qjAGvQGDE5Cn6leAMk8U0ZwAU/c9BeCPSmS
         jLq1MCPxFr5mZTgRzNJtfmoOv+SEjgnQi5MTZ7WVBq2VXfmj8nxz/BFzw8KtlpupYqlo
         Jyc/HhnR4mZ6im0yDPDv3cMSpYfF3J6dtkm+FvGYUNVIfEXSHJaJCubL/PSAvI0qdN5c
         4KRGSQmUNqDgTzbqRfK27mkyaVwEAP9bhn6+USMe8YpXHNVEckxr6rZgFVv8qR7r5dQI
         JiPw==
X-Gm-Message-State: APuU4Z9QhG33rxnWRa64b9bm6jvsP0rzzWVjo3FlPyO6c7y97w82sJdU
	lg2NFBztSIx+5flEYUF57mMeReGZWJYmySj5Bfpcl3mCLjm+3T3GFD0GnHFoPVZj4NPSf3W3/1l
	Ko2NwJUcP2zGW4++naTCqtfUMcVRJD86WKLdnhJMudET/7I2OrMK36lh8l54=
X-Gm-Gg: AZFdTZcoTys5Q33J3R6AwSBbekl2dmWe9foAVrGrv2LlRWlY/raGiuvCuxzbMphol30
	Zn4HEFP4D7JFFS6e5DuGsz9x968gFqplv0R4/BBBTWqKeW+vF40ya7lYujijNMs4p8ez4dEfqRo
	FC0uRkRfCTc8p2x882zrHWqAjS5CxfR6Z8IdVqETyk3r5ipebFlnRUoacOXspW/CNmdv6YiylqK
	KjoibBiNMdE5nZerwuJXt420rOeB8+oF71hq1b1V85DNs4MurCgCsNze7GLcRB4k/vQmOI5BUDP
	6SaXkOZtecQDXRyi5qRWB0KU/t/bGPi+LL7E/72JBpkGCOEuaYUDEVbDQ30HgMG00243isf11D2
	nr2s8JFsv3aWTYQUO6t+w7CSY/A8FR9O2fMWQ
X-Received: by 2002:a05:622a:408e:b0:52f:8389:29e0 with SMTP id
 d75a77b69052e-55e33e3a07cmr15641cf.0.1796321992604; Thu, 03 Dec 2026 10:19:52
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
In-Reply-To: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
From: Frank van der Linden <fvdl@google.com>
Date: Thu, 3 Dec 2026 10:19:41 -0800
X-Gm-Features: Aa3M54p8re7Fw1XvntU6VIyC2zGtjKrAcB2QhDvJ2T4t9_x8vi4uqRKkL-RNG5I
Message-ID: <CAPTztWao+-mqpXtYBav=OO+6xf3-E7SgNpGar9bxeAsw2_Yo8Q@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 396E616000F
X-Stat-Signature: traiarodqtenftdy4rrxost185n6mjxr
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796321997-933117
X-HE-Meta: U2FsdGVkX19FQGZV1XgLixw/hk6geK/6U3NxVNtssBXHMxd0u2SG7gxIB9LlBmURQ+JsO4I+6z2l5RmZIsoPg+cC4BtvyRoeIPDElF/feIhdJwAzUo8VjQhpPxlSKVI7fVCsx9p3EQWr7KkzgksOGmxYawg9HHyDAhZYgfkWjqvKoFo5yaYXm1Qboqn/rRbL+D2A0pN1SQlhH5p8/pQWrs9Bra8hD7nipLwVGwnAxK/iEogDgI5H3fPDnlODogTcmz5HGu2eUId+GLkfija62QtxJZuR6SFVjwWhbvZHSlWWfK8sUaVzUJ+Ueap8nbGZ0mvUJTSGwW7AK1HcAMGrFAjtdGbRyimHAAE3Q836OqochkFEo38IU2R/YgrhOh2JCe7khUKpHeumGGElHnjZOYSX7Uz6TQMKztmng6+6WeCairfa1rnGbIEobDYurAg3G/Y05yp+ygXVyES+WU6kqZ6M+ZUskL+QjH/AnvwYQwIwc9t5JmS53VvOrGVxM5hmn8lrnRUzAJGuxRgNrdtXsa5dcjxL4ZyP1+l4iaXcfCoLN3AGggCfOi47kgkZX+/sD9ONqi7dcC1A98scw1OBqsJ0LdL2scekh9UG+UW+hpCSMW17vy9K4lgjKsuLukbu6+IJvGh20WcIqROFoEA9fFRwXO7ut5qPze5Y0F8Iq9DLq0imK0WN2ch4KL3z539tro9FlaEcXWzMgFDw7w6HzqVdntY+iiosvVD4aPuUk4tUN2B5evFarexb/z6N82xUd9RIvRvNkQKmvC2pCUyEr4opTQeaG7FksAjzju1IHbZdnQ+8KMb+dIJazHpxgUhtFrrnwO38RoXjAjMpnQQF28ZZ384xGapG6Wk8bMA6YbMjnQ+vsNgoHAUilV9yLW4IHo0rJaImnw7UMQgRbAB30hByNsl+6Z3iFbxKJpP46sWR7Me3ienA279Pa72cOKaT6d6FOgY4AhG76BcAHhg
 kPW0D/K0
 Dc/eArOBz1RN2FWj3+ZlmGlsNUNYtdPS2Yp8sbI36ANFn1oCm5y5QthBV9Ys4xS8wNWi7L0ou+ipTIDaMwTKSjowA3kHa6HOIe/v3mPAg0X/+V6zwte9oh3+naNakA/EJOqHHMs1A7jkuTJ1boorjTU97hakczaWfz0/49USTYZ/YtXYVlXm6qSuaiznvrPI65M27SkACTwZkveBdmkvFizIjGfwbP8uandxkMFTAUocnOh2kdK8fHlK6ofmU/puuLFX1IpJsMX3i4WGjz0Mc6cSDiqmsGzax60Fy2DIPlWf4rWBqC7124aOUHajRlpyLoMvc8MMkjXMWFWDTFF7pmUoRcjTFbovZRx86NTZ61yhI8CmHA2h0zdju52O4kGxQpV51qX6rkbbkGYkzzfAvYkk6g7U/hM2JbQ2F8OOV6SSo32irtuVYGA4glRiuJVPedivvU505lt+TPOfiuzvFMevWAh96IcCL6UvMpM7jbrMpWzG2VeX78a11hEZTyooEGvFVyfrZzz/TJsBAIKVfG2QPkS5bcWvt92TH7o4R9DiEdBsBf2QmT/epQxZizjVqNO1JLII2WXbNOxN5rUs0y915tMNuD7TRBHqGhC+TUDqueu659R772K69Lg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 9:58=E2=80=AFAM <tarunsahu@google.com> wrote:
>
>
> Hi all,
>
> I would like to start a discussion on whether migration of movable
> memory to CMA area support is useful for others or not.
> Under high memory pressure, unmovable kernel allocations can trigger
> OOMs even though the CMA area has plenty of free memory. A C
> reproducer and a QEMU runner script are included at the bottom (Credit
> goes to AI).
>
> There are multiples way a CMA gets reserved like KHO and hugetlb_cma.
> Before this hit the production I am writing to audit it is necessary
> problem to be solved.
>
> I had rough discussion about this with David@kernel.org at LPC. It took
> me a while to find a free time to look at this problem again. Writing
> the findings below.
>
> Problem Summary
> ---------------
>
> I have observed cases where unmovable kernel allocations (for example
> order-0 page table allocations in pte_alloc_one() / GFP_KERNEL_ACCOUNT)
> trigger the global OOM killer even though tens of GiB of CMA memory
> remain completely free and non-CMA ZONE_NORMAL is filled with ordinary,
> unpinned, unlocked movable anonymous pages (mlocked=3D0, unevictable=3D0)=
.
>
> This happens because:
>
> 1. In mm/page_alloc.c (__rmqueue()), movable allocations (ALLOC_CMA)
>    only prefer MIGRATE_CMA when:
>
>      zone_page_state(zone, NR_FREE_CMA_PAGES) >
>          zone_page_state(zone, NR_FREE_PAGES) / 2
>
>    i.e., free_cma > free_non_cma. Whenever free_non_cma >=3D free_cma,
>    movable allocations go into non-CMA first, and once
>    free_cma =3D=3D free_non_cma they interleave 50/50 between non-CMA and
>    CMA.
>
> 2. Unmovable kernel allocations (GFP_KERNEL, GFP_KERNEL_ACCOUNT,
>    GFP_PGTABLE_USER, slab, etc.) do not set ALLOC_CMA and cannot use
>    MIGRATE_CMA; zone_watermark_ok() subtracts NR_FREE_CMA_PAGES.
>
> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
>    swap-out makes progress), the zone is declared all_unreclaimable and
>    the OOM killer fires despite large free_cma.
>
> This affects both ends of CMA sizing:
>
> - Small/moderate CMA (e.g. ~6-10% of RAM, such as cma=3D64G on a 1 TiB
>   server): free_non_cma > free_cma initially, so movable pages fill
>   non-CMA first without touching CMA at all, then interleave 50/50.
>   Once CMA-backed allocations (or short-lived tasks using CMA) are
>   freed, non-CMA remains packed with movable pages while tens of GiB
>   of CMA are free, and unmovable kernel allocations OOM.
>
> - Large CMA (e.g. ~90% of RAM): initially free_cma > free_non_cma so
>   movable pages go into CMA first, but once utilization crosses ~80%
>   (free_cma <=3D free_non_cma), movable pages spill into the remaining
>   ~10% non-CMA region. If CMA memory is later freed (e.g. a large
>   workload or CMA user exits), those spilled movable pages stay stuck
>   in the small non-CMA region with no migration back into CMA, leaving
>   almost no headroom for unmovable kernel allocations and triggering
>   OOM even when most of the 90% CMA region is free.
>
> Questions for Discussion
> ------------------------
>
> 1. Are others seeing this in production or testing (either with small/
>    moderate CMA like 10% / 64 GiB or large CMA like 90% of RAM)?
> 2. Is this considered critical enough to address in core MM?
> 3. If so, what approach makes the most sense:
>    - Migrating movable pages from non-CMA into free CMA pageblocks
>      during reclaim/direct-reclaim before declaring OOM (when an
>      unmovable allocation fails watermarks and free_cma is high)?
>
>
>
> Empirical Results
> -----------------
>
> We reproduced this on latest upstream mm-unstable (7.4.0-rc4, commit
> e685fdf67323) on bare metal and on QEMU:
>
> 1. Bare-metal x86_64 server (2 NUMA nodes, 1 TiB RAM, 240 CPUs,
>    SwapTotal=3D0, cma=3D64G on Node 0):
>    - Initial: MemTotal=3D1031559 MiB, CmaTotal=3D65536 MiB,
>      CmaFree=3D65425 MiB, NonCmaFree=3D957184 MiB.
>    - Phase 1 filled non-CMA with ordinary movable anonymous pages (no
>      mlock, no pinning). For the first ~378 GiB on Node 0, CmaFree
>      stayed untouched at 65425 MiB; once free_non_cma dropped to
>      free_cma, allocations interleaved 50/50.
>    - Phase 1b released only the CMA-backed movable chunks (27512 MiB),
>      leaving CmaFree=3D27425 MiB (26.8 GiB) and NonCmaFree=3D4190 MiB,
>      with AnonPages=3D991840 MiB (~968.6 GiB) of ordinary movable pages
>      in non-CMA.
>    - Phase 2 forked a child (oom_score_adj=3D1000) that read-faulted 1
>      byte per 2 MiB stride (mapping ZERO_PAGE, allocating 0 bytes of
>      anon data and only unmovable 4 KiB PTE pages via GFP_PGTABLE_USER).
>    - Result: Global OOM kill on order:0 GFP_KERNEL_ACCOUNT
>      (pte_alloc_one) while Node 0 Normal still had free: 28255484 kB
>      (26.95 GiB), of which free_cma: 28007800 kB (26.71 GiB, 7001950
>      pages, including 6804 * 4 MiB contiguous CMA blocks) was completely
>      free, and inactive_anon across Nodes 0-1 was 1015649760 kB
>      (968.6 GiB).
>
> 2. QEMU x86_64 guest (1 NUMA node, 6 GiB RAM, SwapTotal=3D0, cma=3D2G,
>    7.3.0-rc5+):
>    - Initial: MemTotal=3D5908 MiB, CmaTotal=3D2048 MiB, CmaFree=3D2041 Mi=
B,
>      NonCmaFree=3D3809 MiB.
>    - After Phase 1b: CmaFree=3D1212 MiB, NonCmaFree=3D141 MiB,
>      AnonPages=3D4480 MiB (mlocked=3D0, unevictable=3D0).
>    - Result: Global OOM kill on order:0 GFP_KERNEL_ACCOUNT
>      (pte_alloc_one) while Node 0 Normal still had free: 1177552 kB
>      (1150 MiB), of which free_cma: 1155020 kB (1128 MiB, 288755 pages)
>      was completely free, and inactive_anon was 4681980 kB (4572 MiB).
>
> Bare-Metal Logs (1 TiB, 2-node x86_64, cma=3D64G, mm-unstable e685fdf6732=
3)
> -------------------------------------------------------------------------
>
> Userspace output:
>   [initial] MemTotal=3D1031559M MemFree=3D1022609M CmaTotal=3D65536M CmaF=
ree=3D65425M NonCmaFree=3D957184M AnonPages=3D1204M PageTables=3D17M
>   [parent] Phase 1: Filling memory with MOVABLE anon pages (fast_chunk=3D=
256 MiB, fine_chunk=3D8 MiB, stopping when NonCmaFree <=3D 4096 MiB)...
>   ...
>   [phase1-fill] MemTotal=3D1031559M MemFree=3D4054M CmaTotal=3D65536M Cma=
Free=3D1M NonCmaFree=3D4052M AnonPages=3D1019352M PageTables=3D2009M
>   [parent] Phase 1b: Released 3439 CMA-backed movable chunks (27512 MiB);=
 kept 16545 non-CMA movable chunks (990688 MiB).
>   [after-phase1b] MemTotal=3D1031559M MemFree=3D31616M CmaTotal=3D65536M =
CmaFree=3D27425M NonCmaFree=3D4190M AnonPages=3D991840M PageTables=3D1955M
>   [child] Starting unmovable PTE pressure (pid=3D97176, target up to 4096=
0 MiB PTEs)...
>   [child-pte] MemTotal=3D1031559M MemFree=3D30044M CmaTotal=3D65536M CmaF=
ree=3D27425M NonCmaFree=3D2618M AnonPages=3D991817M PageTables=3D4407M
>   [parent] RESULT: Child pid=3D97176 KILLED by signal 9 (OOM!)
>   [after-child] MemTotal=3D1031559M MemFree=3D31123M CmaTotal=3D65536M Cm=
aFree=3D26799M NonCmaFree=3D4323M AnonPages=3D991899M PageTables=3D2728M
>
> Kernel dmesg excerpt:
>   [    0.008909] cma: Reserved 65536 MiB at 0x0000000100000000
>   [    5.034599] Memory: 988516404K/1073281896K available (... 67108864K =
cma-reserved)
>   ...
>   [ 3622.384925] <task> invoked oom-killer: gfp_mask=3D0x440dc0(GFP_KERNE=
L_ACCOUNT|__GFP_ZERO|__GFP_COMP), order=3D0, oom_score_adj=3D0
>   [ 3622.384949]  dump_header+0x43/0x130
>   [ 3622.384952]  oom_kill_process+0x19b/0x200
>   [ 3622.384957]  out_of_memory+0x4d0/0x5d0
>   [ 3622.384959]  __alloc_pages_may_oom+0xeb/0x1a0
>   [ 3622.384963]  __alloc_pages_slowpath+0xa55/0xef0
>   [ 3622.384967]  __alloc_frozen_pages_noprof+0x31a/0x3d0
>   [ 3622.384970]  alloc_pages_mpol+0x113/0x1c0
>   [ 3622.384974]  alloc_pages_noprof+0x80/0xa0
>   [ 3622.384976]  pte_alloc_one+0x19/0x70
>   [ 3622.384980]  __pte_alloc+0x1c/0x150
>   [ 3622.385021] Mem-Info:
>   [ 3622.385031] active_anon:196 inactive_anon:253912440 isolated_anon:0
>                  active_file:442 inactive_file:1018 isolated_file:2
>                  unevictable:4594 dirty:0 writeback:0
>                  slab_reclaimable:23182 slab_unreclaimable:368818
>                  mapped:3093 shmem:210 pagetables:1192489
>                  sec_pagetables:5160 bounce:0
>                  kernel_misc_reclaimable:0
>                  free:7737714 free_pcp:38 free_cma:7001950
>   [ 3622.385037] Node 0 active_anon:316kB inactive_anon:491776084kB activ=
e_file:1768kB inactive_file:0kB unevictable:18244kB ... anon_thp:491393024k=
B ... pagetables:2848468kB ... all_unreclaimable? yes
>   [ 3622.385042] Node 1 active_anon:468kB inactive_anon:523873676kB activ=
e_file:0kB inactive_file:4096kB unevictable:132kB ... anon_thp:523440128kB =
... pagetables:1921488kB ... all_unreclaimable? yes
>   [ 3622.385058] Node 0 Normal free:28255484kB boost:186368kB min:251124k=
B low:777320kB high:1303516kB ... inactive_anon:491776084kB ... unevictable=
:18244kB ... managed:526196068kB mlocked:18244kB ... free_cma:28007800kB
>   [ 3622.385066] Node 1 Normal free:879556kB boost:815104kB min:880120kB =
low:1408420kB high:1936720kB ... inactive_anon:523873676kB ... unevictable:=
132kB ... managed:528300712kB mlocked:56kB ... free_cma:0kB
>   [ 3622.385082] Node 0 Normal: 9953*4kB (UMEC) 5402*8kB (UMEC) 2700*16kB=
 (UMEC) 1448*32kB (UMEC) 728*64kB (UMEC) 320*128kB (UMEC) 98*256kB (UMC) 44=
*512kB (MC) 37*1024kB (UMC) 18*2048kB (MC) 6804*4096kB (C) =3D 28251668kB
>   [ 3622.385107] Free swap  =3D 0kB
>   [ 3622.385107] Total swap =3D 0kB
>   [ 3622.385110] 16777216 pages cma reserved
>   [ 3622.386443] oom-kill:constraint=3DCONSTRAINT_NONE,nodemask=3D(null),=
...,mems_allowed=3D0-1,global_oom,task_memcg=3D/,task=3Dcma_normal_mova,pid=
=3D97176,uid=3D0
>   [ 3622.386465] Out of memory: Killed process 97176 (cma_normal_mova) to=
tal-vm:1412925328kB, anon-rss:1014465136kB, file-rss:0kB, shmem-rss:0kB, UI=
D:0 pgtables:2764784kB oom_score_adj:1000
>
> QEMU Logs (6 GiB, 1-node x86_64, cma=3D2G, 7.3.0-rc5+)
> ----------------------------------------------------
>
> Userspace output:
>   [initial] MemTotal=3D5908M MemFree=3D5850M CmaTotal=3D2048M CmaFree=3D2=
041M NonCmaFree=3D3809M AnonPages=3D0M PageTables=3D0M
>   [after-phase1b] MemTotal=3D5908M MemFree=3D1353M CmaTotal=3D2048M CmaFr=
ee=3D1212M NonCmaFree=3D141M AnonPages=3D4480M PageTables=3D9M
>   [parent] RESULT: Child pid=3D98 KILLED by signal 9 (OOM!)
>
> Kernel dmesg excerpt:
>   [   62.187905] cma_normal_mova invoked oom-killer: gfp_mask=3D0x440dc0(=
GFP_KERNEL_ACCOUNT|__GFP_ZERO|__GFP_COMP), order=3D0, oom_score_adj=3D1000
>   [   62.191406] active_anon:452 inactive_anon:1170495 isolated_anon:0
>                  free:301251 free_pcp:2200 free_cma:288755
>   [   62.191663] Node 0 active_anon:1808kB inactive_anon:4681980kB active=
_file:100kB inactive_file:0kB unevictable:0kB ... pagetables:111780kB ... a=
ll_unreclaimable? yes
>   [   62.191807] Node 0 DMA32 free:27452kB ... min:22516kB ... inactive_a=
non:2898872kB ... mlocked:0kB ... free_cma:0kB
>   [   62.192037] Node 0 Normal free:1177552kB ... min:22536kB ... inactiv=
e_anon:1783108kB ... mlocked:0kB ... free_cma:1155020kB
>   [   62.195826] Out of memory: Killed process 98 (cma_normal_mova) total=
-vm:52823176kB, anon-rss:4680740kB, file-rss:24kB, shmem-rss:0kB, UID:0 pgt=
ables:102360kB oom_score_adj:1000
>
> How to Reproduce
> ----------------
>
> 1. Save the two inline files below as:
>    - cma_normal_movable_oom.c
>    - run_cma_oom_qemu.sh
>
> 2. Bare-metal reproduction:
>    - Boot a kernel built with CONFIG_CMA=3Dy and CONFIG_DMA_CMA=3Dy, with=
 a
>      CMA reservation (e.g. cma=3D64G on a 1 TiB host, or cma=3D8G on a
>      32 GiB host) and swap disabled (swapoff -a).
>    - Compile:
>        gcc -O2 -Wall -Wextra -static cma_normal_movable_oom.c -o cma_norm=
al_movable_oom
>    - Run as root (from the root memory cgroup if the SSH session sits
>      in a memory-limited cgroup):
>        ./cma_normal_movable_oom <leave_non_cma_mb> <max_pte_mb> [fast_chu=
nk_mb]
>      Examples:
>        # 1 TiB host with cma=3D64G:
>        ./cma_normal_movable_oom 4096 40960 256
>        # 16-32 GiB host with cma=3D4G-8G:
>        ./cma_normal_movable_oom 256 4096 64
>    - Check dmesg for "invoked oom-killer", "free_cma:", and
>      "Killed process".
>
> 3. QEMU reproduction (~1 minute; requires qemu-system-x86_64, gcc,
>    static busybox, and a bzImage built with CONFIG_CMA=3Dy and
>    CONFIG_DMA_CMA=3Dy):
>      chmod +x run_cma_oom_qemu.sh
>      ./run_cma_oom_qemu.sh /path/to/bzImage
>
> Any feedback on whether others are seeing this and whether non-CMA ->
> CMA migration (or another mitigation) is worth pursuing would be very
> helpful.
>
> Thanks,
> Tarun
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> Script that I used to trigger OOM to observe this.
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>
>
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <signal.h>
> #include <stdbool.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/mman.h>
> #include <sys/wait.h>
> #include <unistd.h>
>
> struct mem_stats {
>         unsigned long mem_total_kb;
>         unsigned long mem_free_kb;
>         unsigned long mem_avail_kb;
>         unsigned long anon_kb;
>         unsigned long pagetables_kb;
>         unsigned long cma_total_kb;
>         unsigned long cma_free_kb;
> };
>
> static void read_meminfo(struct mem_stats *s)
> {
>         FILE *f =3D fopen("/proc/meminfo", "r");
>         char line[256];
>
>         memset(s, 0, sizeof(*s));
>         if (!f)
>                 return;
>
>         while (fgets(line, sizeof(line), f)) {
>                 unsigned long val;
>
>                 if (sscanf(line, "MemTotal: %lu kB", &val) =3D=3D 1)
>                         s->mem_total_kb =3D val;
>                 else if (sscanf(line, "MemFree: %lu kB", &val) =3D=3D 1)
>                         s->mem_free_kb =3D val;
>                 else if (sscanf(line, "MemAvailable: %lu kB", &val) =3D=
=3D 1)
>                         s->mem_avail_kb =3D val;
>                 else if (sscanf(line, "AnonPages: %lu kB", &val) =3D=3D 1=
)
>                         s->anon_kb =3D val;
>                 else if (sscanf(line, "PageTables: %lu kB", &val) =3D=3D =
1)
>                         s->pagetables_kb =3D val;
>                 else if (sscanf(line, "CmaTotal: %lu kB", &val) =3D=3D 1)
>                         s->cma_total_kb =3D val;
>                 else if (sscanf(line, "CmaFree: %lu kB", &val) =3D=3D 1)
>                         s->cma_free_kb =3D val;
>         }
>         fclose(f);
> }
>
> static void print_stats(const char *tag)
> {
>         struct mem_stats s;
>         long non_cma_free_kb;
>
>         read_meminfo(&s);
>         non_cma_free_kb =3D (long)s.mem_free_kb - (long)s.cma_free_kb;
>         printf("[%s] MemTotal=3D%luM MemFree=3D%luM CmaTotal=3D%luM CmaFr=
ee=3D%luM "
>                "NonCmaFree=3D%ldM AnonPages=3D%luM PageTables=3D%luM\n",
>                tag,
>                s.mem_total_kb / 1024,
>                s.mem_free_kb / 1024,
>                s.cma_total_kb / 1024,
>                s.cma_free_kb / 1024,
>                non_cma_free_kb / 1024,
>                s.anon_kb / 1024,
>                s.pagetables_kb / 1024);
>         fflush(stdout);
> }
>
> static void set_oom_score_adj(int val)
> {
>         int fd =3D open("/proc/self/oom_score_adj", O_WRONLY);
>         char buf[32];
>         int n;
>
>         if (fd < 0)
>                 return;
>         n =3D snprintf(buf, sizeof(buf), "%d\n", val);
>         if (write(fd, buf, n) < 0)
>                 perror("write oom_score_adj");
>         close(fd);
> }
>
> static void *mmap_aligned_2m(size_t sz)
> {
>         const size_t align =3D 2ULL << 20;
>         uintptr_t raw, aligned;
>         size_t head, tail;
>         void *p;
>
>         p =3D mmap(NULL, sz + align, PROT_READ | PROT_WRITE,
>                  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
>         if (p =3D=3D MAP_FAILED)
>                 return MAP_FAILED;
>
>         raw =3D (uintptr_t)p;
>         aligned =3D (raw + align - 1) & ~(align - 1);
>         head =3D aligned - raw;
>         tail =3D (raw + sz + align) - (aligned + sz);
>         if (head)
>                 munmap((void *)raw, head);
>         if (tail)
>                 munmap((void *)(aligned + sz), tail);
>         return (void *)aligned;
> }
>
> /*
>  * Phase 2 child: allocate pure unmovable kernel page tables (GFP_PGTABLE=
_USER)
>  * by sparsely reading 1 byte per 2 MiB across MAP_PRIVATE|MAP_ANONYMOUS =
VMAs
>  * (with MADV_NOHUGEPAGE). Each read fault maps the shared ZERO_PAGE (0 b=
ytes
>  * of movable anon data allocated) while allocating a 4 KiB unmovable PTE=
 page.
>  */
> static void run_unmovable_pte_child(unsigned long max_pte_mb)
> {
>         const size_t vma_size =3D 4ULL << 30; /* 4 GiB per VMA -> 8 MiB o=
f PTEs */
>         const size_t stride =3D 2ULL << 20;   /* 2 MiB per PTE page */
>         unsigned long pte_pages =3D 0;
>         unsigned long max_pte_pages =3D max_pte_mb * 256;
>
>         set_oom_score_adj(1000);
>         printf("[child] Starting unmovable PTE pressure (pid=3D%d, target=
 up to %lu MiB PTEs)...\n",
>                getpid(), max_pte_mb);
>         fflush(stdout);
>
>         while (pte_pages < max_pte_pages) {
>                 char *p =3D mmap(NULL, vma_size, PROT_READ | PROT_WRITE,
>                                MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERV=
E, -1, 0);
>                 if (p =3D=3D MAP_FAILED) {
>                         printf("[child] mmap failed after %lu MiB PTEs: %=
s\n",
>                                pte_pages / 256, strerror(errno));
>                         fflush(stdout);
>                         _exit(2);
>                 }
>                 madvise(p, vma_size, MADV_NOHUGEPAGE);
>                 for (size_t off =3D 0; off < vma_size; off +=3D stride) {
>                         volatile char v =3D p[off];
>                         (void)v;
>                         pte_pages++;
>                         if ((pte_pages % (512 * 256)) =3D=3D 0)
>                                 print_stats("child-pte");
>                 }
>         }
>
>         printf("[child] Completed %lu MiB PTEs without OOM\n", pte_pages =
/ 256);
>         fflush(stdout);
>         _exit(0);
> }
>
> struct chunk_rec {
>         void *addr;
>         size_t sz;
>         bool mostly_cma;
> };
>
> int main(int argc, char **argv)
> {
>         struct mem_stats s, s_before;
>         unsigned long leave_non_cma_mb =3D 128;
>         unsigned long max_pte_mb =3D 2048;
>         size_t fast_chunk_sz =3D 64ULL << 20;
>         size_t fine_chunk_sz =3D 2ULL << 20;
>         struct chunk_rec *chunks =3D NULL;
>         size_t n_chunks =3D 0, cap_chunks =3D 0;
>         size_t freed_cma_chunks =3D 0, freed_cma_mb =3D 0, kept_mb =3D 0;
>         bool cma_interleave =3D false;
>         pid_t pid;
>         int status =3D 0;
>
>         if (argc > 1)
>                 leave_non_cma_mb =3D strtoul(argv[1], NULL, 0);
>         if (argc > 2)
>                 max_pte_mb =3D strtoul(argv[2], NULL, 0);
>         if (argc > 3)
>                 fast_chunk_sz =3D strtoul(argv[3], NULL, 0) << 20;
>
>         /* Protect parent from being OOM-killed before child */
>         set_oom_score_adj(-500);
>
>         print_stats("initial");
>         read_meminfo(&s);
>         if (s.cma_total_kb =3D=3D 0) {
>                 fprintf(stderr, "ERROR: CmaTotal =3D=3D 0 (boot with cma=
=3D...)\n");
>                 return 1;
>         }
>         if (argc <=3D 3 && s.mem_total_kb > (64ULL << 20))
>                 fast_chunk_sz =3D 256ULL << 20;
>         if (s.cma_total_kb > (8ULL << 20))
>                 fine_chunk_sz =3D 8ULL << 20;
>
>         /*
>          * Phase 1: Allocate ordinary MOVABLE anonymous pages (no mlock, =
no
>          * pinning) until NonCmaFree <=3D leave_non_cma_mb. Use smaller 2=
 MiB
>          * aligned chunks while CMA is actively interleaving so each chun=
k
>          * lands predominantly in either CMA or non-CMA.
>          */
>         printf("[parent] Phase 1: Filling memory with MOVABLE anon pages =
"
>                "(fast_chunk=3D%zu MiB, fine_chunk=3D%zu MiB, stopping whe=
n NonCmaFree <=3D %lu MiB)...\n",
>                fast_chunk_sz >> 20, fine_chunk_sz >> 20, leave_non_cma_mb=
);
>         fflush(stdout);
>
>         while (1) {
>                 long non_cma_free_mb, delta_cma_kb;
>                 size_t cur_sz;
>                 char *buf;
>
>                 read_meminfo(&s_before);
>                 non_cma_free_mb =3D ((long)s_before.mem_free_kb - (long)s=
_before.cma_free_kb) / 1024;
>                 if (non_cma_free_mb <=3D (long)leave_non_cma_mb)
>                         break;
>
>                 if (cma_interleave && s_before.cma_free_kb < (64ULL << 10=
))
>                         cma_interleave =3D false;
>                 cur_sz =3D cma_interleave ? fine_chunk_sz : fast_chunk_sz=
;
>
>                 buf =3D mmap_aligned_2m(cur_sz);
>                 if (buf =3D=3D MAP_FAILED) {
>                         perror("parent mmap");
>                         break;
>                 }
>                 madvise(buf, cur_sz, MADV_HUGEPAGE);
>                 for (size_t off =3D 0; off < cur_sz; off +=3D 4096)
>                         buf[off] =3D (char)(n_chunks + 1);
>
>                 read_meminfo(&s);
>                 delta_cma_kb =3D (long)s_before.cma_free_kb - (long)s.cma=
_free_kb;
>                 if (!cma_interleave && delta_cma_kb > 0 && s.cma_free_kb =
>=3D (64ULL << 10))
>                         cma_interleave =3D true;
>
>                 if (n_chunks =3D=3D cap_chunks) {
>                         cap_chunks =3D cap_chunks ? cap_chunks * 2 : 1024=
;
>                         chunks =3D realloc(chunks, cap_chunks * sizeof(*c=
hunks));
>                         if (!chunks)
>                                 return 1;
>                 }
>                 chunks[n_chunks].addr =3D buf;
>                 chunks[n_chunks].sz =3D cur_sz;
>                 chunks[n_chunks].mostly_cma =3D (delta_cma_kb >=3D (long)=
(cur_sz / 1024) * 3 / 4);
>                 n_chunks++;
>
>                 if ((cur_sz =3D=3D fast_chunk_sz && (n_chunks % 16) =3D=
=3D 0) ||
>                     (cur_sz =3D=3D fine_chunk_sz && (n_chunks % 2048) =3D=
=3D 0))
>                         print_stats("phase1-fill");
>         }
>
>         /*
>          * Phase 1b: Release only the chunks that landed almost entirely =
in CMA
>          * (simulating short-lived processes or CMA users exiting). Now C=
maFree
>          * is huge again, while non-CMA ZONE_NORMAL remains packed with m=
ovable
>          * anonymous pages that Linux will NOT migrate into CmaFree.
>          */
>         for (size_t i =3D 0; i < n_chunks; i++) {
>                 if (chunks[i].mostly_cma) {
>                         munmap(chunks[i].addr, chunks[i].sz);
>                         chunks[i].addr =3D NULL;
>                         freed_cma_chunks++;
>                         freed_cma_mb +=3D chunks[i].sz >> 20;
>                 } else {
>                         kept_mb +=3D chunks[i].sz >> 20;
>                 }
>         }
>
>         printf("[parent] Phase 1b: Released %zu CMA-backed movable chunks=
 (%zu MiB); "
>                "kept %zu non-CMA movable chunks (%zu MiB).\n",
>                freed_cma_chunks, freed_cma_mb,
>                n_chunks - freed_cma_chunks, kept_mb);
>         print_stats("after-phase1b");
>
>         /*
>          * Phase 2: Fork child to allocate unmovable PTEs while non-CMA i=
s
>          * filled with movable pages and CmaFree is huge.
>          */
>         pid =3D fork();
>         if (pid < 0) {
>                 perror("fork");
>                 return 1;
>         }
>         if (pid =3D=3D 0)
>                 run_unmovable_pte_child(max_pte_mb);
>
>         waitpid(pid, &status, 0);
>         if (WIFSIGNALED(status)) {
>                 printf("[parent] RESULT: Child pid=3D%d KILLED by signal =
%d (OOM!)\n",
>                        pid, WTERMSIG(status));
>         } else if (WIFEXITED(status)) {
>                 printf("[parent] RESULT: Child pid=3D%d exited with code =
%d\n",
>                        pid, WEXITSTATUS(status));
>         }
>         print_stats("after-child");
>
>         /* Clean up remaining movable allocations */
>         for (size_t i =3D 0; i < n_chunks; i++) {
>                 if (chunks[i].addr)
>                         munmap(chunks[i].addr, chunks[i].sz);
>         }
>         free(chunks);
>         return 0;
> }
>
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Shell Script to run the above script:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> #!/bin/bash
> set -euo pipefail
>
> if [ $# -lt 1 ]; then
>         echo "Usage: $0 <path/to/bzImage> [mem_gb=3D6] [cma_gb=3D2]" >&2
>         exit 1
> fi
>
> BZIMAGE=3D"$1"
> MEM_GB=3D"${2:-6}"
> CMA_GB=3D"${3:-2}"
> WORKDIR=3D"$(mktemp -d /tmp/cma_oom_qemu.XXXXXX)"
> trap 'rm -rf "$WORKDIR"' EXIT
>
> SCRIPT_DIR=3D"$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
> SRC=3D"${SCRIPT_DIR}/cma_normal_movable_oom.c"
> if [ ! -f "$SRC" ]; then
>         echo "ERROR: $SRC not found next to this script." >&2
>         exit 1
> fi
>
> BUSYBOX=3D"$(command -v busybox || true)"
> if [ -z "$BUSYBOX" ]; then
>         echo "ERROR: static busybox is required to build the minimal init=
ramfs." >&2
>         exit 1
> fi
>
> echo "=3D=3D=3D Building static cma_normal_movable_oom =3D=3D=3D"
> gcc -O2 -Wall -Wextra -static "$SRC" -o "$WORKDIR/cma_normal_movable_oom"
>
> echo "=3D=3D=3D Building minimal initramfs =3D=3D=3D"
> ROOT=3D"$WORKDIR/initrd"
> mkdir -p "$ROOT"/{bin,dev,proc,sys}
> cp "$BUSYBOX" "$ROOT/bin/busybox"
> cp "$WORKDIR/cma_normal_movable_oom" "$ROOT/bin/cma_normal_movable_oom"
> chmod +x "$ROOT/bin/busybox" "$ROOT/bin/cma_normal_movable_oom"
>
> cat > "$ROOT/init" <<'EOF'
> #!/bin/busybox sh
> /bin/busybox --install -s /bin
> mount -t proc proc /proc
> mount -t sysfs sysfs /sys
> mount -t devtmpfs devtmpfs /dev 2>/dev/null || true
>
> echo "=3D=3D=3D Kernel =3D=3D=3D"
> uname -a
> cat /proc/cmdline
>
> echo "=3D=3D=3D Running cma_normal_movable_oom =3D=3D=3D"
> /bin/cma_normal_movable_oom 128 2048
>
> echo "=3D=3D=3D dmesg OOM excerpt =3D=3D=3D"
> dmesg | grep -E "invoked oom-killer|Out of memory:|Killed process|free_cm=
a:|Normal free:|DMA32 free:|active_anon:|all_unreclaimable" | tail -n 30
>
> echo "=3D=3D=3D Powering off =3D=3D=3D"
> poweroff -f
> EOF
> chmod +x "$ROOT/init"
>
> (cd "$ROOT" && find . -print0 | cpio --null -ov --format=3Dnewc 2>/dev/nu=
ll | gzip -9 > "$WORKDIR/initrd.cpio.gz")
>
> KVM_ARGS=3D""
> if [ -w /dev/kvm ]; then
>         KVM_ARGS=3D"-enable-kvm -cpu host"
> else
>         KVM_ARGS=3D"-cpu max"
> fi
>
> echo "=3D=3D=3D Launching QEMU (${MEM_GB}G RAM, cma=3D${CMA_GB}G) =3D=3D=
=3D"
> qemu-system-x86_64 \
>         -nographic -no-reboot \
>         $KVM_ARGS \
>         -smp 4 \
>         -m "${MEM_GB}G" \
>         -kernel "$BZIMAGE" \
>         -initrd "$WORKDIR/initrd.cpio.gz" \
>         -append "console=3DttyS0 cma=3D${CMA_GB}G panic=3D-1 quiet" </dev=
/null
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> End of Script
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>

This is a known issue - I sent an RFC patch last year that aims to fix
this: https://lkml.org/lkml/2025/9/15/1735

My version was aimed to a specific scenario. Rik played around with it
a bit, making it more generic, but I think things died down a bit
after that. Or Rik decided to go a different route, my memory isn't
quite clear. Maybe Rik can chime in here.

If there's still interest in doing this, happy to help out.

- Frank


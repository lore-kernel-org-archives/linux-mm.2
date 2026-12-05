Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F058606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 10:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1sePL46
Received: by kanga.kvack.org (Postfix)
	id 8E8186B05B7; Sat,  5 Dec 2026 05:57:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BF716B05B8; Sat,  5 Dec 2026 05:57:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7ADFD6B05B9; Sat,  5 Dec 2026 05:57:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0E28D6B05B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:57:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8919D40632
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:57:09 +0000 (UTC)
X-FDA: 85509627378.25.ADB6F93
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id B8D99120002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:57:07 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k1sePL46;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796468227;
	b=kB/I7zfm4Nao08rwvJykD4bXMGfHzc/IuhRna5oenZgP4Clx5bZ23NQvgh7VG1yxTZbHyx
	KKYjDK1ds2uXH2SFt6+d3vdxs0pkoqspGCRnaoS7J0R6cbancbE9/YovAzY2+Ty1yIM1yo
	vSy7+djeUW4xpioLkcY2jHuYqZYcgsY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796468227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fg4W4fg3z6Tzq8HEuRvmIuU765bipfOLer4rJlzohIA=;
	b=IZbjNf12pE9eBhu4bz7oP8BkkXQs+TJ1Gj8S9s1bnfEgyY+mA3ExtjTJjBuJQmRn5cbmxf
	kh2UP27Kbt4oDWZoa09Q8tbaj6AK3HZRik0AWiaHihcp94daRWNgSP+L37Wd/PUYKyADnD
	4dcsWl8C/31Vd7ah5DTf9+oGEnbf4mA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k1sePL46;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0EAE45B21;
	Sat,  5 Dec 2026 10:57:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06EEA1F0092B;
	Sat,  5 Dec 2026 10:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468226;
	bh=fg4W4fg3z6Tzq8HEuRvmIuU765bipfOLer4rJlzohIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k1sePL46K5bayxz1FmEmsuwWuz2uK1+PUVC2YlTxkOB9ACXjr1+AyQ20hQanfcuny
	 GjMUbHTCIpzzomZcav7zj9FU1qHA3biJre0FOmyuFgetIeN7+y6ZPaMqsYEr2tZPpV
	 coc+RjAV3Qc3iagM3R1fX8XxmUoufNYW+9QrOLUxh6l9GTwDMs0mANOADW//91LCn8
	 Op8yPh6lgwAULoGWKT3ZdXm3glaM98Lzw92enwj7/iHsuVUbpI6D1jl7wrSdHLxOgl
	 HMeH05Vg1D6zbl0BowivRhRmMCODr6PDF+VspyduazxWEhoTsZ0GqUAMC8Cma7jjfm
	 Vq8quHvj2Pmbg==
From: Barry Song <baohua@kernel.org>
To: ryncsn@gmail.com
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	chrisl@kernel.org,
	damon@lists.linux.dev,
	david@kernel.org,
	dev.jain@arm.com,
	ehab.ababneh@intel.com,
	gourry@gourry.net,
	hannes@cmpxchg.org,
	hi@tychen.cc,
	hughd@google.com,
	hui.zhu@linux.dev,
	jm5905938@gmail.com,
	joannelkoong@gmail.com,
	kasong@tencent.com,
	kunwu.chan@gmail.com,
	lance.yang@linux.dev,
	liam@infradead.org,
	lianux.mm@gmail.com,
	linux-mm@kvack.org,
	liuxiang.277@bytedance.com,
	ljs@kernel.org,
	maxmuzaf@gmail.com,
	mhocko@kernel.org,
	mkoutny@suse.com,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	nphamcs@gmail.com,
	qi.zheng@linux.dev,
	ridong.chen@linux.dev,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	ryan.roberts@arm.com,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	sj@kernel.org,
	surenb@google.com,
	tj@kernel.org,
	tz2294@columbia.edu,
	usama.arif@linux.dev,
	vbabka@kernel.org,
	vernon2gm@gmail.com,
	wangzicheng@honor.com,
	weixugc@google.com,
	willy@infradead.org,
	ying.huang@linux.alibaba.com,
	youngjun.park@lge.com,
	yuanchu@google.com,
	yuzhao@google.com,
	zhaozhengzhuo@uniontech.com,
	ziy@nvidia.com
Subject: Re: [PATCH v8 07/19] mm/mglru: frequency guided workingset promotion (MGLRU-FG)
Date: Sat,  5 Dec 2026 18:56:54 +0800
Message-Id: <20261205105654.19256-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <axLSTpgRQRsf2W91@KASONG-MC4>
References: <axLSTpgRQRsf2W91@KASONG-MC4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rpzwucx3sntpapyfmuqrjdek9epnfnma
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B8D99120002
X-HE-Tag: 1796468227-165524
X-HE-Meta: U2FsdGVkX18PboGNF0H9EEWgvTv+PV51d4wqMc1ae4ySVe53mAxZVAwEILtBmu+mXjSM2Rzb0yMu4dS9eXGmNneJ7Gs9BmrtsMNndKHS17SxsskvZtyhLajX1eA+bDODxQ5EEv4JOy4YNG1g97y+EGBDxET0p1ur2JdQ782HNsl8/G7bNpsPpeKE7kFISUser3zFXfMX2iaYcw/qnvAv1BtF/ODiaDrXqFtApIy0+qnA6feIphP7C2J7wAc6juEQgSs2xE7XwYSpUyxPZ3pspUOE2vNyUvGME9+Yb9abjyK86PX+0sTVrgHutKlEjcqq7uQRZ/yt+gHrZtJtxfN5xKWxDB1VwIF3cK7LQUElzrXwJFtKAIPnam8WNmDO0jXPqkt/8WbBFY11qjrf2chlJWhdXB1reWVmA2hZ38lD67t7ZRXpI/pf4kn6xZsNmKNAIO4JlXoYT3M8n+vV9obcTQlTn9D1E8lYVZXVvR9SwAEtvBbPs6BFXP1CBLM4oWReUr5N/LSPUwHimnbL6mOidMW03L4iMttoX4SgypFAW39j1HdgjZeDN7Uj6PbLKsStKFxarpDGfOj8cbwpsWvWEFpKr0HP/oHG45U3EFbc+KTcfhUx2OwWNmqIIM7deHbLqRJONLvQ0chWG0eRF1OpsiYVu5MJsBMxKX55vHyNL1YothsPtQ1f1gvT3up1DrySKqT64r7G5cs5snxVLCyQMgvXhreqfVnQRb+kWfATGfSs6Sqn2rwsZ5ezXum47hNB87gTvGrkxSXCFsNd/nNrYuTpvQViw0P4vSNG1crW2QaCyRCIzGndD/SOJBcBr8MzkJJdbZ7yCmBk1rU/+0R3EDiaxBF6RbUNc0paOJL/4gKTDFidqDbgrxQXp8knJAObIorPGqXYDSjAdyWh3mbEkfrse42MUCzeTi2iua7utSFy91hVV7I7aLKxiCBHTdMoPRwUA9EdRyNn47vIA7D
 oHSPYAyg
 WaeAB6LKLs2XGQZgr/+i4/5w1SLaUK+4NERNXYME3GxzQL/nePWEgZCgXHNHRLyBNmzsM0+sYO3wepaGwfutPBLx7IEzgvtMaaSKAGt8fCVokl75qmgeGqSO7mKKoRmwwxkg5ebt5p3aIA/5CLNpLcvwXWSjbeKAPGdB24aimfjrWxqC7bQrguq4FaZU18GyTNYYIkj0JCqn0ObnyCauSWMNAkXdmLhRDc1sG/WhalJA7VDPcWG2+a6gZ5HAvsqjtTvIfzppyVqq2yZ5liU7QSmodjPC/j4BLewI6AdPPXl9ewpHvAgRXspXTejk8n+Hv1Bh0XESRazvQivPMInI1KPw5C/OaXU/AmFCGFNkyUWD9UsR52+wNkHU/b8cCIFn6JO+3LKYPnM5zGQ8TMyl52Qy70NZCgR0aS545YxiKs9GpJ/q33gZq5tYcpbrhAIH9eWL5YpbH8LEQ/D+sVGfDaHvaoqFwmiNWzwCjOxDTvwAn+hpyaFLESK/x4kTDKbF0EMlQOpslbu9SKGU9SZdt/QwLpqBniGPttf9ComeB54feAabSs14GA3fRfBFgsbro899eE7lZWR9nptLHSzfTXl8KspQqTl8Ojgu0vcwN7rt5mVq8w4S22DXmAAgMzg114zKKzRBxtWFHzru/1XuQtyi2hDleC6HCuL6cpH2TjjEuNLI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 11:46 PM Kairui Song <ryncsn@gmail.com> wrote:
>
> On Thu, Dec 03, 2026 at 07:59:33PM +0800, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 6 potential
> > issues to consider:
> > - [Medium] mm: folio_inc_lru_refs() splits nr_pages on dying memcg
> >   during MGLRU disable
> > - [Medium] mm: missing barrier and max_seq recheck in
> >   folio_inc_lru_refs_walk()
> > - [Low] mm/mglru: non-atomic refs cap in evict_folios() can clobber
> >   concurrent access
> > - [Low] mm/mglru: folio_inc_lru_refs_isolated() cap overwritten in
> >   evict_folios()
> > - [Low] mm: folio_inc_lru_refs() loses promotion hysteresis when
> >   LRU_REFS_WIDTH is 0
> > - [Low] mm/mglru: mislabeled generation columns in lru_gen_folio_seq()
> >   comment
> > --
>
> That's a lot, I took some time to look through, and they are either
> non-issue or pre-existing, and in fact we even somehow partially
> fixed part of them.

Thanks! I also spent quite a bit of time on this, and there goes
my entire Saturday, right up to midnight here in NZ :'-(

Overall, I still think the patch looks good.

Reviewed-by: Barry Song <baohua@kernel.org>

>
> >
> > commit f60ab4b20362a3e3a11b61fa80e017171cf6f339
> > Author: Kairui Song <kasong@tencent.com>
> >
> > mm/mglru: frequency guided workingset promotion (MGLRU-FG)
> >
> > This commit introduces frequency-guided workingset promotion for MGLRU,
> > encoding PG_referenced and PG_workingset as the low two bits of the
> > folio refs count and adding unified folio_inc_lru_refs*() helpers to
> > lazily promote hot folios across generations.
> >
> > > diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> > > index a86f680f12571..3cdad5765b58d 100644
> > > --- a/include/linux/mm_inline.h
> > > +++ b/include/linux/mm_inline.h
> >
> > [ ... ]
> >
> > > @@ -325,27 +351,28 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
> > >     int age;
> > >     int type = folio_is_file_lru(folio);
> > >     const struct lru_gen_folio *lrugen = &lruvec->lrugen;
> > > +   bool workingset = lru_refs_is_workingset(folio_lru_refs(folio));
> > >
> > >     /*
> > > -    * +-----------------------------------+-----------------------------------+
> > > -    * | Accessed through page tables and  | Accessed through file descriptors |
> > > -    * | promoted by folio_update_gen()    | and protected by folio_inc_gen()  |
> > > -    * +-----------------------------------+-----------------------------------+
> > > -    * | PG_active (set while isolated)    |                                   |
> > > -    * +-----------------+-----------------+-----------------+-----------------+
> > > -    * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FLAGS |
> > > -    * +-----------------------------------+-----------------------------------+
> > > -    * |<---------- MIN_NR_GENS ---------->|                                   |
> > > -    * |<---------------------------- MAX_NR_GENS ---------------------------->|
> > > +    * +------------------------------------------+------------------------------------------+
> > > +    * |     Accessed through page tables and     |     Accessed through file descriptors    |
> > > +    * | promoted by folio_inc_lru_refs_walk()    | protected by folio_inc_lru_refs/inc_gen  |
> > > +    * +------------------------------------------+------------------------------------------+
> > > +    * | PG_active (set at isolation or refault)  |                                          |
> > > +    * +--------------------+---------------------+--------------------+---------------------+
> > > +    * |     LRU_REFS_MAX   | LRU_REFS_WORKINGSET |    LRU_REFS_MAX    | LRU_REFS_WORKINGSET |
> > > +    * +------------------------------------------+------------------------------------------+
> > > +    * |<-------------- MIN_NR_GENS ------------->|                                          |
> > > +    * |<----------------------------------- MAX_NR_GENS ----------------------------------->|
> > >      */
> > >     if (folio_test_active(folio))
> > > -           age = MIN_NR_GENS - folio_test_workingset(folio);
> > > +           age = MIN_NR_GENS - workingset;
> > >     else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
> > >              (folio_test_reclaim(folio) &&
> > >               (folio_test_dirty(folio) || folio_test_writeback(folio))))
> > >             age = MIN_NR_GENS;
> > >     else
> > > -           age = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
> > > +           age = MAX_NR_GENS - workingset;
> >
> > [Severity: Low]
> > Are the four generation columns in this diagram mislabeled?
> >
> > The code branches on workingset (refs >= LRU_REFS_WORKINGSET), placing
> > folios with refs >= LRU_REFS_WORKINGSET into the 1st and 3rd columns
> > (age 1 and 3) and folios with refs < LRU_REFS_WORKINGSET into the 2nd
> > and 4th columns (age 2 and 4).  Labeling those columns LRU_REFS_MAX and
> > LRU_REFS_WORKINGSET suggests that LRU_REFS_WORKINGSET goes into columns
> > 2 and 4 instead of 1 and 3.
>
> I think this is fine, it's mostly left as a demonstration of how we would
> extend the usage when we have more than 4 gens, and yes we are deciding
> whether the folio goes into the oldest or second-oldest generation by
> LRU_REFS_WORKINGSET.

Maybe we could use something like "< LRU_REFS_WORKINGSET" or
"below LRU_REFS_WORKINGSET", but that would make the comment
a bit too long.

Alternatively, we could just do the following.

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index fcedcb41ff8c..4faddbe59d2f 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -390,7 +390,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
         * +------------------------------------------+------------------------------------------+
         * | PG_active (set at isolation or refault)  |                                          |
         * +--------------------+---------------------+--------------------+---------------------+
-        * |     LRU_REFS_MAX   | LRU_REFS_WORKINGSET |    LRU_REFS_MAX    | LRU_REFS_WORKINGSET |
+        * |     workingset     |                     |      workingset    |                     |
         * +------------------------------------------+------------------------------------------+
         * |<-------------- MIN_NR_GENS ------------->|                                          |
         * |<----------------------------------- MAX_NR_GENS ----------------------------------->|


Anyone who reads the code below should understand what you mean:

bool workingset = lru_refs_is_workingset(folio_lru_refs(folio));

In any case, it's not a big deal.

>
> >
> > [ ... ]
> >
> > > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > > index c1b24e4029e2b..d0cc88bb9e085 100644
> > > --- a/mm/vmscan.c
> > > +++ b/mm/vmscan.c
> > > @@ -818,38 +818,207 @@ enum folio_references {
> >
> > [ ... ]
> >
> > > +           if (!lruvec) {
> > > +                   lruvec = folio_lruvec_live_get(folio);
> > > +                   spin_lock_irq(&lruvec->lru_lock);
> > > +                   lrugen = &lruvec->lrugen;
> > >             }
> > > +           max_seq = READ_ONCE(lrugen->max_seq);
> > > +           max_gen = lru_gen_from_seq(max_seq);
> > > +           if (old_gen == max_gen)
> > > +                   goto out;
> > >
> > > -           folio_set_lru_refs(folio, 1);
> > > -           return false;
> > > -   }
> > > +           if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> > > +                   /* Promote second page table access or executable */
> > > +                   if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> > > +                           gen = max_gen;
> > > +                   /* First access only defers eviction of an old generation */
> > > +                   else if (lru_gen_is_old(lruvec, type, old_gen))
> > > +                           gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                   refs = min(refs, LRU_REFS_PROTECTED);
> > > +           } else if (refs > LRU_REFS_MAX) {
> > > +                   /* LRU refs counting overflow, bump the gen */
> > > +                   gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                   refs = LRU_REFS_PROTECTED;
> >
> > [Severity: Low]
> > Can this lose promotion hysteresis when LRU_REFS_WIDTH clamps to 0?
>
> Honestly, MGLRU never works well when LRU_REFS_WIDTH clamps due to
> page-flag bit limitations, and we are working on avoiding that. It would
> have to either lose promotion or over-promote, neither is a good thing,
> and I should aim to avoid LRU_REFS_WIDTH clamping in the first place.
>
> > In include/linux/page-flags-layout.h, LAST_CPUPID_WIDTH is allocated
> > before LRU_REFS_WIDTH.  On 64-bit arm64 configs combining CONFIG_LRU_GEN,
> > CONFIG_NUMA_BALANCING, and KASAN tags (for example CONFIG_KASAN_HW_TAGS
> > with CONFIG_NODES_SHIFT=8 and CONFIG_NR_CPUS=4096), LAST_CPUPID_WIDTH
> > can consume all remaining page-flag bits, clamping LRU_REFS_WIDTH to 0.
> >
> > When LRU_REFS_WIDTH is 0, LRU_REFS_MAX evaluates to 3, which equals
> > LRU_REFS_PROTECTED.  Once a non-newest-generation folio reaches refs 3,
> > every single FD access overflows refs > LRU_REFS_MAX, advances gen by
> > one, and writes back refs = 3, promoting the folio straight to max_gen
> > at one access per generation.  Reserving __LRU_REFS_WIDTH ahead of
> > LAST_CPUPID_WIDTH in include/linux/page-flags-layout.h would prevent
> > LRU_REFS_WIDTH from collapsing to 0.
>
> And it still works even with clamping, taking bits from other fields may
> not be a very good idea, so we should evaluate that separately later.

We could revisit this when it becomes a real problem. Currently,
we have __LRU_REFS_WIDTH = 1 on arm64 with MAX_NR_TIERS == 4:

kernel/bounds.c:

int main(void)
{
#ifdef CONFIG_LRU_GEN
        DEFINE(LRU_GEN_WIDTH, order_base_2(MAX_NR_GENS + 1));
        DEFINE(__LRU_REFS_WIDTH, MAX_NR_TIERS - 3);
#endif
        /* End of constants */

        return 0;
}

So in most cases, the page flags layout isn't really the limiting
factor, as __LRU_REFS_WIDTH is already smaller than the number of
available bits:

include/linux/page-flags-layout.h

#define LRU_REFS_WIDTH  min(__LRU_REFS_WIDTH, BITS_PER_LONG - NR_PAGEFLAGS - \
                            ZONES_WIDTH - LRU_GEN_WIDTH - SECTIONS_WIDTH - \
                            NODES_WIDTH - KASAN_TAG_WIDTH - LAST_CPUPID_WIDTH)

To evaluate the actual impact of LRU_REFS_WIDTH being 0, I
hardcoded it as follows:

diff --git a/kernel/bounds.c b/kernel/bounds.c
index 06a034713b5d..fb2bc48fd7d3 100644
--- a/kernel/bounds.c
+++ b/kernel/bounds.c
@@ -25,7 +25,7 @@ int main(void)
        DEFINE(SPINLOCK_SIZE, sizeof(spinlock_t));
 #ifdef CONFIG_LRU_GEN
        DEFINE(LRU_GEN_WIDTH, order_base_2(MAX_NR_GENS + 1));
-       DEFINE(__LRU_REFS_WIDTH, MAX_NR_TIERS - 3);
+       DEFINE(__LRU_REFS_WIDTH, 0);
 #else
        DEFINE(LRU_GEN_WIDTH, 0);
        DEFINE(__LRU_REFS_WIDTH, 0);

I then reran the kernel build test in a 1GB memcg. Nothing seems
to be broken, and I didn't observe any stalls across swappiness
values from 1 to 200.

That said, I agree that we could evaluate the performance impact
when we encounter a real-world case where LRU_REFS_WIDTH is clamped
to 0 under the extreme kernel configurations mentioned by Sashiko.
I don't think there's any urgency at the moment.


>
> > > +           } else if (lru_gen_is_old(lruvec, type, old_gen) &&
> > > +                      lru_refs_is_workingset(refs)) {
> > > +                   /* Defer eviction of just accessed workingset */
> > > +                   gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                   refs = min(refs, LRU_REFS_PROTECTED);
> > > +           }
> > > +out:
> > > +           refs = min(refs, LRU_REFS_MAX);
> > > +           lru_set_refs_flags(&new_flags, refs);
> > > +           if (gen != old_gen)
> > > +                   lru_set_gen_flags(&new_flags, gen);
> > > +           if (new_flags == old_flags)
> > > +                   break;
> > > +   } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > >
> > > -   /* Promote on second access */
> > > -   if (folio_lru_refs(folio) > 1) {
> > > -           folio_set_workingset(folio);
> > > -           folio_set_lru_refs(folio, 0);
> > > -   } else {
> > > -           folio_mark_accessed(folio);
> > > +   if (gen != old_gen)
> > > +           lru_gen_update_size(lruvec, folio, old_gen, gen);
> >
> > [Severity: Medium]
> > Can folio_inc_lru_refs() permanently corrupt lrugen.nr_pages[] on a
> > dying child memcg and its parent when MGLRU is disabled?
> >
> > While a child memcg C has CSS_DYING set after kill_css_sync() but before
> > mem_cgroup_css_offline() runs, its folios still sit on C's lruvec.
> > folio_lruvec_live_get() redirects to the live ancestor P, and
> > folio_inc_lru_refs() never checks lrugen->enabled, so it applies the
> > -delta/+delta generation shift to P while the folio stays on C:
> >
> > CPU0                              CPU1
> > rmdir(C) -> kill_css_sync(C)
> >   (sets CSS_DYING, queues offline)
> > folio_mark_accessed(folio)
> >   folio_inc_lru_refs()
> >     folio_lruvec_live_get() -> P
> >     updates folio gen: old -> new
> >     lru_gen_update_size(P, old, new)
> >                                   lru_gen_change_state(false)
> >                                     cgroup_lock()
> >                                     disable LRU_GEN_CORE
> >                                     drain_evictable(C)
> >                                       lru_gen_del_folio(C) (subtracts new)
> >                                     cgroup_unlock()
> > css_killed_work_fn()
> >   mem_cgroup_css_offline(C)
> >     memcg_reparent_objcgs(C)
> >       !lru_gen_enabled() -> skips lru_gen_reparent_memcg()
> > mem_cgroup_free(C)
> >   lru_gen_exit_memcg(C)  <-- VM_WARN_ON_ONCE on non-zero nr_pages[]
> >
> > Because drain_evictable(C) debits the post-promotion gen from C and
> > memcg_reparent_objcgs() skips lru_gen_reparent_memcg() once MGLRU is
> > disabled, C is left with +delta/-delta balances that fire the
> > VM_WARN_ON_ONCE in lru_gen_exit_memcg(), and P keeps the opposing skewed
> > nr_pages[] counts permanently.
>
> I believe this is a pre-existing issue too: reset_batch_size() already
> redirects batched updates on a dying memcg to a live ancestor via
> lruvec_live_lock_irq(), so skipping lru_gen_reparent_memcg() when MGLRU
> is disabled has the exact same problem. We simply should not skip MGLRU
> counter reparenting there. This needs an orthogonal fix patch, not really
> related to this series, I can post a separate fix.

Switching MGLRU on and off is really a headache. I recall we had
a patch addressing a similar problem [1], where we had to reclaim
from both CLRU and MGLRU during the transition.

lru_gen_switching() was introduced for that purpose:

static inline bool lru_gen_switching(void)
{
        DECLARE_STATIC_KEY_FALSE(lru_switch);

        return static_branch_unlikely(&lru_switch);
}

This reparenting issue seems even trickier.

I hope we can eventually drop runtime switching altogether. As a
first step, we could allow MGLRU to be enabled or disabled only
at build time or via a kernel command-line parameter, such as
mglru=on/off.

[1] https://lore.kernel.org/all/20260319-b4-switch-mglru-v2-v5-1-8898491e5f17@gmail.com/


>
> >
> > [ ... ]
> >
> > > +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
> > > +                              const vma_flags_t *vma_flags,
> > > +                              int *new_gen, int *type)
> > > +{
> > > +   unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +   int refs, gen, max_gen, ret;
> > > +   unsigned long max_seq;
> > > +
> > > +   do {
> > > +           max_seq = READ_ONCE(lruvec->lrugen.max_seq);
> > > +           max_gen = lru_gen_from_seq(max_seq);
> > > +           gen = lru_get_gen_flags(old_flags);
> > > +           refs = lru_get_refs_flags(old_flags) + 1;
> > > +           *type = folio_flags_is_file_lru(&old_flags);
> > > +           new_flags = old_flags;
> > > +
> > > +           if (gen >= 0 && gen != max_gen) {
> > > +                   ret = gen;
> > > +                   /* Promote second page table access or executable */
> > > +                   if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags))
> > > +                           *new_gen = max_gen;
> > > +                   /* First access only defers eviction of an old generation */
> > > +                   else if (lru_gen_is_old(lruvec, *type, gen))
> > > +                           *new_gen = (gen + 1) % MAX_NR_GENS;
> > > +                   else
> > > +                           *new_gen = gen;
> > > +                   lru_set_gen_flags(&new_flags, *new_gen);
> > > +                   lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> > > +           } else {
> > > +                   ret = -1;
> > > +                   lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> > > +           }
> > > +           if (new_flags == old_flags)
> > > +                   break;
> > > +   } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > > +
> > > +   return ret;
> > > +}
> >
> > [Severity: Medium]
> > Can folio_inc_lru_refs_walk() promote a folio into an unborn generation
> > or demote it to a stale one when racing with inc_max_seq()?
> >
> > This helper runs without lruvec->lru_lock and has neither an smp_rmb()
> > between reading folio->flags and lruvec->lrugen.max_seq nor a post-CAS
> > recheck of max_seq:
> >
> > CPU0                              CPU1
> > folio_inc_lru_refs_walk()
> >   old_flags = READ_ONCE(...)
> >     (gen=1, refs=0)
> >   max_seq = READ_ONCE(max_seq)
> >     (max_seq=2, *new_gen=2)
> >                                   inc_max_seq() ... -> max_seq=5
> >                                   inc_min_seq() ... -> min_seq=4
> >                                     (swappiness skips flag update,
> >                                      valid gens: 0, 1; unborn: 2, 3)
> >   try_cmpxchg(flags, new_flags)
> >     <-- writes unborn gen 2
> >
> > On weakly ordered architectures, missing smp_rmb() also allows loading
> > a stale max_seq before observing a folio freshly placed in the new
> > max_gen, letting the (gen + 1) % MAX_NR_GENS branch write the unborn
> > generation or letting the workingset/exec branch demote it back to the
> > stale max_gen.
> >
> > Once a folio holds the unborn generation, sort_folio() moves it onto
> > the unborn list instead of isolating it even when min_gen == max_gen.
> > Adding an smp_rmb() before reading max_seq and rechecking max_seq after
> > the CAS (as done for folio_inc_lru_refs() in commit "mm/mglru: make
> > folio_inc_lru_refs lruvec lockless") would close both windows.
>
> Well, this is another pre-existing issue, and it's not that simple.
> First upstream folio_update_gen() already worked the same way. Both
> callers (page table walk and batched look-around) run only under
> the page table lock. But the page table walker is the aging path itself,
> so concurrent inc_max_seq() is very unlikely, and we actually fixed
> the unbatched look-around goes through folio_inc_lru_refs() which now
> does have the barrier and recheck.
>
> Swappiness skipping flag updates is a wider problem too as it ruins
> hotness from time to time, we didn't made it worse. Still an orthogonal
> problem, the fix would add many complexity for a self-healing edge
> case, so we can revisit it separately later.

Right, I don't think we need to add complexity to address this.
As far as I know, nobody has ever reported a problem with
folio_update_gen() in this regard.

Skipping flag updates due to swappiness only happens at swappiness
0 or 201, so I suspect we don't need to worry too much about these
extreme cases.

What I really dislike, though, is the current get_swappiness()
behavior, which forces swappiness to 0 when swap is full or the
swap quota is exceeded. I think this is wrong and needs to be fixed.

Being temporarily unable to swap out anonymous folios doesn't mean
we should stop tracking their hotness.

>
> >
> > [ ... ]
> >
> > > +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
> > > +{
> > > +   unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +   unsigned int refs;
> > > +
> > > +   do {
> > > +           new_flags = old_flags;
> > > +           refs = lru_get_refs_flags(old_flags) + 1;
> > > +           lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> > > +   } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > > +   /* Promote second page table access or executable */
> > > +   return lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags);
> > >  }
> >
> > [Severity: Low]
> > As reported by Barry Song on v4 [1], does folio_inc_lru_refs_isolated()
> > need to cap refs at LRU_REFS_PROTECTED when evict_folios() immediately
> > caps all surviving folios back to LRU_REFS_WORKINGSET?
> >
> > Under MGLRU, evict_folios() is the only reachable caller of
> > shrink_folio_list() -> folio_check_references() ->
> > folio_inc_lru_refs_isolated(), and nothing in between distinguishes
> > LRU_REFS_PROTECTED from LRU_REFS_WORKINGSET.  A referenced workingset
> > folio with refs == 2 therefore performs a try_cmpxchg() from 2 to 3
> > here only to be lowered back from 3 to 2 right after shrink_folio_list()
> > returns.
>
> Not every folio will be returned by evict_folios by that cap and I prefer
> to follow the convention that all folio_inc_lru_refs* helper following
> the same rule. We may even tweak evict_folios instead later.
>

I'm not sure which folios would escape the LRU_REFS_WORKINGSET cap,
as all rejected folios seem to go through that path.

That said, if this is to keep the code consistent with
folio_inc_lru_refs(), I guess that's fine.

> >
> > [ ... ]
> >
> > > @@ -5122,12 +5245,11 @@ static int evict_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
> > >             }
> > >
> > >             /*
> > > -            * See the comments on LRU_REFS_FLAGS.
> > > -            *
> > > -            * The rejected folios are never added to the oldest generation,
> > > -            * so this effectively promotes them by at least one generation.
> > > +            * Putback keeps rejected folios beyond scanned_seq when possible.
> > > +            * PG_active and refs are placement hints; cap refs to retain
> > > +            * workingset history without carrying a high tier into the new gen.
> > >              */
> > > -           folio_set_lru_refs(folio, 0);
> > > +           folio_set_lru_refs(folio, min(folio_lru_refs(folio), LRU_REFS_WORKINGSET));
> > >     }
> >
> > [Severity: Low]
> > Can this non-atomic read-then-set clobber a concurrent
> > folio_mark_accessed() increment?
> >
> > Rejected folios on list are isolated and unlocked, so another CPU can
> > call folio_mark_accessed() -> folio_inc_lru_refs() and bump refs (for
> > example from 1 to LRU_REFS_WORKINGSET) between folio_lru_refs() and
> > folio_set_lru_refs().  folio_set_lru_refs() then writes back the stale
> > lower count, losing the concurrent access and causing
> > lru_gen_folio_seq() in move_folios_to_lru() to place the folio in an
> > older generation than intended.  Computing the min() inside the
> > try_cmpxchg() loop avoids overwriting concurrent increments at or below
> > LRU_REFS_WORKINGSET.
>
> I mean, it really doesn't matter? With a very short race window and an
> almost unobservable consequence. There are many race windows where we
> could lose some hotness info, and this one is really trivial.

Sashiko seems to have changed its behavior quite a bit lately.
This is really getting into nitpicking territory.

Well, if this is a problem, it should be a pre-existing one,
since we used to set it to 0 as well. In any case, we are
promoting rejected folios.

Thanks,
Barry



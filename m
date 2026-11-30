Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7931F606A68D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEbkJbhX
Received: by kanga.kvack.org (Postfix)
	id 964D96B05B0; Mon, 30 Nov 2026 09:05:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93BFC6B05B3; Mon, 30 Nov 2026 09:05:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 879466B05B6; Mon, 30 Nov 2026 09:05:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 62A2C6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:05:37 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EB8DAC0A9B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:05:36 +0000 (UTC)
X-FDA: 85491958272.01.14AC07D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 005141C001E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:05:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DEbkJbhX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796047535;
	b=PFm+f9RgG9OL8REgfQ5ek1Vv2igYeajRbJHvuzQ6mQlk/+Ecl7nraoTPwz0T3BIDOOpcal
	HfVSzmuMlFch1Rumc1HSl7LL2lOcCnBtilm1p4IzyuZdLlm7j4fKxA9JpNNO40d68NQO+z
	p50E0NGbN8OVe8uBrLX2ZkX4z7UqxSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796047535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+7MBTubwNdAlzQJiqcyR8ed+0YyVUiRm0Ki5JkiSzkk=;
	b=IN9Wy+qJJMSkUPJ9iviiXavDDCkG23oQesgB2+3tzlfsStp/75RwekByxgh9ygkb2V0R2M
	PpXuQw+lw5CJpyU/4JhNuG3QdBC3NjJHdmvozAG6IwMost1M5PxVlp4D/2CPvwIfeB2ClR
	gLGHuL6sGOI7OijHj4a2LJFlKMXgJMI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DEbkJbhX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 14F3641E71;
	Mon, 30 Nov 2026 14:05:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06531F008A0;
	Mon, 30 Nov 2026 14:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047534;
	bh=+7MBTubwNdAlzQJiqcyR8ed+0YyVUiRm0Ki5JkiSzkk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DEbkJbhX8EKN7b7SoyjUrQ/0gBvb+tbRasK+0t0O5I7K2ksTQcBF4BBmFIVej8vrq
	 MQmKAfsIyQsQ7DSgw0HFROb/JLxNP5wdJJP19ogHCweW2s042F24gTAUDFfu4+ufsW
	 yFfOpYpJmAZtHR8WV/uL38WeqErHzy48ds3ID+u1w8wa8xwvb/jY2CGXW9oWl5UNrj
	 iUU0OREwEKnH48Tk5Ock6uetMBBqugMdpLAUe0x4+ebgtbrzyKdbPSG66BX7NhN8If
	 GKPKk/rXQOvr+T6wF/JEHw90q3HVMMxz5wW3o9BC4K952x7a7moN6nUzi0dUUx8Qo0
	 TuScJDmFyImog==
Date: Mon, 30 Nov 2026 14:05:24 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Jan Harkes <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, 
	Andrew Morton <akpm@linux-foundation.org>, David Rheinsberg <david@readahead.eu>, 
	Hugh Dickins <hughd@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Pedro Falcato <pfalcato@suse.de>, 
	David Rientjes <rientjes@google.com>, Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	codalist@coda.cs.cmu.edu, linux-mm@kvack.org, Andrei Vagin <avagin@gmail.com>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 2/4] mm/madvise: don't declare OOM for MADV_WILLNEED
 swapin
Message-ID: <aw2CgHSW34sg1UMp@gremlin>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-2-e46b2b1eb435@kernel.org>
 <245d204c-dd94-4ca9-8676-d277c212806c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <245d204c-dd94-4ca9-8676-d277c212806c@kernel.org>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 005141C001E
X-Stat-Signature: izzi9yxmhzpuefk13g86pezhiaehre1n
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796047534-932309
X-HE-Meta: U2FsdGVkX195BQiecepTl08UTbr2N/1XthF26hVJD9+JtjcS0gr14vYkjwJBzEMZs2a4G3ZeJZsShNZWgEcw/YkL53d/pmRkQ/1ytGYlCGE4NhgC5CxpdR1k7GnlIDdNqMsbPL8HcAKskCb0/XQqXrWD8sVQoc8gTA+nB6I8dGJMTq4OC66O9MgogY9stp/GX3J3YKeVqgPFEK3F8fOuhQE8SG+6S+2ioLh4RcTjGnxbPpzHGd1peCME4NlRlKY8HMTmUU+k7Y9NUI5XLHtnENpybugn5bZON5LEgDr1+tQcZlBtH4A3k4LFnii83/znAHfUGlObo39J+6JFq+7wiQBNqiHgKuRBlvzFAyNjeWBT3ufpXhoOe1Xngb8iOWeXIg+5nBDWiBELnKvfx1tB0o3d7Ty66zxGbvZoWKp4eDffcdgCeawv1RSg+EsEYXtkixO64cAlmSoeE5VbbZDo6yLA655AA4Zbujc1PG3zkfZ+4EiWX+0FvZNq1TWqv3wlDP+uWnFlqTJ+RVrzeuJhS/QR5oFO0+pM01w83Y6gueGvnQFAQHy88vjRb1QY2RxkfwDvi/gD63b/wOcFJwxm6xk2baSes9g11LrfMxAJFxGinMX17FaYNtmUvLc39kAGfXKxxs19crEK+uuDf/wmcKm8iaCRZOrd5oGSiUP/Bc2hAeFEEPSitC4MsMN6Kb9LZKGKC4VFbJWiAs779HIxNhnYOUIpAQtEWpWpZpm/HRZ6zOJxMF2IEoHrqClFYuIgFVLjbBETINOXN3hQOEYmGkSQmWenWsBZ44kQ5Tlv3Z1UK6GgfbW6I0lPyUiBTCCestfO74k+IxLZ1/0LgcNxqL8LWAew5qw8IutBZYrURYDrBym2pCuwzIKLY8AkdsdXM4qkBk5+og3AZKfHGlPtXGiaxvVC695bI3+zZWoAsmbyrLyKezNBM1ZABGjC6Yn3rEDhf1vH6Chco4Xrq8k
 Eqvx3suq
 8sy5x1B3CnNCU22UQDvHhWO/qCNCsZ5/J1REM6+Y7Cru6PfaObnOa/Prd5aqInlhyi0tM64ysGjsjAipH34EgwM+tLsjDdwfcmU7eb9WAISGTKoyyNPKEDD9fe8TplRsrzFs45GXt4PeANsIxKDfBPM44B0kxoY98K7QlLE3VnqtzmhowCqVOEnGbZDVRSksKDCFtA+Jdh4fbvLoRMaHNwt/td1HW7l48Du7Gm4hPLNbonlHQYQ7ut07XT7mgb/mghZnxuKIb+qF5Tpvz9GtoG0BVzAwiwUj6dYX0np2+Z5s1at0QK3rti+gDRKW4MLZFBoSeRMTtoQAcw+Ef4LA9vZK5nixORcaCX8ntNg6lT6bD59gNBe2SrpKbHbv+a1O5e5kEj+zJcdbHUvA8a/c7Y287ansGiHnxQAIRCeTAu1b48dEcC8xlA6RaNHq41pPaZIurslbf2uGuZsVvhO8uW/QGhLC6oGTbSHeoUtppHK4saTBRHoAR27qhpbiuuIR+T11I52bCdtrjIS93hsCNA2GnBWlcEJ7y4LId7dZ813JGvuw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:30:28PM +0100, David Hildenbrand (Arm) wrote:
> On 11/27/26 20:45, Lorenzo Stoakes (ARM) wrote:
> > From: Chris Mason <mason@kernel.org>
> >
> > MADV_WILLNEED on memory in swap can OOM kill a task when the memcg that
> > the swap entries are charged to is at its limit.
> >
> > The hint is only a prefetch, so it has to give up on a page when memory
> > is short. But swapin_walk_pmd_entry() and shmem_swapin_range() call
> > read_swap_cache_async() with GFP_HIGHUSER_MOVABLE and with the gfp mask
> > of the mapping, so the allocation and the memcg charge can both go as
> > far as the OOM killer.
>
> A lot of the "can trigger OOM killer" AI reports are utter garbage. But this
> here seems like something reasonable to do.

Yeah this seemed like a valid one, or at least not too horrible fix for
this one :)

>
> >
> > The charge goes to the memcg of the swap entry, which need not be the
> > caller's.
> >
> > The fix used here is to allocate with the gfp mask of readahead, and to
> > flush the block plug when a page fails. madvise_do_behavior() plugs the
> > whole walk, so the swap writes of reclaim can sit in that plug. Their
> > folios stay under writeback, and with no retries the rest of the range
> > can fail as well.
> >
> > The hint can now skip pages when memory is short, whether in a memcg at
> > its limit or on the system as a whole, since neither the allocation nor
> > the memcg charge is retried any longer.
> >
> > This applies in particular where reclaim has to write to swap to make
> > room. Skipped pages stay in swap until a fault reads them.
> >
> > Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiation")
> > Signed-off-by: Chris Mason <mason@kernel.org>
> > [ ljs: commit message tweak ]
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  mm/madvise.c | 19 ++++++++++++++-----
> >  1 file changed, 14 insertions(+), 5 deletions(-)
> >
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index ebb4ce7daf6c..8b56f7aea935 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -196,6 +196,8 @@ static int madvise_update_vma(vm_flags_t new_flags,
> >  static int swapin_walk_pmd_entry(pmd_t *pmd, unsigned long start,
> >  		unsigned long end, struct mm_walk *walk)
> >  {
> > +	/* Only a prefetch, as in readahead_gfp_mask() */
> > +	const gfp_t gfp = GFP_HIGHUSER_MOVABLE | __GFP_NORETRY | __GFP_NOWARN;
> >  	struct vm_area_struct *vma = walk->private;
> >  	struct swap_io_ctx ctx = {};
> >  	pte_t *ptep = NULL;
> > @@ -221,10 +223,13 @@ static int swapin_walk_pmd_entry(pmd_t *pmd, unsigned long start,
> >  		pte_unmap_unlock(ptep, ptl);
> >  		ptep = NULL;
> >
> > -		folio = read_swap_cache_async(&ctx, entry, GFP_HIGHUSER_MOVABLE,
> > -					vma, addr);
> > -		if (folio)
> > +		folio = read_swap_cache_async(&ctx, entry, gfp, vma, addr);
> > +		if (folio) {
> >  			folio_put(folio);
> > +		} else {
> > +			/* Reclaim queues its swap writes in our plug */
> > +			blk_flush_plug(current->plug, false);
>
> No idea about that magic. Let's hope it doesn't cause harm :)

Like sausages, if you don't think too much about what goes into them it's
all gravy ;)

>
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>

Thanks :)

>
> --
> Cheers,
>
> David

--
Cheers, Lorenzo


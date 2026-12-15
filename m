Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 702FD606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlB5ihSG
Received: by kanga.kvack.org (Postfix)
	id BCD3D6B00EF; Tue, 15 Dec 2026 11:40:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7E116B05B1; Tue, 15 Dec 2026 11:40:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A92706B05B2; Tue, 15 Dec 2026 11:40:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8130F6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:40:21 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 58CD4C0547
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:40:20 +0000 (UTC)
X-FDA: 85546780200.05.192DEA9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id AA0FC20010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:40:18 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZlB5ihSG;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797352818;
	b=XbdG0CdSTO78Sd6MFFvcrlvSA/wyATUhqmztQ9Hx+cI9Ay5fkg3snzzulzygYTuCM0KrH6
	sYraLeHf2IrSUfQTqV7B4/2YWZQwv7aP+3qtxWkc3Dj0/qbnZbK1+V79+ZRK3jNDuo5ssT
	PCaS81qtqmEhBM7VEQ9a6cAi2JDJyok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797352818;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mXs6z67vw5QZuZlzn9t2hrjHgpmVqbLmj+FSSJ4gQQo=;
	b=JKiy7J/UZ8HLAqCiDukwXF+4vm4IwtW9Bp0xlAdJO8BXRSmUWJ9xBSRjBGdtp3opqFsD1j
	GM19KPM5SMZEz3bcDBJTcvgBAytGmwMHKoZ0MM6E6lY3ZA+rGbtbX/p+ogWdg81MrOE6w1
	W+J6un5LNeF18pVfe0WE7xsiuomLnQw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZlB5ihSG;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 139056258C;
	Tue, 15 Dec 2026 16:40:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395BC1F00936;
	Tue, 15 Dec 2026 16:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352817;
	bh=mXs6z67vw5QZuZlzn9t2hrjHgpmVqbLmj+FSSJ4gQQo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZlB5ihSG8vFOFUMVa4iW1hpGIay/lSUkxQt1rWdSUR1Up56ti0phkIV7MTxPm0mAs
	 aTuUP+h/gRfy6OKATRE47jgWp3tympaCrfSYfKNmPnTvl7wUt+T75As4E9ckcxY0D9
	 NDmtMt8lPB3QDLaUjeovySQ6+MC0dvmj6tZBbRdZbyrdxVLol9GPg7TyIqm0x6AurI
	 4qtqhSStrFEK3ce2UL7XABVAtzhNXya8oIhFEJMnsLkP4qQWpFEr+C8uRykpc7/vvz
	 0CUfDpk0rWZ1qjcppWxo7RdnJGaWR2Npcf1tPZo3YYUhCf/XybiwRaZ3FKJnnTVDWA
	 igzcTuSWExvfA==
Date: Tue, 15 Dec 2026 16:40:08 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mincore: use correct swap entry for large swapped out
 shmem folios
Message-ID: <ayFr9bWqoD1I-FDF@gremlin>
References: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
 <f28b1f73-c0ed-4f13-a4df-af705ac3535d@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f28b1f73-c0ed-4f13-a4df-af705ac3535d@linux.alibaba.com>
X-Stat-Signature: 6pfwd1nqek68mwk6zfhst8e38wjha5md
X-Rspam-User:
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AA0FC20010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797352818-70236
X-HE-Meta: U2FsdGVkX1/BnnL6cvZU7LvvoWKXTUemzRpOUFpmVKLkN4wKPPsIaYlCuZfSsxiFCroAlQ9eYYUc8x9X5MZt+2/r+nbLKbWnkMYVvY2rr1H8ciWfvvtCtviVg1mHXbR86VQ2pOYJzdyJFKnemoJgMgtN1o9fupFviEESVtcNmqGI4xNsz2QWPXcjLOE1L0QoLNg9KgFGEFoAe2PE63q+C6RfX0g9+G6gNJ63SrFbj6TfpXbVs3wNcPS/8PhAUJpOpUi9uJFUOZg2yR2KtnixNniG6hWirjM7c1dY1yovrLFFxeCS+lCOReXSzCCFatKk0FBGGm/NXxsCF/MEtEf2IDPPq+DKIjPlQcGZ8agrLIbIETclehvslhhtkHvFlMFHaK/K1okTNxn8ibmWjXEQqgZ3Cy8Cd1R9/Q31ucNjWJk8meTnOUodgzZT0/L74WbOrlhg+aEqPSOI/SFwF7MG2/sUn8ItosL1MmZcr2/ZGcBpwMGT5fO5uKw+Uaa5VaELCdv9jwKhIag7IIZ0mPvbReVBdgfapkw9CSVUdruszEMNgNTAXhwQPHF6FHcON5HKYGXBqYxnr45Q/4PCckUVzroOilhqkaeaENFzcx/N1LKtuc8g2PPo5C9vVcbA+S03x0jH7P9iQGCDKIaKL0UueFFPxl6iPW6+lnwFPsPMF1ouYxZui3PFDyczms/9FtQEho8wKZs3UVGF6L2CG1zxvS6wUefGcOvHefqgKYcO00ed990VCFZAKfYGNnHY/2uCthGDyQeClQERMvPvk69vw+hjSJfMn3vXQjzgWyBMTUSv3gAzqU/FMdihlq8+iTO8wqW/4hltD+Jn0wLYKEBpAAO3gha70KXa6DuJ2BqxU9apNTkjhtH2nO6IBPuMnQTLoHF4uDpzsrb9kTZnOsxJ+OFnjvcRgE78IohRU4h9y5zyZuQ/IOcOy+JAUPpCIaeJbHQhXIYx/KHDV40s+Lq
 xhC3N4s1
 Q0+1C46qVHqiI/WtOrTRm9QdfM+KVWc1DoPE6CAzzIejkCOby+PS0SQxvhLODIjHPFljhDOY5LK4NE1DjifNngXste8cP2Fo8owqazpb31xAzdXdhBO8mP+XVBKj1/4O4bgepNvtZWhAylbQF295jl2VUPBWmwz21pvH1+mqGvHyvUGF49VC5Y+bobW/HwOQuLOOOvFUcrzrAJi0TW92i2AP0mR+NxRQirStwpuQHwBwIvPL2lKN2CAPj0tTXgsxCifvxBekKOxZ8KTloCFUAZ1M8bRiRipNxqJP/shtec46XYffq8L3+LMc6AUBSDf/u5bau3RnO28I/iEr6fRSSi2CgxEVqMiYnlxMysQ9LjiJX9gPdTbPDXLpes7k0GjTaiQHrgBljvEW1eaTQd5BLnYUGoRZ4fH7fdvWMqNPRI8DekGkrTX7V4TwnCNoMRvZX9bFS86xTnTlle7Ny+5QQWsgcxNGBjluN7dlHcOXGQLPl5l6FOsfdULLWnvtMbMXxhCe2j+0Bh/5JCV9LfbnWcepKt5WrTJyQF1vyAbbEDYkB84GioyP0XzYaIE82VdaS9PoTxxwXmROjT3dW4ifa0cYUgxQh0IhfvhJO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Sorry for taking a while to get back to this!)

On Tue, Dec 08, 2026 at 11:35:36AM +0800, Baolin Wang wrote:
>
>
> On 12/8/26 4:16 AM, Lorenzo Stoakes (ARM) wrote:
> > A swapped out large shmem folio is stored in the page cache as a single
> > multi-index entry, which however contains the swap entry of its first page
> > only.
> >
> > mincore_page() as a result incorrectly looks up this entry for every page
> > in the folio's range and checks the swap cache for the first entry only,
> > thus misreporting residency.
> >
> > This is an issue as the swap cache may contain only some of the folio's
> > pages if it is partially swapped in.
> >
> > For instance, madvise(..., MADV_WILLNEED) could read in only the first page
> > of a folio, after which mincore() reports the entire range as resident.
> >
> > Fix this by introducing shmem_swap_entry() and using it in mincore_page().
> >
> > This function looks up the entry and its order under the i_pages lock and
> > offsets the swap entry to that of the page at the specified index.
> >
> > Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> > Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> > Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
>
> Thanks for taking over this fix. I also think the shmem-related logic should
> be moved into the shmem.c file.

No worries! Will keep the logic in shmem.c.

>
> >   include/linux/shmem_fs.h |  1 +
> >   mm/mincore.c             |  5 ++++-
> >   mm/shmem.c               | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
> >   3 files changed, 53 insertions(+), 1 deletion(-)
> >
> > diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
> > index f89b4b151133..fecdc466a614 100644
> > --- a/include/linux/shmem_fs.h
> > +++ b/include/linux/shmem_fs.h
> > @@ -171,6 +171,7 @@ static inline void shmem_uncharge(struct inode *inode, long pages)
> >   #endif
> >   extern unsigned long shmem_partial_swap_usage(struct address_space *mapping,
> >   						pgoff_t start, pgoff_t end);
> > +softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index);
> >   /* Flag allocation requirements to shmem_get_folio */
> >   enum sgp_type {
> > diff --git a/mm/mincore.c b/mm/mincore.c
> > index 0fe50f8a7e62..1e4e8ab3bc57 100644
> > --- a/mm/mincore.c
> > +++ b/mm/mincore.c
> > @@ -107,9 +107,12 @@ static unsigned char mincore_page(struct address_space *mapping, pgoff_t index)
> >   		return 0;
> >   	if (xa_is_value(folio)) {
> > +		softleaf_t entry;
> > +
> >   		if (!shmem_mapping(mapping))
> >   			return 0;
> > -		return mincore_swap(radix_to_swp_entry(folio), true);
> > +		entry = shmem_swap_entry(mapping, index);
> > +		return mincore_swap(entry, true);
> >   	}
> >   	present = folio_test_uptodate(folio);
> >   	folio_put(folio);
> > diff --git a/mm/shmem.c b/mm/shmem.c
> > index a5713109c843..cf2ac194df49 100644
> > --- a/mm/shmem.c
> > +++ b/mm/shmem.c
> > @@ -1238,6 +1238,54 @@ static bool shmem_free_swap(struct address_space *mapping,
> >   	return nr_pages;
> >   }
> > +/* Get raw softleaf entry at specified index, and the order of the entry. */
> > +static softleaf_t __shmem_softleaf_entry(struct address_space *mapping,
> > +		pgoff_t index, int *order)
> > +{
> > +	softleaf_t softleaf = softleaf_mk_none();
> > +	XA_STATE(xas, &mapping->i_pages, index);
> > +	void *entry;
> > +
> > +	*order = 0;
> > +
> > +	xas_lock_irq(&xas);
> > +	entry = xas_load(&xas);
> > +	if (xa_is_value(entry)) {
> > +		softleaf = radix_to_swp_entry(entry);
> > +		*order = xas_get_order(&xas);
> > +	}
> > +	xas_unlock_irq(&xas);
> > +
> > +	return softleaf;
> > +}
>
> shmem already has a similar function: shmem_confirm_swap(). Could we reuse
> it?

Unfortunately not - that runs under the RCU lock only and + reads the order
straight after the compare without re-reading the entry.

That's safe in shmem_swapin_folio() because there's a later recheck under folio
lock, but obviously not in mincore.

This is also why the mincore stuff has to be done under the i_pages lock.

>
> > +/**
> > + * shmem_swap_entry() - Look up the softleaf entry backing a page of a
> > + * swapped out shmem mapping.
> > + * @mapping: The shmem mapping.
> > + * @index: The page offset within @mapping.
> > + *
> > + * Large swapped-out folios comprise single entries in the mapping spanning the
> > + * folio's range, so account for this by offsetting into the entry as necessary.
> > + *
> > + * Return: The swap entry of the page at @index, a swapin-error marker if one is
> > + * present there, or an empty entry if it is not swapped out.
> > + */
> > +softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index)
> > +{
> > +	int order;
> > +	const softleaf_t entry = __shmem_softleaf_entry(mapping, index, &order);
> > +	const unsigned long nr_pages = 1UL << order;
> > +	pgoff_t offset;
> > +
> > +	if (!softleaf_is_swap(entry))
> > +		return entry;
> > +
> > +	/* The entry is that of the first page in the range, so offset it. */
> > +	offset = swp_offset(entry) + index - ALIGN_DOWN(index, nr_pages);
> > +	return swp_entry(swp_type(entry), offset);
>
> Logic is correct. But shmem_swapin_folio() has similar logic. Seems we can
> factor out a small helper.

Ack, will do in v2! Which I'll send out shortly :)

Thanks for the review!

>
> /* index may point to the middle of a large entry, get the sub entry */
> if (order) {
> 	offset = index - round_down(index, 1 << order);
> 	swap = swp_entry(swp_type(swap), swp_offset(swap) + offset);
> }

--
Cheers, Lorenzo


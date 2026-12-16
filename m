Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7536606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnMRGotZ
Received: by kanga.kvack.org (Postfix)
	id DFDC96B05B1; Wed, 16 Dec 2026 05:58:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAEA26B05B2; Wed, 16 Dec 2026 05:58:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC4206B05B3; Wed, 16 Dec 2026 05:58:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A44CA6B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:58:04 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2C3BEA0EC1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:58:04 +0000 (UTC)
X-FDA: 85549546488.07.C26E809
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 7FA65A000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:58:02 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cnMRGotZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797418682;
	b=QG+u/+P4785nQ6dypFA7R2laNzAOsrXDj9MpsIwoSLjygzKc+pF1rnRMMME3QVtwoS0aOH
	Gz77c4EWt/58hkkIwhvH/HTt1cMXDHzbpn3DgyhuA3Tr4Z9DFqfxybCQ0hSj0Eeb6RwCLd
	zK6RjnzE6o012Cog4lanTgwba1FM1oU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797418682;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S5hON4vL4dPGMs+sk6BeSyOHXUm2dqbjZfIzsBD0coQ=;
	b=1h1bTGlC/Oog3KqDsw4mWzKizBSx9WNv7sDgFLoyD9CHe7FmdE2cRgYxtdRCnLwNhjPE2M
	XQDIufShLf6HAnr3E+DYK4h/fhjEkC79I9XCz4EurwNDU+qmn/2/LKn/P84N4l9bifIAkk
	+SzVMXw39iX2LNZJwbLXXDxaSPxlizA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cnMRGotZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3A7543EE3;
	Wed, 16 Dec 2026 10:58:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247CF1F00936;
	Wed, 16 Dec 2026 10:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418681;
	bh=S5hON4vL4dPGMs+sk6BeSyOHXUm2dqbjZfIzsBD0coQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cnMRGotZg2iyZdT2q21WQKDTNWWAAL0gti5oh5SA5THngIYFEQoYSCygauQ0q7ZgL
	 HgVmHnwBnTx5q5NlVUEOLi2KHHTCaF4Ria2wbENxyFS/VqAJhLhZ/BhME+NoKlDvJG
	 oh8GdkYuc14EhDvXyk+EYk8/Y24SdXE+2htSELA9ID4SvMuTs6IBSrb1AJgLaVRLUK
	 AjQyf7zjbYP14U2r8EtJjV8RE5pl3bFgW9XvCuAP4u88dHPpXnZ5e0ijSEYfChBG3f
	 p4Q1oDBW0E/dfUwBRnlr4Yahn+o4XQq1FuTYx55SkzDb1p5ei97nqswfNFMNCPXwq+
	 cA+bXWzDJll5Q==
Date: Wed, 16 Dec 2026 10:57:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, stable@vger.kernel.org, Rik van Riel <riel@surriel.com>
Subject: Re: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
Message-ID: <ayJuigGTMPARjoVd@gremlin>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
 <32098079-8c15-4a07-973a-f5fc52d50409@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <32098079-8c15-4a07-973a-f5fc52d50409@linux.alibaba.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: hqiromgn41tj4ahy9cfjk8i4iqd1h9yo
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7FA65A000C
X-HE-Tag: 1797418682-425454
X-HE-Meta: U2FsdGVkX196fwpFqUokhUd5ir3corPmKnX+LL1PWewmeoOVlWd9rUhdBZIAbhroMBPy7r7uQZcu6zT3tqkw4lTPDmrMBsSMbrnKKgY/8Bn3Cps/oDYAylBG+7fPio5988Px51MSMnnXZMzfrdDkq5aXm7zchvIWeAGiGPe1XN7RoDyL4zetOg6Ep2NzJWSxGtduII7/lPuuNZYSmnk89Ku7IIFCFaLJ4raB5/1iU3xeDEilNRBHY3sds7QDwPn2d8oflN79DJ8CsnSAuh/ALoHl7R0bSPd0gAVDAjJJvI1fYUu4ZfSYGQ3rMsj+gZ3rY9LoG9acX17M57P4W+MuLFf2kwejra0M/fn7uBD1yctUijB05GqkwzFiQmUKWmJEzh9T1dR0aOPkbEj27mMtQE9G5ysOJ1tJroaFPgJ9PyTg9t1pqBB9+nMADseTUulQtqUV0Y6AWUknMSHt3PAWuDIMvr16h0QFJ7aBcxrglOy0b/qT49LipmUQIBEoHfHsohtYVcdQBFi+1G8oUvFPWIuz/GPOZoDi5CnkVhmKkJLjrL9NKVxZHfnW2wUnISoD17KTG95Jpn4l1Bk5ZYlqXkBKbwW6igCz8eU0cJueJl3Z1D2OEsqJtImeEJA/t0aRTJLrew1aYe+Lp/k4SMTlU44/G556euBsc1o975+7s7fooQijYXtWNH4jfnAMUKEzk0JXn+D5zrvfV2v69cOPR7ZgrpvGSMRzDVvj/s9A5Xg4NK/5iTBvgTxmfyd1y94EOyyDaH8KMypbztVNcgE9SaDHphkN4IPICjdmNiCa9XgFInZyIsuwOZV5BGilfjwp8cn1/tg2dPISJlKtcNS1b9EM7OrKNYtfIsJI7XrasK06CsfHupLr7xUxIyJAeBuEiBBijE25PNYoKUqnwtG0hTnJcoFWB+mrS21rQy7G6eoihVrGt1Xe8HSJ8QBxh+Whqh9HN7UY+9WhutWeBKt
 RJGWUAs7
 56D5xZr56A9+jJ11QLQKmQkTkjlQKp58JNzK3/bfNhFC1BiNqifGd3MqnA44x+biprhu/JzRsPGjFONrwEsKP4Vc1VLuYPKHj2sAGeEOp8R4JwVfTQCwUnPCS/aOAw7TxLp2mbrmav4v9A4igvIdqSIYRv9x718pY7UIHvB1sO+9zYDS8/MHlHb+4D4OHlJsO90YaEVI1LgJ0f4yh9EaT4OoGfQM1s+z0YwD6xYOLbAF/d119VQLcCA/Epd+v+TFJ1xSXE6l5aIhWHefs9ZP9Ks3RnUfh4Kti6J9gTE5Z2r56XdTk1FlhTJTdS5eB1PXihI80XxwuUpLpLoAv+qSdDXfC/l9DuxdlgGC+s5AtH7BaOS36hTC0CxwU001IMVkLi4c6Syj6nqXmbpoU2vvSXgVadUkRu7j5/g5FnH8IprPscDRw8jA0serE9/y1iOD8W958SznXOsZMCtecK3Y95y8VaqsTbfhi4RswRZpeCLyAwGAPvt0Wd/K0nnPeqtatLUrEI00RnugHRhxar7rqQP+lprHVcP1KMJTP0TQz3fkTkValofOGfFgBTJR32nZ5BbqxffllT50lVIe9DIlRv3spTs3syplGH23N2cwhins4U/RJstV8W9ngrgf23kEpoW9nUI/NxJvc2d42QGPOLn/cT9u9jyRNC/wyRcjRneJXWC6SKRso3b3Mkg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:34:46AM +0800, Baolin Wang wrote:
>
>
> On 12/16/26 12:46 AM, Lorenzo Stoakes (ARM) wrote:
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
> > While here, de-duplicate shmem swap sub-entry lookup with
> > shmem_swapin_folio() in shmem_swap_sub_entry().
> >
> > Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> > Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> > Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Rik van Riel <riel@surriel.com>
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
>
> LGTM.
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Cheers!

>
> > v2:
> > * Factored out a helper for offsetting into a large swap entry and used it in
> >    shmem_swapin_folio(), as per Baolin.
> > * Collected Rik's Reviewed-by, thanks.
> >
> > v1:
> > https://lore.kernel.org/r/20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org
> > ---
> >   include/linux/shmem_fs.h |  1 +
> >   mm/mincore.c             |  5 +++-
> >   mm/shmem.c               | 66 ++++++++++++++++++++++++++++++++++++++++++++----
> >   3 files changed, 66 insertions(+), 6 deletions(-)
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
> > index a5713109c843..783e4ac07471 100644
> > --- a/mm/shmem.c
> > +++ b/mm/shmem.c
> > @@ -1238,6 +1238,66 @@ static bool shmem_free_swap(struct address_space *mapping,
> >   	return nr_pages;
> >   }
> > +/*
> > + * A large swap entry is that of the first page in its range, so if index points
> > + * to the middle of it, offset it to get the sub entry.
> > + */
> > +static softleaf_t shmem_swap_sub_entry(softleaf_t swap, pgoff_t index,
> > +		int order)
> > +{
> > +	pgoff_t offset;
> > +
> > +	if (!order)
> > +		return swap;
> > +
> > +	offset = index - round_down(index, 1 << order);
> > +	return swp_entry(swp_type(swap), swp_offset(swap) + offset);
> > +}
>
> Thanks. I like this. :)

Great :)) you are a man after my own heart, then! :P It's always (genuinely)
pleasurable to see an abstraction make the code a little clearer/less
duplication.

Thanks for the suggestion!

--
Cheers, Lorenzo


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06475606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYZRbnIA
Received: by kanga.kvack.org (Postfix)
	id 0FE266B00EF; Wed, 16 Dec 2026 11:25:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AE406B05B1; Wed, 16 Dec 2026 11:25:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDF386B05B3; Wed, 16 Dec 2026 11:25:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C2F2F6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:25:54 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5362AA031E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:25:54 +0000 (UTC)
X-FDA: 85550372628.09.F97A0C3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 925F61C0017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:25:52 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kYZRbnIA;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797438352;
	b=NFp5oT96BJkvXZORFWWKGcW3XPNBxE6sXEZS9n2msng+Ks/nzjUaaIF9ISUhapv/xmW7MY
	P+GOlAR37j6iA22qz+osDT/I9S31M2BLlPWoUIqb9Dl9eWWbJrxS9EXbNNGI06G+ypIuvV
	7M4VvcXYoA01UJDai1+tH4m3iAIBcwc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797438352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K7Ik50uVGpC+zcwo7ypRCQBLr7vqdtvCk1HPdh3rdTA=;
	b=WsHcVldVMm9ySySDcQz8ahztFhdXGiV12BqxoeIcb1pjXBC/yh3EAj+mmO5sfcjsrj1P03
	IHCnKNTuoaaderKh02VlNRZdyeHjksqj3cXQ2UvNBC90XPuMC31q0Jx395f7174ZgvClFN
	/ex0p94OOdw+nhQnYWiKXdNeekApIa4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kYZRbnIA;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA86C409AE;
	Wed, 16 Dec 2026 16:25:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81EFE1F01562;
	Wed, 16 Dec 2026 16:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438351;
	bh=K7Ik50uVGpC+zcwo7ypRCQBLr7vqdtvCk1HPdh3rdTA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kYZRbnIAaDRnBEkDH8AwvdVU1MyXSof2dvy3vY0wjhpcWthLfZ7CSPt9prLekcxZr
	 L9IQPuwhcqh92aJxHq/tGKBtPrFyeJMvN0l6frJ4/hemJuJQnxHaA8kxUM4E4fFRNL
	 YyDLc7Uz5f1xVJYrUobvlDYKiMATqG/EAIUCVM4aDgI26qqrCGi1/OjPMcGo8qZNxw
	 vGr2oaGvbmWJ8czotZEn5PLNl0ult5bt2RwcVtQ+dHhorH7ykJiBCrTsWZxCLHm1Pw
	 MahCayuCp73V5Izu7TBQu+/jeU6pRJgfLS2E419tcYjQGQm9dWBDHC3q12cL8wqfby
	 O1uX/nCHcsfkA==
Date: Wed, 16 Dec 2026 16:25:42 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Alistair Popple <apopple@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
Message-ID: <ayK61Dv2ranPSx2A@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
 <179737044096.1830275.8311621630636361233.b4-reply@b4>
 <ayHG_6L-wsbC3LEi@nvdebian.thelocal>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayHG_6L-wsbC3LEi@nvdebian.thelocal>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 925F61C0017
X-Rspam-User:
X-Stat-Signature: r3yeffsic9u6qfyux647sqtazmbp3pui
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797438352-428558
X-HE-Meta: U2FsdGVkX1+iG3bHKTkqh0lb3TxvJUNzAuTKqZxUo2UaRcFj24YGYFZgfh3GeylRkvOqOeEudqyLh7f3sV4h/PUcUqzXDlj8ZGwFPucLm6uE1B0hpjcSyHa54Y1GrfFl3hTit+ZM0ObLvgk8nF6XAhe+/aIjKZhw8ZWw3YJ5c1DGHVznWCemkxH0mOoI0dVKY417jUz30y1eaLSJxaWk8M4vyjhOMiHrp4ic6If4f9mwofXiPS3Pz0C2Gq9suzAUMGHwVWWbpmey/RaxQLnhKfTpFJKHpZjTmg0XUsK9ByKv9AABXMDFwFnrCNPCWerLGx5ayuHIEjj0WEFRCqg5jjqCjZ6U05bOXTE1xhxvMbBRSZgehoBpacYIj7NQJ+Kfq7tzSfQKc8kVwk1Sl2EA9Z+bY0Tn8bjnO5qfVWDdPasviept0nVbo0xqo7pllyeVRBtGmcQn7P8JuzCvn4UQlVZnmufN9YVFK9PqzC6IshowSxtovLxymRUQImsBbSmflIm7ka7BqXUlSJ2wQXMmYoi0AVVLO3tE1TGOZGGsrtOgmUpukavkvaLoEtnx8Qfyo+oiA7aK/X4abx05kvt/VKc3z7voOSm0jSxPc01WGT2Z4fZP1WKQbN9GHEghcs8LaZQmDQ4rR1DfObUp0tDU7p+kRwUqz+/UBefBW9ef+DDK4dFFoYQS+VrD/KYGzjcI8LeCKB6kJ7uCmhhko3hrv689NTHfaw9hGv1OKzj4tna891/dtzq0BeCNiOovAWU4enbADeg57A+A3IanVr17SzJG6uJoAxZ7nwxRc8AYAqY7+WcQ3v3ICltiVUpE2f6kVuTasiaX3HvyONLgBn7yc9ljEp4oKIqzOnmkGLaDaUfWKjeqv3K7XNGa94yr17KoYrZxLfoOpObl2P/DqH3rbWDDGXesePwVxrAm1F1RdPegQYEdAMBnWXQz7jQ605MY3ZVP9y0wLwCIA9JjQbg
 1kqXOCbO
 q7z/fC+CnPwtKaBop3QD4JpdhNEVNejgxSShE3ea4thO+qmBafQsK5Ki69ITFkA4+0Ud8Ha8+Gk0KRPvPcz/f8nHZslqPsn+/RNquHG3sPhHsfPDdJIggo8iIThfmCOTDGhqy1B6jxkMUv0LzxP4+v3cc5pTf3ooRn9LoN325I9NF+GvdFjWTGwLeizwa1blNfyATgv7NXs8sjgmmuynU/UZ0khgJwuEojt1iMT4zDR1RadGYbmLHyPItuJ0z8m2qMVVYli7Z7CHW4HmDTpc7dR85PlmMx/c+Im4yHTvuo5aOmkb1beZqcYvk+b2PaL9tgPfY65Ek+z28SvWY0HhXao94PjR3OrKHQNhxKmZzLzUrDDQI9GaHK1HrSwkcdxYrbvQZmnuuqDefgjdQVtWoHuugNpQM1dGhxUONMH+ZWN3MyEYGlZStD0lQMiY1n40TcVV8fka9eeNTEtkSQW6C0RFkkM0jlPpfjGlU4laIiy+9vpntKxLKlzv/yIuZgF+bsuk/DKfyT9WJ7fZmLJ4NAE21LQteMmnkCIN/IKZloeFdYmOPwkC9VEuizHQr3CFbORH3iwDwcjtHwVtIKC1J5zhyqvhj+VclNh6rRVv/bAwY65j6lfHbAiEeuRsBMQk96ZOO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:08:32AM +1100, Alistair Popple wrote:
> On 2026-12-16 at 08:34 +1100, "Gregory Price (Meta)" <gourry@gourry.net> wrote...
> > On 2026-12-15 15:47 +0000, Lorenzo Stoakes (ARM) wrote:
> > > From: Chris Mason <mason@kernel.org>
> > >
> > > mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
> > > for both mlock() and munlock(), but mlock_vma_folio() only checks
> > > VMA_LOCKED_BIT.
> > >
> > > So when a folio in an mlocked VMA is migrated to device memory,
> > > remove_migration_pte() mlocks the device folio via rmap and nothing ever
> > > munlocks it, leaving NR_MLOCK too high.
> > >
> > > Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.
> > >
> > > Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> > > Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
> > > Signed-off-by: Chris Mason <mason@kernel.org>
> > > [ ljs: drop documentation change, trim commit message ]
> > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > ---
> > >  mm/internal.h | 3 ++-
> > >  1 file changed, 2 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/mm/internal.h b/mm/internal.h
> > > index 7f360bb2b6ab..823b35ab638c 100644
> > > --- a/mm/internal.h
> > > +++ b/mm/internal.h
> > > @@ -1008,7 +1008,8 @@ void mlock_folio(struct folio *folio);
> > >  static inline void mlock_vma_folio(struct folio *folio,
> > >  				struct vm_area_struct *vma)
> > >  {
> > > -	if (vma_test(vma, VMA_LOCKED_BIT))
> > > +	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
> > > +	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
> > >  		mlock_folio(folio);
>
> Makes sense to me:
>
> Reviewed-by: Alistair Popple <apopple@nvidia.com>

Thanks!

>
> > >  }
> > >
> >
> > clanker test said we need a matching check in munlock_vma_folio because
> > of this nonsnese:
> >
> > When an order-0 MEMORY_DEVICE_PRIVATE or COHERENT folio is unmapped from
> > a VLOCKED VMA:
> >   zap_nonpresent_ptes()
> >     folio_remove_rmap_pte()
> >       munlock_vma_folio()
> >         munlock_folio()
> >           folio_get() -- +1
> >           queues it into current CPUs per-CPU mlock_fbatch
> >
> > Subsequent folio_put() in zap_nonpresent_ptes drops refcount to 1 rather
> > than 0, and free_zone_device_folio() never runs. pgmap stays pinned.
> >
> > seems like we just need matching check in munlock_vma_folio?
>
> Agreed.

Yup, also agreed :) doing this in v2.

>
> > it generate a reproducer for this so it's legit.
>
> I read through this code and it looks legit to me although the impact is worse
> than merely pinning the pgmap. It's a memory leak that means eventually all the
> device memory could end up allocated and unfreeable.
>

Hmm really? Claude says the batch drain frees it in folios_put_refs(). So could
just be a long time, rather than permanent.

I'm not arguing though, I fix this in v2 by making it symmetric :P

--
Cheers, Lorenzo


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0193A606A332
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnM6XU7n
Received: by kanga.kvack.org (Postfix)
	id 147AE6B05B4; Mon, 30 Nov 2026 09:03:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F94C6B05B5; Mon, 30 Nov 2026 09:03:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00F446B05B6; Mon, 30 Nov 2026 09:03:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CC1AF6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:03:07 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3AAD7120A85
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:03:07 +0000 (UTC)
X-FDA: 85491952014.05.B135FC6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 595B316000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:03:05 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZnM6XU7n;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796047385;
	b=qUa0uTBL/II1/JDbSqHn6MZWwTLo7+pNhpy114uN2CW2zkLAuBSRmSIjb9N2ZRuMsz39cM
	xJtLUmQoJbPusgQLa/v9Mjjh+ByMiyWM0djXaZC1reWC3tRqO2fjVUWnYCf7hlQ0xVJITC
	7LOILFG87b+b6lKn24Kuqhs0fG9m8qQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796047385;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eD/z512KJFkMdwLb1AtuS/dZaxt/Oxg7ARIUduFvD9M=;
	b=XN79zvAuzzXKDdI36j6ZoNGYzLrZXw0xlMIWZ+h4bYkVYJ72QyZM/3znu1ohvsg2R9nqeL
	zHCCsQq5GwdYPxbQI/khHc81qYNpZR/EZznJBXki5tk8zwGW0scr/zzhUP3bGvm4B1gFWa
	z5hrjpqkbH4m65apjzLiWfOCVZ2bQIY=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZnM6XU7n;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A5428620FC;
	Mon, 30 Nov 2026 14:03:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A731F00932;
	Mon, 30 Nov 2026 14:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047384;
	bh=eD/z512KJFkMdwLb1AtuS/dZaxt/Oxg7ARIUduFvD9M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZnM6XU7nIcPSbkjzEdHIVHmOqndZ+ePCRS8sT8POK1brKgPFnmZ/y+chaC10JTkEI
	 fhqMMbWxqjOra4HTP7K1OWQr2ZQnv8gTbiSHQNGNOCppxQw7sz6tbsbshBwtyiKkI2
	 GX7x6gLIRn25bG27GBhFg0eHHNkimonmiGGBrgyQ68FuMK75iK9L1oqxAwfesTp2L5
	 orrAyaql1Nuz8T44LafkKUzQTvh1QPUkDGcLuEtRbryQB7Knz+tfbq9WrMTHx6Yyr5
	 Ap1TUsYBw8UN/YmZTBA+dYkVS0dBysagvM2+fs7+BxS8h84JIWLNQnhV9YF4vsiWRa
	 Wa2WlU/0zpsKw==
Date: Mon, 30 Nov 2026 14:02:53 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Pedro Falcato <pfalcato@suse.de>
Cc: Jan Harkes <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, 
	Andrew Morton <akpm@linux-foundation.org>, David Rheinsberg <david@readahead.eu>, 
	Hugh Dickins <hughd@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Rientjes <rientjes@google.com>, 
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	codalist@coda.cs.cmu.edu, linux-mm@kvack.org, Andrei Vagin <avagin@gmail.com>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 2/4] mm/madvise: don't declare OOM for MADV_WILLNEED
 swapin
Message-ID: <aw2B8a_ySO7OE9xp@gremlin>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-2-e46b2b1eb435@kernel.org>
 <awn_JzICZBkxK8Qn@pedro-suse.tail5790ac.ts.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awn_JzICZBkxK8Qn@pedro-suse.tail5790ac.ts.net>
X-Rspam-User:
X-Rspamd-Queue-Id: 595B316000F
X-Stat-Signature: qxqojspixxiqnd513qy6fi7w8brg1p4b
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796047385-770208
X-HE-Meta: U2FsdGVkX1/E0ritZwtlWd/S6mkFPCUZ43KfYCV1xRtwHCs07no51STHFX2J4rtQFHYDy+Z9x6Kw4BZiWocJHV7muGjagZv44fSnKdP3XsXAgKW6OzT2yDXPSgrPIEkr66KGs6OhAMCEw/xuQD74xZEO8mnQ7CkiPA8I7QYCDligCsVQ49es3Ux1pegvd5hbIV8R4QfR1N8B8o903xJoWWEDHyiRxb5Ic8mj3cItXTRrRro0dvof/NU9DdPWgEQL1SXkc/TfHDNehczt4BuSfAE6Sxo19/q8uk/hHkIHKM5jByso0DN9Gc/8QEy9ysPo95tPTI70gczLsqQYAHbopSrvzE2zcwQ4KAi8DD8vzeKuWY99MJCfM/4uCZnaLzHHOZL9oq5BbWb9L9Y88PZyQAJn40qzn3n1Ca2C78nfbhS1FGGP6afYzHS+Fa9m+KGcB4fUSWWA8orqHFVeSmZdJXZSbHMmsq6VcLETfRnq0uSF2v16mXOD/7CoQAV47vgHO0JPCc34HODKiK4rhbRi4Y8WhBOf47uEmIipVan5N82dMjdkGlV9EBrwGG7ZZb2hn+fMpjQ+4rvqWpXjBqfIOjL5QBH72ld6nxh7lMcy0+m2h9qVv1C2sGVTazsDmuxun38NVq09qzMQuHcBwh1ZPPpBluplgOocRb53eLYHfZssisTJaC7nZPCjV2dajWhzrtiWcssSqR6qUITN724aFIIliZVo+W1aYiwZWKJNP3ouuGRZyJz41+NHb4wgcw0DIEeWnDGvLWCOYv7oYxZ/uR7d4JjghyqIR2Y9/7PeDtBtwQBdyGHwbx7nu9GPOI8wveR2OBRXQ44UE/UQVUMDHkIErCaOxdA/EuWZDfvC3I0x0CGXwX0MeIV8iAvI0n5DsgrzpQD6UWy+FYz4H/+PW3QsMFKydaZ3dJPhhk6vEMuLEdVOjW0tJfuXT8bSGJ3yosPnYQWEXDCdLY3/74Y
 dtRGwA8B
 8JpMuIux2stvCwF059OrB5IfCmhqbBLcaYP1F4cKNh5Dj8E8jQ1L6L30owWqYXjO3V34QcdN/UGlrMb4lg+4Cqw+N6yFLNV0TOKG2Tzt/TFlcpddz6sDTbRlkbBuybnFTH4hhPi1I3TcAwcy9hv1HFfJdveRIkjVFY5Mz5kDHIO0xbeacCH0HyIJ+8vnUUh57p2myKsXPdaRHKoZsscnxYRu9N4gA0CgbcNK5s0ddFrA+nRSFwMv5qgE+RlM1spugM3b0RbMFdabZa3J9+3PLul6yvGnTn1wY8Moh/587Pd8UQfG/R3uYtPB9FMX1J8p38+EBbA2+53k9Ttpdo1zsaXIMPbOhCtFpF9p1/XcJNpIo5slGB2rVj3ekCThHeHqsW4AAgUWLabZHDYmgx6wBhDmBOLyBW1jaL/iXeNP8SA9iZ0ySOKQAveaSbp3jeLOXQ9Jex3qNohCKw+YKQZdxAMxtTtJfmLxr1TIm4zUj0naKNYBaMdagQXw0ftTSqXziv26B1KNvjPVvlvsxb8uHANWueASwgvxnGKDrzYpOahDTHyc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 10:14:39PM +0000, Pedro Falcato wrote:
> On Fri, Nov 27, 2026 at 07:45:41PM +0000, Lorenzo Stoakes (ARM) wrote:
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
> >
> > The charge goes to the memcg of the swap entry, which need not be the
> > caller's.
> >
> > The fix used here is to allocate with the gfp mask of readahead, and to
> > flush the block plug when a page fails. madvise_do_behavior() plugs the
> > whole walk, so the swap writes of reclaim can sit in that plug. Their
> > folios stay under writeback, and with no retries the rest of the range
> > can fail as well.
>
> How about we don't do that? Something something separation of concerns.
> If we want this functionality (and we very well might), I would suggest
> we do this in reclaim code itself. Something like
>
> blk_finish_plug_or_flush().
>
> Because I really don't want to set the precedent of making every direct reclaim
> caller aware of block plugs.
>
> Either that, or we let it fail.
>

I think that's follow-up stuff in general!

The block plug stuff is pretty grim overall...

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
>
> Aside from the above:
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>

Thanks!

>
> --
> Pedro

--
Cheers, Lorenzo


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11AF0606A6B0
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLjp6qUc
Received: by kanga.kvack.org (Postfix)
	id 340506B05B5; Thu, 17 Dec 2026 04:54:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 318476B05BE; Thu, 17 Dec 2026 04:54:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 254A76B05BF; Thu, 17 Dec 2026 04:54:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F2F936B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:54:02 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8E7161A0252
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:54:02 +0000 (UTC)
X-FDA: 85553013924.25.895E298
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id EFBFAC0002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:54:00 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GLjp6qUc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797501241;
	b=FB4ghXGlOXcGQWD6gNYi3ZQ6Wj4LHQ9nY99WccxYbhvhpDLK63aNAuuwVRy1FXNDjHSFY0
	JZUEcr1Af++fDdM/0A2LPL1kD/NqPDUUhq/clxGTyC33uqHNRr8XY6VE5QfxNRMtNkC02U
	sbzfC3S1t0n50YTdudfr9ZM7i/jUpAI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797501241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6w5Kh+25TKAM/nnsS7hoEwRdE57s2icilRCOJxDMyn4=;
	b=F8wftv1UzoN4naVZxHhWeBRmoIFPKnpEv3bhDLA9aTiR7VLMgWLH6vwjooCI2xDvfva8D0
	jJxViO+RkWgIyMWDPz4eCZTNWno5w2lhjkMEXNeRLohnq5dh2ZTSnw+oDSwuz3UaVLd6l2
	/TFj0XS4jjp35vbL9rWD+dDBxoVj7Mw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GLjp6qUc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 349D1620DF;
	Thu, 17 Dec 2026 09:54:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9178C1F01576;
	Thu, 17 Dec 2026 09:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501239;
	bh=6w5Kh+25TKAM/nnsS7hoEwRdE57s2icilRCOJxDMyn4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GLjp6qUcC+buQCB0v40OM8cok21N3V+GLaLXv0E3KenMaVpBUKN92zpKvFQdc2hDw
	 ZDLB4Emt5ipq8kj2o/YdwqsZkh2o+wzbu0KdVDTYbxGeHx8Ua4IAzC6TyGJ6HYt0Yz
	 Sqq/O3hSwwfdlJ/ciKgMsMtvPBs2RknQVkILRhHU6ILLcrA9ZbwViXxUiHIj/2ThwC
	 n1G5N7vIhNWC+W+aLJ6qIHQ89oqDwcxWp12JN3AZ/WzSd56KKNK8t8EoocJUOxvBFc
	 u5cKjlSUhoBMXYA+YgzI0Lel2mnKpVmZtCBLfGkl7aaqNGc9f1rsmCv4q233mOrXBD
	 q45v4OVkAoylQ==
Date: Thu, 17 Dec 2026 09:53:54 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
	Manas <manas@hacktron.ai>, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
Message-ID: <ayOxH_E7Q1cfZIoc@gremlin>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
 <bdf95ae7-a433-4e7e-8cdc-b8a5ad3304f5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bdf95ae7-a433-4e7e-8cdc-b8a5ad3304f5@kernel.org>
X-Stat-Signature: bs3zos3tjgxe49p3td5wqjcf3h6m5m3m
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EFBFAC0002
X-HE-Tag: 1797501240-296309
X-HE-Meta: U2FsdGVkX186KZhD7i75bEDmFmhmoV7FUr+82ZTID/8gDtjl3EHydWY3yRntnsbmjgQB5HU8q4nYeDa5aN1R4sntVcK5sF/Y509uQU0waEQEK7cV1G6HY1MfIE7aCKDqOfo3j1GE/jRjOdOT3dWIj9pBsP3eFoFpARhdZfYVEOTA1rndqlC4FJnV0jqMHzlSih53n7pNaqvfUeC9OVI3Zz9BqkAWvU2E6bZeMspapPd/doFG14YdDyxcrjKxC7gRKrf3C+CPWeqpvYp+LFc8yaxbRZukUOy7cIQrqKrS24Mrz44S/pscOB3ECfEgFkXFQXRKUjyPpLFWhxP2gPLeq1kR4GtgRO4LazbVSB4HBJ3b6j8vDVRxOy5PLK+PUfveHC+lHMFvokLK6zcaur/jfoWfWq0NJNKUV72dj9Sn0EfCym9atwSgbUkPdYbhwwm/tVT1N96ZgPySrzTHnW6Hdavod9iRhVphz5uMiVosMJ6AAb8uOGZuu1VaGcntMkfBeKBkffnZbwLtduXdZO4xiAn32o/0PQysmb5U6ILAh1Lze6/YO4mLiKFaVaOyYJB4dAsvAvWDkdLPDLvKtQdOghP0ywQ19ZVeOZQqnRhBtO/wTCpa2L3of3yhBDrp8bQVVCKXAX3P/ys5341/eyk5EuyKXqrmQcC3SQ4swr/qMoHFdKJ6Q74/xTEN2EOvg7HRwJpIEdvlvzwgggJCjEp7ZBvUcvVdnmMvBatTgY8GNYVJkGRLsjXnfto8NelaQZx10GZfWF1ZOY9CYXfXmYG8txPdF20eCJ7hrF87Kvydc4+O2pACkC1tMci9nc+flPWbWubaSBK2gbXGi9RD6IlllQulxtFxra59sHWezKniyLESzEjaLp3b+z8bwRZIpHHaxEJmlA3aspojob1ygAnKGSz+Ns6zHAFUWEOjVDpBErIq2g1G4XMtwXkpBWMzHvQfC7306e27uqnhCaqeIj0
 o3IQ+v6B
 sk84rx/OWUpSQXESP60EMLWPRNtvsJkKXxIQzchZqwXFcisfr36GHcgthv8BMUMWKv+2po4u5jc2jdyVe32z/R11PjfJM1287sUKGsL1JLQgLtq8cooLswORHQ9lmUsQzwDFuegdTdbr6n2DC1GuU4XNHmFBdWetrf0Du0NAm5R82nfciYDaV0P87POg7r4KxsGo50e3689GflrzP206r/r8qgkhk/7rvj1NClsBcAPeSwzqEPASrz/i4d0vO9bKFb//TvKJR4HOLZjQdx0XeB9UCnztKMBNgc1whd/nGp+K5eqg3tGkSN+jPg4fZtHm3/ueNwhMt3Mfe4NPtKrS3rM6tiHtTttTtvsra3kfqdm9RxbXibA+eIgjt72xcJzzwOq9D8JoKgQzFSy64SXkOrO+Z+tcYFJ9sIRho/K9RAeyQYqaE2q5LMChiEWMs72cXL+6MejfjnSLFe6CTpQ4nHHhpHmNEXzIluUaC5phyYd1OE9vvugjNprmtLqL3mhukaRzbQYMadNdXwXuNpj0QcUGv6620aIwVY4S9eHkGxS3JKYg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:29:56PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 17:26, Lorenzo Stoakes (ARM) wrote:
> > On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> > child, leaving it unfaulted, but retains the parent's page offsets.
> >
> > If the parent VMA was faulted in and then mremap()'d, this violates the
> > invariant that an unfaulted anonymous VMA has page offset equal to
> > vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> > should the child VMA subsequently be split.
> >
> > Reset the page offsets when clearing the anon rmap.
> >
> > Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> > Reported-by: Manas <manas@hacktron.ai>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  mm/mmap.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 7618e72766a5..0471c8d41b71 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
> >  			 * don't copy pages for the current vma.
> >  			 */
> >  			tmp->anon_vma = NULL;
> > +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> > +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
>
> I was briefly wondering whether there should be some anon-vma reset helper for a
> VMA.

Yeah at this point I wonder if that'd be helpful actually! :) Will chase up next
cycle.

>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

Thanks!

--
Cheers, Lorenzo


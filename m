Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97C11606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nz95g0U5
Received: by kanga.kvack.org (Postfix)
	id BADB16B05CA; Wed,  2 Dec 2026 02:12:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5FFF6B05CB; Wed,  2 Dec 2026 02:12:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A75A56B05CC; Wed,  2 Dec 2026 02:12:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 85B756B05CA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:12:27 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 16256A01DA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:12:27 +0000 (UTC)
X-FDA: 85498174734.30.C3D0581
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 78C3540007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:12:25 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nz95g0U5;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796195545;
	b=WmcppBnCZMucnXr/KHxzM8RPgELvzwoRrrTTjTSq9hognKHY7HyE+Vw6LucylNhp2LOPCB
	YfBflDmNJOyU6NXK7iXYzs48a91tNoNByQFKCl6Ip0WPJEr3gOlBhrC6FZuQLWdU4xCCMM
	Ij43QGrpRuVc26ldJfG94/3UflXHeAw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796195545;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xElCjEwuGJho9BUBaDYueq2PoJGB2Qt7s4cENvLE24g=;
	b=e3n2zvrEHKvv7uozUaS1We9Usv7s/jSmuqjPieh+APIFcEkSHvLgPHZ81rJ37t/mWn9sft
	4QD1o4DDUUSAxPH/GpnX+xfw47acIPDpwV45apaCK7WyUXcVzHO0lhcRPZUYCuR2la5vM1
	g9I6L3jTd0BEYTbmvZNutQm/IjJBK0s=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nz95g0U5;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B6B99620AA;
	Wed,  2 Dec 2026 07:12:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD011F00896;
	Wed,  2 Dec 2026 07:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796195544;
	bh=xElCjEwuGJho9BUBaDYueq2PoJGB2Qt7s4cENvLE24g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nz95g0U5iwFvD04hFNVpX/Xojy8s50nz6M9x3HHobXjXE37fGEuLrszdjT35EOwba
	 NlVJIBKCKclMNbZT/pfPih3FLZ0Ybj9iSp5tv2Xv9pYAiPru8HXaGdtsDfIuJt6X94
	 1Biuud16Y7AWIsRgxmZSYnJvONp+SRj7F1TPfLVs3NAeK3fRJ67ktdCbpYHXXlOmFb
	 hUQn0TyK67pTWTuDkQMAAdby6j8gaWcY8BFi2Q2/HChUv66HmmIztKVNJwVvQrstmQ
	 I1nBoZZn96uc4nSGkrU23rc3GHXxnqdqsn0vynj1AookWvM9AKjE8PchVJqsaDFRYa
	 N+WfRYW003cMQ==
Date: Wed, 2 Dec 2026 09:12:16 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Noah Weinberger <NoahWeinberger2003@proton.me>,
	Pedro Falcato <pfalcato@suse.de>, Peter Xu <peterx@redhat.com>,
	Vlastimil Babka <vbabka@kernel.org>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/vma: undo userfaultfd unmap preparation when
 unmapping fails
Message-ID: <aw_E0GrHvFiXj_by@kernel.org>
References: <20261101-uffd-unmap-abort-v1-1-1588d7a7c61a@kernel.org>
 <aw7cP2X55GmrAO9U@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw7cP2X55GmrAO9U@gremlin>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 78C3540007
X-Rspam-User:
X-Stat-Signature: 6ab34raygbg4ybgunm41p7t5m5y84mr4
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796195545-489482
X-HE-Meta: U2FsdGVkX19RsllJVI22aLkXtonMRWeRYrNxDcX/oj7heB8bO0LhJLa9mGiVIGXWyZqzLfhdd8P/1IDTHQTCI/Zc4zzvj89FbLU4GB6AhDyifd3qcgBRCx9yvj3uuMPvpI+exTpYz78mVERTbA2um+ZZxJKVi3Wdh9JX/XdDhQYtd7GqshwyUuF8h7iGMjxgdlK7jTOUGW5lq9DDFoqINFEb+3V+TTjhRNP4d8JiHV5h0YHzQfqT3FeHuIS8ZV/GpRFzgjMqgnJkjonp0RrgEoakfZI6Ti36YLrjgxWEHxCmhx05GcBqo14DFOV9Ntq0QeMimz49Kh3CJd9RhVwKF01WnLyN5jE/Msf/+OMMHXnsFV5pPMe5R2MuVev2osiALmuBJnPkn8zWflFPKg6T3xI3HiR/tt0NasG3HrU5qWBl7XfB5USMRZmVNV7DphnV2eXdpHlZ7xaKsgzA2BLGTGFKSJPFtPSL5c+qOgk6sP7M/h8iLF2YQ8aiPFVXsndqbXEZekrte9uX6oMjfGVxvg6qkCwN8eBb95XbZdi/Kk3JgGzlcPfxZQGNBRtcSvEuECjKkybPDORw1O2pomvfQ2sK3aI+Zrr0C1KizpJoFbXCEMLeio+JHNf3l7l4L2hbWGGhN4wZGQLWmoxMybhgJmGpRClrXk8uejPupbz5xFVZ3qVqOQrOPph/Or+VXl+SlZrPrsXow/KMQCnaNZJy3A5xneR7mttO9Kxyo1d8uf8EaSbgT1h1y+rnp6tF3OLX6hAoKIHPXwnZowUn/F8AG2JW4IbkdMWntWlRhmTrgzzTPt4P6EZg/Yfhz6z+FMRbinkFtqsvd9KLLVsvZ0NUO3CX5lT8noeLNpnvamjOu8FPhpK2rYXSuO0KyiUST+3ViDuOMSAG0Zc+b2zD2YT/t17W8KYAz2c9SwsXD9iF6C1YNpuoX6nYLxKkKwKhi37cYhY60whNkNl7Md5HTFu
 VkmMmsbB
 UamqaASS9uAKHIMY0ALEofzEys9bQm1THJ3t7AIbqXgYoTGaQY3QRN6QlInl5DDfZHpTIUJKSdMIrUdpNsIszuf3cVBW7sSLLtwXSJhUmgbWSgz+P0kAjDGM1DbgqF/c61Lp/1YgiOE1ebv62xa58rFnQvwc40WT8Vl0P+OsHC1aNGfwmpolo6dDLPyG/4Kr99nmxWo/AiztrPxHeTGUzp53QLeqsCfqcpcucZCZtRs3+23PzfgLBhPkcbVOzBoSNam9/J6UxntzgAQlV8DsNmBWQVM79h0IzEhOgfM3tekwjFoDk2mtRnz+iAS4+hQUxmLLdxhhj9loMMUsqbw0yN43PganGjc+4gbmDfoQOUAVilBNGB6cXqfvmYvMWLrR35As2SndQg3cF0MSsDBQEscrt+CgKlPmv36IaezzKzREEXLfiKwPLFfRjdQyzWSWgHvyMtR8lotfPhVpgdrfXLRNWQToHhTs1YJILmbzpeXnN/1oRWsWrRrcS7Ft1gHSFPbiS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:56:49PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Sun, Nov 01, 2026 at 10:24:02AM +0200, Mike Rapoport (Microsoft) wrote:
> > vms_gather_munmap_vmas() collects VMAs to unmap and calls
> > userfaultfd_unmap_prep() for each of these VMAs. This takes a reference
> > to the userfaultfd context, raises ctx->mmap_changing and queues an
> > UFFD_EVENT_UNMAP on the caller's list.
> >
> > If gathering fails half way, e.g. because one of the VMAs is sealed, or
> > the operation fails after the VMAs were gathered, the original mappings
> > stay intact but the queued events remain on the list.
> >
> > Depending on the caller they are either delivered although nothing was
> > unmapped (munmap(), mremap(), mmap(MAP_FIXED)), or silently dropped
> > (brk()). In the latter case the userfaultfd context and the mm_struct it
> > pins are leaked and mmap_changing is never lowered, so UFFDIO_COPY,
> > UFFDIO_ZEROPAGE and all other ioctls that check mmap_changing fail with
> > -EAGAIN forever.
> >
> > With mseal() this is trivially triggered by an unprivileged process.
> 
> Great... :)
> 
> >
> > Collect the events in do_vmi_align_munmap() on a local list and splice
> > it to the caller's list only when the unmap completes, because mremap()
> > may already have events for earlier unmaps on that list.
> >
> > Drop the pending events with a new userfaultfd_unmap_abort() helper when
> > do_vmi_align_munmap() or __mmap_setup() fail.
> >
> > Fixes: 65ac132027a88 ("userfaultfd: fix regression in userfaultfd_unmap_prep()")
> > Reported-by: Noah Weinberger <NoahWeinberger2003@proton.me>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> 
> Ahem. I see this got merged already without any input from VMA people :)
> 
> The AI slop wave is making the workload nearly unmanageable, so it's easy
> to miss stuff, you are welcome to nag though.
> 
> This gets fixed next cycle when the VMA tree becomes independent, but let's
> try to avoid this for the remainder of the cycle please!
> 
> I wonder if we could have avoided propagating this terrible linked list
> stuff here. But ah well, too late.

Believe me, I tried :)
 
> Maybe not possible for a backport but would have been good to explore at
> least!

Maybe with vm_uffd_state in VMA, but that's a long shot.
 
> --
> Cheers, Lorenzo

-- 
Sincerely yours,
Mike.


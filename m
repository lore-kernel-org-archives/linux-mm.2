Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36CD5606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tRz/1pCN
Received: by kanga.kvack.org (Postfix)
	id 27C5F6B05CE; Fri,  4 Dec 2026 10:32:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 253E76B05CF; Fri,  4 Dec 2026 10:32:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 168C06B05D0; Fri,  4 Dec 2026 10:32:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DB2876B05CE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:32:24 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 30BA3402C8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:32:24 +0000 (UTC)
X-FDA: 85506692208.25.46361D9
Received: from mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	by imf08.hostedemail.com (Postfix) with ESMTP id 119EF16000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:32:21 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="tRz/1pCN";
	spf=pass (imf08.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.158 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796398342;
	b=wourfwPN3R7HSmNJF34uXYLljF9EDNMq5/WhNThGOni6PraxZLuL/p7tq337KO+0h+RRYE
	8Teqpuc4U9UOVmRGWoJmPNQ7DvrwIfUcWMWwa+iVwBY61xuQ6EMLmQCXlDssvVlwt7nRYs
	uSO8pxdBt04TXGS413fXB2fDqjd6EgE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796398342;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pR9xw5rgH0r0pXWir059ODAHOKCLuDc+U2Pe2IdavMk=;
	b=zxVVHoMtJCG/V6kSRyGNYbqC1GkJMnO/kFUsZmVS5lO7cx9q5iuUs2rKVVFCRHsBcc8nkF
	psrlUeOiIpfRnwjZL5Xg3dTb6zWiclEQ9C0M7oke2xxdQBN5SiNk1cTlBF1hK3aEhTKkHG
	+yYJyxdyGW1yTg6f7yrb3CyI6/lNMxo=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="tRz/1pCN";
	spf=pass (imf08.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.158 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=tjkhUoopsIkDNwKtd5SjIt7UNzj3A+kTJisfBbmrqjc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796398340; v=1; x=1797003140;
 b=tRz/1pCN4t4PCDE6bvLR4t1KOL14JBTL5agCRKYECPBXnjV6Bo5sX1ZyVQTpwd0benI0xN9u
 2rzl0gx8ayCJV1zOboS+OaabiSwzeoYlsyaM3WXu3rQzyafpSztPOs9x0/QaPt+JQ0mJaFLWjYB
 n0UimOyhj2Wn7ZMbWvMRPE3k=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 49374e169411ea7c;
	Fri, 04 Dec 2026 15:32:20 +0000
X-Mizu-Trace-ID: 49374e169411ea7c
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	hughd@google.com,
	david@kernel.org,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	kasong@tencent.com,
	baohua@kernel.org,
	shikemeng@huaweicloud.com,
	baoquan.he@linux.dev,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	linux-mm@kvack.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Date: Fri,  4 Dec 2026 07:32:14 -0800
Message-ID: <20261204153215.3310837-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <axLYJ4jGuzVBHqZK@gremlin>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 119EF16000E
X-Stat-Signature: du58spzphnwj54afsjze8acbcrk5wtj6
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796398341-935107
X-HE-Meta: U2FsdGVkX19guTz9uR1PzoIvUXTREOgzrDuhM8imHHj3ixEkoYPOgLKW+nliZVEq/8kwgltnIfyJ4sAOd+8r063MCBQl1O02NMuBb3t85cNPLuEn1CN/xbBfsV0QT3DrVncqPstBuyeE7Wuj0dAANFc4H1N/guIDp5ErT7g9eMrxY8oIrDbrzvc3u5CK/qwcTXNd3aYA0ld7+EpDhbIOxHUhYiLIWACwdFAINQytC4aBE3D2DOICRqAQ9Zxmejd/PhSy8wq7OItmCvfgvkNIOzmAwtUOVEX7mf6vIKsfaCZj2jvaIMZBxzNhk4d/OkrF6O4JClZfy2p1CXOijzOoqNN3Lfx31cPAuukVGztt/6217Fqbs2WxxsAzEWIrOa44Uc++g3ee1MTT1Iww4USY4I2zaVDCTHeSKt1JTI93S3SbyTbZajVBhR9ruHxyw8nDpjySejTbl5bjPtRcaF3NrlLG5Q9nywgzUAWXLTSlDtKMv4/2hEykeKiivxnKm2MK3DT44aDPKOLYBmM+vrq/IpRAX7nO2KGElhxTV9XBlgaG5+E5FX5h0UxIQpU6u6i5k6g51rA5j9UBbTta4BImcFqu+KD/KBhPw1+5YXb7zlvmvWtT0faGnoK65q/rL4TQoos8+LUXKCT8gsF+cXppSqCACWvGy8XoZd/T0lLrF0QKImEjhxGqJcnE47uOnTnLdy3mrAV3uibTa8E8jDXaxQ1MzT8PqZJQMaPNh0E3dwiB1+FUYGjB6uGGBQhR6w2OUxryx+nxMvyWWs2vNB3dT4w6vfKgr1uGMZysWwVOd2tb93RxbCODgjjXxq0Y00Nz5NTE+VCELZb0Jqw8mWq4cnA9E2GjN8LdcPS9mMR4BRiyX69Vt5T59sULU2Ie0ijF2rEBS/hegZvdCa5AtpcyhugWBsQMuMbzmwCjLmDxIZP8CK8XtDv+DRUYgrfPOMU+twsK4IbwG8BlF4F9Pug
 sT5mj4ry
 /r9v8KO02ZEBqQmkcOBE9BGh7hg5gH8ZPbsgrp9AI3w4cmjlSICEOs6Uc2vH2lDaQ7L+JVPXBppiMDda7mrwUYDoBFZi6jLIvUOkFHcBLIaNKD1gMbjGkjoK/LcFYABliuLrXCLoRXsuF4bZrRuzzDLBrwnlEszaGylYj6D4eXfkrk3IdVL5197hXwKubTU00EVELGSgPC3qBfgLnbQBDIid5UJbkfrJ2AbVJrzovyZ7+bbaoKAvpysj+6Enlq6uXUDKTuM94LNwxNS6AoyBKJ9PaS/wl7+yRlvsfxzu/qJZ5QSsAoqXi16Y1K//K9RCN3PEkLaQwiokp61ZONmQHVMLp/PWo/WLXeFvMxdrDlw3+iE0a7CT1AbgTmyuBR7wQ61xtejCnOxiFYwCD38k0Q09xsbV655XOAH3AymT0P1353J+cFhiI5EwELF2G9dxep9K1La6rQYFhYTofTZo132bsIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 15:14:02 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> On Thu, Dec 03, 2026 at 10:02:53AM -0800, Usama Arif wrote:
> > Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
> > do_swap_page() skip readahead for zswap entries, but
> > shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> > devices.
> >
> > zswap decompresses in the faulting task, so readahead has no I/O to
> > overlap and only slows the fault down. And since zswap loads are
> > exclusive, pages read ahead but never used stay uncompressed in memory
> > until reclaim compresses them again.
> >
> > Use swap_entry_synchronous() in shmem_swapin_folio(), like
> > do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
> > which already uses order-0 folios once zswap has been enabled. Entries
> > on the backing device keep cluster readahead.
> >
> > On productions hosts that run VM workloads backed by shmem guest memory
> > with memfds and swaps only to zswap, about a third of shmem readahead pages
> > were never used. In a QEMU guest with a 2 GB memfd in zswap and
> > page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
> > this change and none after. The memcg grew 24 MiB less and the faults took
> > 12% less time.
> >
> > Signed-off-by: Usama Arif <usama.arif@linux.dev>
> 
> Something's gone wrong here, maybe the original series that introduced
> swap_entry_synchronous() was removed from the tree but this is making the
> for-next tree not build:
> 
> mm/shmem.c:2583:7: error: call to undeclared function 'swap_entry_synchronous'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
>  2583 |                 if (swap_entry_synchronous(si, swap)) {
>       |                     ^
> 1 error generated.
> make[3]: *** [scripts/Makefile.build:290: mm/shmem.o] Error 1
> 

Yes the patch depends on [1] that introduced swap_entry_synchronous().

David and Andrew, could the patch go on whichever branch [1] went into?

Also this is a slightly broader topic. I always used to send non fixes
on top of mm-new. Should I still do this?

I see mm-new, but then I also see feature branches in [2] (or is that
just sub system fixes?). [2] also doesnt have a zswap tree.

Sorry if the above was discussed somewhere and I missed it.

Thanks!
Usama

[1] https://lore.kernel.org/all/20261102144835.304017-1-alex@ghiti.fr/
[2] https://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git/refs/heads

> 
> 
> > ---
> >  mm/shmem.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/mm/shmem.c b/mm/shmem.c
> > index 344f7edf5e15a3..eba2a22af9a052 100644
> > --- a/mm/shmem.c
> > +++ b/mm/shmem.c
> > @@ -2570,8 +2570,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
> >  	/* Look it up and read it in.. */
> >  	folio = swap_cache_get_folio(swap);
> >  	if (!folio) {
> > -		if (data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
> > -			/* Direct swapin skipping swap cache & readahead */
> > +		if (swap_entry_synchronous(si, swap)) {
> > +			/* Skip readahead: synchronous device or zswap */
> >  			folio = shmem_swap_alloc_folio(inode, vmf, index,
> >  						       swap, order, gfp);
> >  		} else {
> > --
> > 2.53.1-Meta
> >
> >
> >
> 
> --
> Cheers, Lorenzo
> 
> 


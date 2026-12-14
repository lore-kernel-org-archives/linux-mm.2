Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF00A606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:54:35 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 94C5A6B05B2; Mon, 14 Dec 2026 01:54:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FC186B05B3; Mon, 14 Dec 2026 01:54:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EB896B05B6; Mon, 14 Dec 2026 01:54:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5BF026B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:54:34 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EB1D71A02CA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:54:33 +0000 (UTC)
X-FDA: 85541675226.02.5D74A3B
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf08.hostedemail.com (Postfix) with ESMTP id 0D6A7160009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:54:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf08.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797231272;
	b=ZYgxE8Kj2/1i1igMqv0388Gsm3ENb7j0pNzRizRBRWFjRU4d1+8CL3+tTu98GZc3KgoOF2
	s2ObRwFgt6VzXwJNL7z8lM7pEpoQv71trDWWe9eu2TyqVjQMZ5nFeGofm39leAfn/VB9Vr
	cDtHtCWPVN1jIgpsutXMxlKMDwesqr0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797231272;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=y6ovvD2ikwfGdEfxmuN3ulbEJvvT1bX0XTPhhUPNk5U=;
	b=Lfmack/97wHbj9Plrx2subfA1TSJIbff+aOKqzBn5kQp9sEk+mdYUY8eykexdMF6UT6giU
	OxNw5/pZ7pxvhMmDksgVGgzCAADCJBGSSR6afBd36MxJz3UMqoJZ0vlQkA5bJErOezW/ev
	x0HgQwbGtgbWpt+JEiGHM/b4EUpWbkE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf08.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5AC5E68BEB; Mon, 14 Dec 2026 07:54:27 +0100 (CET)
Date: Mon, 14 Dec 2026 07:54:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: John Hubbard <jhubbard@nvidia.com>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>, Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Message-ID: <20261214065427.GB7743@lst.de>
References: <20261210190441.31702-1-mason@kernel.org> <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de> <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com> <1797043635.1.22966.0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1797043635.1.22966.0@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 1wxq7w1i6tcwbpn7brk9m49bst9cr9ga
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 0D6A7160009
X-HE-Tag: 1797231271-461662
X-HE-Meta: U2FsdGVkX19RBpT0/+piBWz8q3F5KVEqi+OZg+GtiVAjOLkscU42vFM6Fn9kf3ZK93XOcllM+UXpP2gNH24mAJ5UvSO1bjfBu1GVx12RiHiN6D8ZDw8UR0KZ4lD0o16mf64T93HUu0+RWf+z5AZ6J+3KRUYZhP/FrX48EpaO9wkki6NCr+w/7+r1ccjWwqUrr08p+x76tJeXUjqiJ/WTiIrGhNPK9s/M1sTqaWLgNdhgg9U2tFsPFtHPyP50K5XamnWli0LjTd/lHEVKzCxYkbpS3fYmEQH9XoocER+9NKbeWutDeTM8gaCcQShYL1hi9TMaJYB6GS/zDji4j0U8fIp2o5xATSdeW9Tzg9iZCttg500+5L6cUDT59rZaXZA1nk5uy4OHXULYETtzqM9VS4uI0NpCX7kQVSqWtl/rA/Nms5rLAGi6gbkv+0dpNxALjeKaHBerNlEDp+1VtD1KiBxzcszf92Ao2sJMWEXwMVKzeZaXyq4UnM+/0oqZjG4dKOqKV9dmJ8nOuteNEU2XVng+iC4vesbXwpVAVgWHrtvkm6wLFqpK8YodrL0yd0wWoK0KfZkXUfUEX8ctKIiyLqsZiaNTfPmkI7I61NsWVKiQwBYbJ1lAaA0ZFDKhtfnpTFgbUmZxwoXNGHkGi6XGuI1y0VpbFQC4AsZLzVDJlJzbvQOZgIaeVgNzDKFBYOhrLZeN32024fDPt1nySPCEns9oxLpBxNFsN4O0yiz26IEj0ry3MMAofOuHKHNsIAikvTx2+SlOxNQgmNyF6/CWZ8YSW26Jaj2u3H9831oxxY/rSeQma6ue5CJpC3rA6vyRRSWRioyMG0ywAsI4P20UktbZSKBlsZJyj7LiLYx3hQ8/4OY1C8nzEg0OB2c1FZDHdC0OveXPqIzcK3Dqm4Oy3W2FC1TxGTK3S+ZW9zm7oyXnkrtaE0NYrQDQggW158azfCZyPrWTdIlEPp9lAS8
 I+F76iLB
 bBjFKwK3NVW27+CPk7Q82Wr8f56fzA7ujxDKUhH/dxHKm+ULPgOW1e0ycDe9W4QAE+n2jOVfMf87+McvncXrjErM/w2D1jzyHhOjEG145aSa3h8YkSTU1KkG0L7kF/HfG9SgV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 07:57:11AM -0500, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 9:17 PM, John Hubbard wrote:
> > Thinking about this, I agree: it seems to me that using -EAGAIN, instead
> > of letting the -EINTR flow back organically and naturally, was in fact a
> > design mistake. Because it introduces an inconsistent, and I think wrong
> > return value for killed tasks.
> >
> > In other words, something like this seems like the right thing to do:
> 
> [ ... ]
> 
> Thanks John.  The bots tested returning -EINTR there, and it keeps a
> killed writer from spinning in XFS.

Cool!

> XFS still needs its own fix, since
> a ublk server can return -EAGAIN too.

You mean a BLK_STS_AGAIN return on bio completion?  That's actually
not valid - the block layer only allows that when REQ_NOWAIT is set,
and xfs only sets this through the iomap simple read path which
should handle that fine.

> There's one side effect.  iomap_dio_complete() ignores -EAGAIN, but it
> already reports -EINTR to fanotify as a filesystem error.  So a task
> that's killed while waiting for the mmap_lock now raises a false error
> event.  This fixes it in should_report_dio_fserror():
> 
>  	switch (error) {
>  	case 0:
>  	case -EAGAIN:
> +	case -EINTR:
>  	case -ENOTBLK:

Yes.  Can you send that as a separate patch?



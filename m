Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DA12606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Q3ttv1J1
Received: by kanga.kvack.org (Postfix)
	id 802C56B05C3; Thu,  3 Dec 2026 11:59:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B2BA6B05C5; Thu,  3 Dec 2026 11:59:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F0876B05C7; Thu,  3 Dec 2026 11:59:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 05E3E6B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:59:05 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6B8C71C3F03
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:59:05 +0000 (UTC)
X-FDA: 85503281850.25.3C3F7AE
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf09.hostedemail.com (Postfix) with ESMTP id 2705E140002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:59:03 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=Q3ttv1J1;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf09.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796317143;
	b=Z8RERxEmN84N29o5HSJKV6ovQ/Hi+fYb4On/L7ThUXwID/pDjzOSCF5l/FP5oS7qs46QUw
	RdH2paJJCtklotCnuoQkNhxUWyw7DX4yDuCpm/y4L8YtcAgcQK4eRS1cUtwp5n90+nt+VD
	+ED5YeeRHF3GBSOmdRuOhoh4sFODNX8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317143;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xfE4jWkrFosHlNxDLWwSiv/qz9aJnPoDp2su6s/Fauc=;
	b=C/ZDBV2bDi5adktrw1h9oYqvzubFBcCU5D+Kuw7DDFl9qfCirq44EIImMgdG3gyF20GTiN
	4khd0mHkiRivYiM7+w5JskbToGCw0CNxsbxM2pFI8JHOfnWtZjbsPzjJeoSnO+1u6pNrl7
	ZNOLOQNEbWaY4trqMBxxm1uIbC7fpYI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=Q3ttv1J1;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf09.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=xfE4jWkrFosHlNxDLWwSiv/qz9aJnPoDp2su6s/Fauc=; b=Q3ttv1J15vfhYReee7SD+6Ck46
	L5g3chOXSMcE0c1w2Se9kF5O9vaEvPnMeUR+7mLenxrEGWf2HIVi3VRU6vxTuU28/Q7MpUM2CNwZz
	lnof94b+vASY5vfFj2pMiH7t/Njq5rmS8oOIjZ67aPklkpIWyPOu/Z8F2wRRp4WdUOP91RpftGTW1
	AD8+yz24yPoxFV4XxpjcGvPGwHtCNWk/vAQobVPXrpv3bQFqv1NuXJ2DI1Y7Bh3UzWPCKKsgDsBRy
	0CJQ+VNSJ51jX6+3lk2csKxurgCEOpHS8yh/HnDLeqicX7BXi8O8hITsKo5MAMzXWlj/02zQoHslp
	qORmqrOw==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA97-00000007SnR-19ts;
	Thu, 03 Dec 2026 16:59:01 +0000
Date: Thu, 3 Dec 2026 16:59:01 +0000
From: Matthew Wilcox <willy@infradead.org>
To: Carol L Soto <csoto@nvidia.com>
Cc: jack@suse.cz, akpm@linux-foundation.org, linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	John Hubbard <jhubbard@nvidia.com>
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks
 below EOF are uptodate
Message-ID: <axGf1SvDeY8TGboC@casper.infradead.org>
References: <20261201212140.1168851-1-csoto@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201212140.1168851-1-csoto@nvidia.com>
X-Stat-Signature: pyh3jhbtbeh6s5hkx3hg1f7i7bd6ukec
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2705E140002
X-HE-Tag: 1796317143-489368
X-HE-Meta: U2FsdGVkX1+y+7mXYawRBjAIV10EKGYqnQgh/YCUH3Ci3WuEOEmP9tWf8uzsW6iZHUCNojZTIh+c77u3wvcAQntO20efNYE9ThsqO/1DwdYTDaMwiV4hUBEi0610jqPkNveqWN96F5LIzvmOWEmZwIpLrI+b+C/r/Qt+/9mxhYMMjCsHuq8UM59GQEBE/FFsq5VWOKUbsxRGYmo51DfdlNgeTNUiUAyA5j3JmUTcVmR/WLkiyS8Uxx+jI2iz56/LNMc2N/UUJyY0GTPaU98CwfvzUDOTiNZ6Ni/Hmgj08MgF/cWWzdmQappF1KPLcdMjLD7+1/AsJEgbebwjgxsX53kFPovd/LBmQUauFvq4w41Fb6jXjac35oUs6fFnxav2D/3igrg2UObh/Ebq6PW0RpI5YaN8t2DpGmP/x0kkp70PgC5b1sjpIjonB9nXlXvwxXTspzmTHnaTnQ/s1t7cptsNOGfRGwGBOyGp4YAtltm8wPgMOumUpcrBp3e5F4u+NTcEDOUzenm4NU1xk7gLT70rHHToFSCxKTUDcKFdhrWGvv2UsaRImsRkHxk4890EnF4bDRYkLy2/8Acz2HOQAWMX3U7VsTDjaOxJV/0cEf5Id0tjI8T4+n+YS6spmOKhaH8tNCcZm5Yzevg/oE1LUVIZ8DN2mr2jRTdw4LJuokJtDht0z3ZpznIcQpMgBaC6KD1OQNbowDP/RAYKA9nx5zkzBirfYBrTx4qQfastPYCpbeyHxtoOSmz06o3U/2hm/c1GyhUG3iMjErwzuJlxI3ssNMgXKlMCXg2QsLBOY7UttqXg/GNvDstgw9N8yvm1c3xGAVIyJmr7KBRkaBwSgYmm2aXKBZZqex1mDMGySzr8+t0iRkUxKnEBska8H1MyQJhmpmI6wPBENOuPA7WFgTiRFyzDBqif+9IQ3WepXkrstGmebEE3uEAYA2rod28FPjHiz61xEXOZMthD9AI
 DJ8ZNWV8
 V3jfcmSni13EPc/QfGDiH3FDXWhkHz7oEyFoQXwQqorm7S/dIDDixrmk6D6dOwzC//a4mVHHZEyj4E9qp818rj/QT5iP+6I/zNNgZ7kQ+Xa2IJIEDmAhav4+QuN2CFtXPsK7vKTLGMF2oZFKpR4ZrF9MbZJwBO6EMcJbXqg+XvGgPieIWKUEYESQFRe+DEjAY9NSlR0mZ9xmAkfiglTZYeTH3XB+WerHPbS5NCjx9uO+6BjrQ/715cs5z6Al/vPfFDvu+F4UuSBAF52ZFolnJoho8xdsw8ggb2fKto+fuRJuj7WecSHME2+fLQzhQU4xZylm1pENcXJCJa2QQYdOinL5wpBM/fvyPjXE4qVA8IpUTPtbK1qTET1Pn7/nqry49xZRpx28sk0aJGnU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:21:40PM -0800, Carol L Soto wrote:
> When a filesystem block is smaller than a folio, a write that ends
> before the last block of a new folio leaves the folio partially
> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
> file is such a write.

Thanks, Carol.  This is a really interesting corner case, and it's a
legitimate performance prblem that's worth fixing.

I don't like the particular solution you've chosen, partly because I don't
like spreading the 'may_read' information into the helper, but also because
callers that set one of these flags are supposed to have a fallback.  eg,
io_uring will use a helper thread to do the read_folio() call.  So if
nginx switches to use io_uring, it's going to see the same contention
on the folio lock because it'll always take the partially uptodate path.

A solutioon that might be worth investigating is marking the folio uptodate
in write_begin for the special case of an extending write.  We'll need to
make sure we always zero the post-EOF tail of a page before it's mmaped,
but we already do some of that to handle shared mmap writes beyond EOF.



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3E7C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=emOpRYAw
Received: by kanga.kvack.org (Postfix)
	id C9EA96B05B1; Fri,  4 Dec 2026 11:34:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4FCF6B05B2; Fri,  4 Dec 2026 11:34:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B66066B05B3; Fri,  4 Dec 2026 11:34:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4BE7B6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:34:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 93BAF1604D0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:34:12 +0000 (UTC)
X-FDA: 85506847944.15.04DF802
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf27.hostedemail.com (Postfix) with ESMTP id A09CB4000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:34:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=emOpRYAw;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796402051;
	b=bHivjIHpNdj/BbxtS8aJmDUasPuPcs3xGzzZcZM4r/Sb8vi70t2CexPNbw0fK4kBcQAGrq
	bSII8goG2w1nJ0NdN3c8EyWpaxuvkfFkFhUxhmZlxnUFwFWZIKtoyNpFX8pG1nfAFdxkpp
	e+CBrN2a7WQApHNSLLmqDV7SLmftejo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796402051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mdCfyIubi4D+/BYKEEasZ5ZEgobHPimeItOMJM9CKfw=;
	b=qzBzdNPDzAtnwgJXFAIAZVVDWdX9gIaKYGZKX8EjvRXx2N3F9POc996cw8asHlhnbgIp6U
	2ES/JUY5Tzk1x/NQDXPZcqEaRwJpe3UoW3UPe4pjxwx4EVhsX+xY5ZBVgQD0gYsiOfSa/0
	ZoLzjebZf2Uo+wg5vnXItxfRkNodmps=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=emOpRYAw;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mdCfyIubi4D+/BYKEEasZ5ZEgobHPimeItOMJM9CKfw=; b=emOpRYAwM5aVWJakj6gKE+W8XY
	6yZB9vUHu9cONMp2I5Ppk70MlfJE3w1f1kQpeEkMDa3df/+4D74xB9blrzDggPx5EN5NYeNfMTuDu
	EpfRoY0wabUaPGdJ7cfredBSIprL/xo3ny+4m7onWIVpz0RiMUAORqkNWw5l0ko2kcAVDWg0xhF1a
	3MnfLKsw8MdYhheKwrPOWQu94fQdZgxmsq0tJ7xq2GgdKxK1p2tkHm28sM/jgx9b5Ma90HGEn1zyr
	pOuFMoi+EnE+gRmB2HQWS1ixsI/ViMo9tdxKm6MV1B0nllgXxRphgBGKyH9FFMmYsknv9CqxuPBFN
	1izGlObA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWEQ-00000000wbR-0Ohf;
	Fri, 04 Dec 2026 16:34:03 +0000
Date: Fri, 4 Dec 2026 11:33:53 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hirotaka Yamagata <hiro@pisnp.net>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-api@vger.kernel.org, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	cgroups@vger.kernel.org, John Stultz <jstultz@google.com>, 
	Minchan Kim <minchan@kernel.org>, Alexandre Marciano Gimenez <raging@google.com>, 
	Tatsuyuki Ishi <ishitatsuyuki@google.com>
Subject: Re: [RFC PATCH v1 0/4] mm: port MADV_VOLATILE and MADV_NONVOLATILE
 to v7.3-rc1
Message-ID: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <fe03a116-276d-4871-9a0e-fa4e47f4ff53@kernel.org>
 <aw2h55kj_h0uC7UA@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2h55kj_h0uC7UA@gremlin>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A09CB4000F
X-Stat-Signature: aee7znaa3pjg83mpnwn91rmmy85ii735
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796402050-953625
X-HE-Meta: U2FsdGVkX18Pq5U5baF/SrJunO8Qn3NtAbVYEu9LcfeNieV2Bi3JyHPhBYajggrkBP8CfYftcWrTxCurfRcjPPhS3tP9Bl7toSiPCMgSEW6D4PSZgoNQs6b0s7VAk1NEqpYSgl8ptZO7YwKw2/l1wzR6eugJSFqDvasqfsVYbiN+wgPf/+f/kGQYy+NLxk9TEsE+rCXpSRgMKXcnAx4KSpjyiQ1Uvlq/Ac7jXCiGAeig5a9/QgynoPl8wimkq84YcSOsZI3lfJNZ2uAdECKB0ZyqgWfC50b0VhM2R3bIJKUSPcxhess0hUHK7hJnIuv14dnJdw7dHoYB4Rei46C0J8O/PZxdmRTUWSKgoCnXCRWAdnI60MKKcPrGGxGqEaBZJKSRrNdLzWI6agtZLw9lEuosYxxtAJaRgerJ66jIJEk+Zj1S3gtB0YQak8a1qQIgr2TSgaEcsh9vpEKZ8otSnEfF/iWxFMVv1y4QvkQZ+Kr32L6dulMtXnyOXQj9KDlR1YSKolhfyqtGxGKI0lImSZ5jTbX8PyWW08hMG9K1g0jwhPWVFdPjZvtoMfu3PQussDYzEjmfNKnlZVILxzyDm2oH2h5W4Uk62IyfpRIyZfc3LnHqTD91nxr33eWsWg08/xXjhm+W9QGVQBNImus45hIVH0/ja2V22HrqZjg3sVVQHlB+JgdPgUuuodNHsGxmJMoclDGzcJ95GN5jX1r4BtHKc8wMVRU9vxv3DyykvFdVymgUnIfJr8W6mG4QsrCNRne0ILWguMca/3QqKtCLWkMWf5Ut+f1CUPreTjoikynQP7H7UPKz/FRv2EibBIGmhvCrmAXJ1qgUoSH3qi+2MSwGP+1RQrOHly2Lh0wm5jEUBS3nIm4sZZRk8UErlXfeWOyV8Oh+VPrUmhQx/2tY25BVzkyEe/0dmhy4EHMmHafpjotThXrTBQFARn/FqSc70t9Ub3Svu3y726/nxe8
 OcrV3b9c
 MBo1o1IG1KZAvR2IvfoYXaTJBXi2PhJpv0nB2+ITnz8m4XbgfboAKvWMn0//EdgJeVp/Hdlub6pwlg6OBOqHryWxkYjNo00vQyVujkDz/lZlKI5ExZFuTcpkDt0MWkwQ7IbQl8LsIVv9F3ri0D7GBoXoqvaif1x30HEvmDpm6tpS83ObC9JJv4qAXtwG0BBkObTEqYWd+JXvFcSI3UoSDTfM4kqsSMvhlgPMd7XBsbs+6b/V5Guv7DXDK2DNyYM6XD24Y6oVhSA/pF2r3AP1PlufxcK88NfwDw1FTUCZfagOc5uuOZAio4w/W+W5bYTcJ1OxkX/DmYs3dZDZc9Dvxj1rTguURJbeTkOVUg3VffhKDWokbDx9HsD9TuO++csbnDbbBFx76UI+V95S8YigtQzBDxdXgpitbL1EvQqOqOhthWubJsGPMoJl+3nxb6auPICKx4kQ3BC11wrbbnpbdZ5l040WiqOEtUCda4bSsqdVcYm1nAhQHldGvqNevcOA6dZs39YcNl+AjLFeMckkWQIjntvhOlnIPao8XCoWlHnM+GmW/YkUOu1j3wg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/11/30 06:18PM, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 11:39:45AM +0100, David Hildenbrand (Arm) wrote:
> > On 11/30/26 09:34, Hirotaka Yamagata wrote:
> >
> > Hi,
> >
> > > This RFC series revives and modernizes the volatile ranges patchset
> > > originally proposed by John Stultz and Minchan Kim [1].
> > >
> > > Volatile ranges allow userspace caches holding regenerable data (such as
> > > decoded image bitmaps or other private caches) to mark private anonymous
> > > memory as safe for the kernel to discard under memory pressure,
> > > bypassing swap. Such ranges are marked via madvise(MADV_VOLATILE).
> > > Before reusing the buffer, userspace calls madvise(MADV_NONVOLATILE),
> > > which unmarks the range and returns 1 if any pages in the range were
> > > purged while volatile (or 0 if all pages remained intact).
> >
> > We have MAP_DROPPABLE nowadays, I don't think we want more of that.
> 
> Yes exactly.

MAP_DROPPABLE is fundamentally different than what they are trying to
accomplish.  They want to be able to mark something as recoverable from
the userspaces side of things after the mapping exists.

MAP_DROPPABLE is permanent for the whole vma with no notification to the
userspace application that it happened, MADV_VOLATILE would be for a
section at any time.  On reading it sees zeros vs a SIGBUS.

> 
> And also absolutely no to this pattern of:
> 
> 1. Create an unnecessary new file for something
> 2. Redirect an MADV_xxx to that file, maybe some hooks
> 3. ???
> 4. the control of what the MADV_xxx does sits outside of madvise now.
> 

yes to all of that, plus..

There's a race as noted by the bot.

It holds the anon_vma interval tree lock which would be a problem
for forked processes (affecting COW users too, I think?)

Checks up front, but not all of them?

> >
> > >
> > > Unlike MADV_FREE, which silently zero-fills dropped pages on re-access,
> > > calling MADV_NONVOLATILE before reuse gives userspace deterministic
> > > notification of whether cached data was lost without having to touch
> > > every page.
> >
> > We do have userfaultfd missing faults + rwp (read-write-protection). Can't we
> > build something based on that instead?
> >
> > We currently disable uffd with MAP_DROPPABLE, but maybe there could be a use
> > case for it. Of course, you can also build it based on MADV_FREE instead.
> 
> Well we'd need to have a compelling reason to combine the two I think :P
> 
> But in general agree with - check to see what tooling there is already before
> making a big, invasive change to mm.

This would work, probably.  Since this is the second time this has been
suggested, it seems like a pattern to spend some time on.

MADV_FREE will allow you to see either someone trying to write to the
area or faulting it in, which seems to fit the usecase.  The only
missing piece is that uffd can notify you that you have lost data that
you are in the process of using - That data that you just reconstructed?
We wiped that.

That is, MADV_UNFREE does not exist - You cannot say that you're not
done with something that you thought you were done with.

You might be able to do it this way:
register uffd for missing faults
MADV_FREE
before use MADV_POPULATE_WRITE (-efault == reconstruct it)
UFFDIO_COPY and populate.

This does work, but it's not ideal.  Really, I think to use this
meaningfully how they intend, we need an MADV_UNFREE mirror call.  You
call MADV_UNFREE to set the mappings as stable, then check your local
tracking if you have to recover what was wiped.  Local side is kept up
to date by UFFD.

The dropping will probably happen faster than what they wanted here but
it's a lot less complex.  I'm not really sure how this would benchmark
compared to the scheme they're proposing.

If performance is important (when isn't it?), then you may want to
concentrate you efforts at the code paths of uffd and falling back to
the mmap read lock vs the per-vma locking.  It has been a while, but not
long enough, since I ventured into uffd.

Thanks,
Liam


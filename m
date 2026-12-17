Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2BD8606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbSLgGey
Received: by kanga.kvack.org (Postfix)
	id 85CC36B0613; Thu, 17 Dec 2026 15:13:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 832356B0614; Thu, 17 Dec 2026 15:13:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76EDF6B0615; Thu, 17 Dec 2026 15:13:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0BD836B0613
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:13:00 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 95CBD1A046D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:12:54 +0000 (UTC)
X-FDA: 85554573468.17.BAE2612
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 0902AC0012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:12:52 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jbSLgGey;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797538373;
	b=qF2xyfpZrrd9cCHU9+DDypuEKrcD1jCmVvR24PanpSIeyOJFdfC/ZdA6eMvyuwQqOpYvPm
	9Xdq67WB3/IdFvATyoWUR2Ao+dI/abWxad9Ykt2/+/gd8Yn0l29hgVDz2+Y9OwErvI6vTJ
	J/bxhcHT418zxQUakbj9csRw4hkNF/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797538373;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SlhsRbJ6XWeHWlPI9WGdwVqO6w7je/9GEGduUkEAXOk=;
	b=F8kaJZlDjW5rjMkRSZz4IkltSkL7oDYon1K0kWtsreXbE7it8uRLKovv6NK+E9vxGQsUxu
	lZ0rxnIZ5mjzh9zU8I6YjdOV2x/4sbq4+BUjTwewPFDnOpAdpqYBf8oc8U7yfPLtV1E9Cv
	8EPhZmhZTHJOYQFWnjFfpC22pgotMIE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jbSLgGey;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C9964125A;
	Thu, 17 Dec 2026 20:12:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6284E1F000D9;
	Thu, 17 Dec 2026 20:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538371;
	bh=SlhsRbJ6XWeHWlPI9WGdwVqO6w7je/9GEGduUkEAXOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jbSLgGeyFAJbHOz0PqwDgRD8vOm+Y4wwqBa/yIq4Z+9FB8SFuvb76W5xsvWu7bpCP
	 kWiVtmzkifbJWffDmHXdl5d+56mum2+KGdal3pX9IeOAG6RmMdFe2o7vm5Us15Cg6A
	 s0ORYgGhmDvUHD7sAdYRlxjWu73f9obUkgROQAWdLs2XxXY1gv7WsQ7m2wsBg8fX7U
	 MA06fR91fc8CBRHG+/TM70/f3VZ/zBU9vKZNLilEXMAwFEw2eP1BKVLFgq9FB7j5qr
	 e6RozVD0MURS2md2QxCMPFtOg9+xuI5wIAoT4hMgVK2FA8PMNr4HHDEk+KzKb1y93w
	 aDd291rew/Tog==
Date: Thu, 17 Dec 2026 20:12:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Manas <manas@hacktron.ai>, 
	stable@vger.kernel.org
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
Message-ID: <ayRCJRRzGAhhgJCv@gremlin>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
 <179753173962.2329398.5797303452277620708.b4-reply@b4>
 <179753232350.2329398.943467758724804856.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179753232350.2329398.943467758724804856.b4-reply@b4>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0902AC0012
X-Stat-Signature: 6z8zgdn974td679soqrcwhhnibtt4pso
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797538372-524464
X-HE-Meta: U2FsdGVkX18B77g1iM4PzH/2iExY2r0vxfW2Pt56OAW3vTkheb3RMoJQmyNqlp1pkOVKtdwrHmkJknH0Q7RNGRjpKBJIugs7atMAa0Zofcn70dFJhr29JKFi5UJ2Tis+RzhIKXJegBU/ZXQp1HK++pypt8icqxYiIsCh+cfXufRsGIm4U+E1ck6BXS0QzqTahJSL2UfnJ7W0xXRR8kNSj7t1JTCrJsI0SllaFnqxgPvMsGOP7/+AADlLVhKSKaLOzYzGKPd4Q8Dljo0fVw+dcvRy2YsR6lWkDNUBuwHpgtGs28RIiueYynWhgNhKACYM5kz1hxxRVO+9owK+cyU2+KD2IRVyxRzQRJWU4Zd70iMf4p46/d82TIrx4bgXuQlI0oGoYAwYQWkpbujmYNXZUeFNN1xRrFWfgWvjNHWN8mIsL+aXZUJLSuW7JLXgFLTvbSmuc7SG+APmM5+gikYjPx9tf4oTsj9CJRw9Tn1D5T7ruubFMS0MBCF8J6Icp+q4vX5P7erEU+eaU2Bpwp8MmHhXXapwLgHMBCPWeJlFhtYNdmU3Bkzx3UOf1WoriS8tWf9g/J9g37Np2Rs86GuJ959sYvKvnOJnIggEOp2V0P+b/4fk/gVNUbW4u6J93omQu0aFbNLxd6CRJaYxObuo1lqe+3gv3lVfpaTu5hGissVOs35xWopLfgGh6eYiBOPoDXMJ113IY7vI3g6Y7184tcJ6NKU2p9LUa+bO9il4NMpFyB4cNKQrWHCOZUA+VJ8efkeYsiT/ksACK4W7FN1fdGSfpkuhxh3SNCDmypTWUSTv+4nOhgxds5dNIIJWYO6queDvtwjOqVJ6QSmGYV9PcSVOHL5n4SvdtMlGDmS8MRmsSffLjuG6pG0AB8h3nYU7IlXIV7Cciypn/lYLc5Md7E8F03LQUkoCFEKxD4HcRZWQopMYh4J6DXst7LGSXAlRIUCUbxBBX2lNp+MJeyh
 Uu7ryKqb
 CDE7NK0qMmoIrIpAaqbRXR4QwbZtKcnfS3EjYTaNMsEnMJWCeRb0jKSXSKO0dagKp4yA8caW4jhDsgGhXYrrLCJfqz86Ent7JYQWNyGGLguBw74fy6FK4ndHF5QFynzDKdnNiPbXFSTpYY5GOJdq/03ysVwPn9phgk/zaaxhvCNlj24/Zz74kdtvqY7nAQNSqBdBRbPnvseFEEVldyP0bdVPdfmmmoFFo9tx++oP08MtQgW2DNuao16A+AIVfXOHic+b3dW7dG04nHYi8HPtxZ7EXrBEsWCVrmQGRy0l/t5rSKT/+Ws8TJfNqr2qU/rAOwvN4e/ttfQLCaZxLD5NCcoClGx+J2yrujzOOPksvp8jecGVm6z9/ySB9OgyMKhkTNtT9r+EF6Cz3lCQ5RfFrtYPxsnl3NddKbQoTDQZl8JcTkLB0Cc9QlrQKnZtx6/TbnysQsk+GzYTDoE/wp2bCAD+Xe1FJrg/4mup1Ln5rvwesD2cOcWV+4VwK4f9vL2AxLZRlQXvRg1dLZITbVcz56I5p+bv10EaY5hj8U0ToRYb+v62RlsIvuzu6NDeTeDuHzMwj19vyA4ycorUGg9Q3odHlHHnPFPmhw0h7syFkDXPdFVc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:32:03PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-17 13:22 -0500, Gregory Price (Meta) wrote:
> > On 2026-12-16 16:26 +0000, Lorenzo Stoakes (ARM) wrote:
> > > On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> > > child, leaving it unfaulted, but retains the parent's page offsets.
> > >
> > > If the parent VMA was faulted in and then mremap()'d, this violates the
> > > invariant that an unfaulted anonymous VMA has page offset equal to
> > > vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> > > should the child VMA subsequently be split.
> > >
> > > Reset the page offsets when clearing the anon rmap.
> > >
> > > Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> > > Reported-by: Manas <manas@hacktron.ai>
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > ---
> > >  mm/mmap.c | 2 ++
> > >  1 file changed, 2 insertions(+)
> > >
> > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > index 7618e72766a5..0471c8d41b71 100644
> > > --- a/mm/mmap.c
> > > +++ b/mm/mmap.c
> > > @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
> > >  			 * don't copy pages for the current vma.
> > >  			 */
> > >  			tmp->anon_vma = NULL;
> > > +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> > > +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> >
> > tl;dr: sashiko just wants this instead
> >
> >                         vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> >                         if (vma_is_anonymous(tmp) && !tmp->vm_file)
> > 			        vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> >
> > if that looks reasonable, feel free to add
> >
> > Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> > Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> >
>
> (to be clear: i've already tested the above change, reproduced the vDSO
> issue, and it solves the SIGBUS)

Yup a fixed respin is coming, I'm just going to abstract that :)

--
Cheers, Lorenzo


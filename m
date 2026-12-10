Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 103F6606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyJR7iSD
Received: by kanga.kvack.org (Postfix)
	id 2E4206B07F2; Thu, 10 Dec 2026 12:52:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BBD56B07F8; Thu, 10 Dec 2026 12:52:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F8EC6B0810; Thu, 10 Dec 2026 12:52:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F395A6B07F2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:13 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8EE354079E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:13 +0000 (UTC)
X-FDA: 85528817346.18.660F397
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id DA5B12000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:11 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gyJR7iSD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925132;
	b=VsAuYgPL/lQlWoxiAubBYeSV1tYxwZ8AyODu7+kUNnDHsOtxGSd0o96GNR8QwGHrsSFzDs
	w/MmZb0Va3qGe5enPqDGZA5GKKIn3pp7K48Viswm8qy+/x1P3n8gjTveb1ojbZrqse4u6H
	pSmmF9QLU6p3wg4/kpqLP4IGUh9k20M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925132;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2CpmESDt/PMghQJSoYQot9fa7pzMiUZZ6LaMh/BySxw=;
	b=euhiKGh00CuTGmKSCdt960VW91v67JMiH3I73In9Qcsy1wzbU6CxQhCU4nWUWyCkWbUcee
	SErABtHFd9cQ8AhyJJU87TmDk2c7u0RSt88rQMnMgOovWcRmrtc7/Krxf0FUvewxtWftFZ
	0lWMKuWqbHPU+tCp9WInVWsX8wTMBjU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gyJR7iSD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C49B345A28;
	Thu, 10 Dec 2026 17:52:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA381F00A04;
	Thu, 10 Dec 2026 17:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925130;
	bh=2CpmESDt/PMghQJSoYQot9fa7pzMiUZZ6LaMh/BySxw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gyJR7iSDXIP0PqHfx4CD+aJg1qahtf+CwZasU9lt1Oi+1Zc69PO43ycZaoDtkW2b2
	 hZE3DEVIRp0ZRdZkXE/z+Up6QZHegSJbAU00SamTy+vLxsZ/I1mDyHX43LdCu84hai
	 BWj0TNTAxktEkZAIrEEjEZGrFJNhoAmkysMXrC+sRZ3l02NYctwxdQeD/AGwawU3XE
	 tCGtyKIqI4uKE8lqSOsBx6CQ3fM0Szk6FLg+RGYSTx1upVMjkRUGyxOxgiYIlMAh66
	 G0T4DV/dzFf3erH5qc9wmPOW60i9EcE44M3qOWytBB63OOmG1QOXRJtcVIP5g4HaPr
	 ygM1jrqQtUZgQ==
Date: Thu, 10 Dec 2026 17:52:08 +0000
From: Harry Yoo <harry@kernel.org>
To: Hao Li <hao.li@linux.dev>
Cc: vbabka@kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
	cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 1/2] mm/slab: don't set SLAB_MAY_ACCOUNT
 for kmalloc cache copies
Message-ID: <axrmaVXka3x2zKDO@minisforum>
References: <20261210124722.154275-1-hao.li@linux.dev>
 <20261210124722.154275-2-hao.li@linux.dev>
 <axrfGQTyFVpxAcvB@minisforum>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrfGQTyFVpxAcvB@minisforum>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DA5B12000D
X-Stat-Signature: htop7jejgqwqgfr8cbn1gq6pmwgg4gpp
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796925131-378589
X-HE-Meta: U2FsdGVkX1/dqhax8W5LNrBdelKQU8ddiWQpNLi62Mnnm39RX9AfyeWH1scWUrFCPQsii5sSx7Oa9CyYBFz1BFie1aIPnPousesRJlmkpoStsOprIrs5OVtJgVdokkZjm+1LT9HG6XWjL/Cglj9bXzgYaX8bvLro/LtktyDJlnD1VJ6yQpjn+r9+ny485cJKQvQ7b8ifiX7B0ykuW5xsG+MT/Aso9jN53FMNbAz2D9XhGK9d6rYq72mQ5/5v0qLTdKEgusmT5o0/81vA/DlCUmM5+Zlq9QjK3IvQpaDYOd+ChO9n23YOd+SPt6kc+S9O0pUP2Crx2MfrtRMOuEjlS6nsYsmfpVUVh82hWVJSLm6Y/fQQPqrBF1GK/aoeSxdByGc+9f0dQ8RAvQ+KedB0OqIaY+2EX88fj9fKjDIsQHNuVZ+C9nxvKTkWXxPIJLL69UWatRFUCD8I3rLMwqz+vBPI1NKty/8Np9VmESgd4wuKhnQhSEUNc55reR1G62ZK1ERNK1TaHD8OUvFuFEgmAJ+z3MCRnKayTo+kWtjSNKnJIyVy9JBgzWX4FBRe/KsXYIPerNehvMN3lIXbgVnrqOyYVRGBot0xlZetoYJbL7285DYe2Y8Anl/4hhQIR8ELe7z1VgkS7tuJ6M0OBxFSIMxKfWbVDvWEUshb9oxc7EVyRmcuIN9Op/Edj2zjqYxhV3aB2R8Y4SwFOm5Cb4SAP0WIFKM9IsQOBBq05+LvZpO+xu22mip2ldhqzW08v/hxANAk5I9OvyrLkJPB2loE+QxxBFfnz7zCWXzOVNc2Qt8LchVrIE1ascYvuJ9N/2nDlWkHL5JZlSjAF4q1pX5msHZpZWP7rtlXnQ0ddGsDTpfno3XGnSn8A3cClQfEOy90etHCimI0vp7pT4wHVNlJWwo9DVVpRmAxvAYKUTkzTMefbeE27okdBtSP15C71hb4EhdbTe9+G5AtqcL7UAp
 /RY7VS3p
 RTIx8f2MFHW3RI8dV4UojXJSGFfRKEqxMrfdJ5jOacuI7hvfuRmS/vAIGxo30LoZSxWAAwcv1GeZT2+1lsb/VnaflTSrL18WeQ8aNRqO0Xyw4RcXptUpZ59p2DvRNxttk5RuXJZdU7+NnQobRAoHeyPmls2WiJMoMAt3upy2F5Em5V0eCeXjXKB0VvLEz0kbMRQU9J6EbMYnMRClJwScldKsoLW4IYoyyBjTs3EQuo3gpEhH9dVjQwGi6d4KI5oi1mc3g3zQRJCM3L7h7gU1h4aSVOlET9FKjQy/7FEbDZP5we/pPGLVb1o/WGIukJ1SxbiXGVsrjuWdzwTZfU2rFOGFpCyELiBKsQ54T1DUdkQIuXywiH8OcJKPhs5fydm05FrifrmP0VPeGMPsqqsUJrQHxuZbTa7DYHeYKxvqebe1UEnUzSHaMC/5lU6B1nRyLQuIYe0A7d5mt2uApLm2sXxghkbwt9EwV/IzQrKt6vB+7XnjUcnl88dqLL8uMj4vKX66Ksb9YynISC/kfvbpNWk57Aw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:23:10PM +0000, Harry Yoo wrote:
> On Thu, Dec 10, 2026 at 12:47:05PM +0000, Hao Li wrote:
> > When slab_tiny is enabled, KMALLOC_RECLAIM is an alias of
> > KMALLOC_NORMAL, so SLAB_MAY_ACCOUNT needs to be set.
> > 
> > However, the current code also sets SLAB_MAY_ACCOUNT for
> > KMALLOC_PARTITION_START+1..15. This is unnecessary because no
> > __GFP_ACCOUNT allocations can reach them, so we should exclude this
> > case.
> > 
> > Signed-off-by: Hao Li <hao.li@linux.dev>
> > ---
> > The Fixes: tag is omitted because, although the initial logic came
> > from commit 7def2e8549e5, the recent commits ec81fa8f7dbc and
> > 08c78a6d33af have changed the code structure, and these two commits
> > are not in mainline yet. Mainline is not affected either, since
> > slab_tiny can't be enabled together with partition caches there.
> > Therefore, a Fixes: tag does not seem necessary here.
> > ---
> >  mm/slab_common.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > index 464695504248..2c36aa74787f 100644
> > --- a/mm/slab_common.c
> > +++ b/mm/slab_common.c
> > @@ -1017,7 +1017,7 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
> >  	if (!mem_cgroup_kmem_disabled()) {
> >  		if (type >= KMALLOC_PARTITION_START &&
> >  		    type <= KMALLOC_PARTITION_END &&
> > -		    !slab_tiny_enabled)
> > +		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
> 
> my brain paused for a while reading it :)
> I'll change it to !(slab_tiny_enabled && type == KMALLOC_NORMAL)
> 
> and squash it into
> "mm, slab: rework KMALLOC_RECLAIM handling of SLUB_TINY".

Oh wait, no.

This should be fixed in the merge commit as slab/for-7.5/slab_tiny
doesn't have the type >= KMALLOC_PARTITION_START && type <=
KMALLOC_PARTITION_END part.

-- 
Cheers,
Harry / Hyeonggon


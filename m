Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62694606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtMSs5HN
Received: by kanga.kvack.org (Postfix)
	id 50E7D6B05C9; Mon,  7 Dec 2026 10:34:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BF986B05E4; Mon,  7 Dec 2026 10:34:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FD046B05E5; Mon,  7 Dec 2026 10:34:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 135F66B05C9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:34:53 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 866BE120305
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:34:52 +0000 (UTC)
X-FDA: 85517584824.13.40F3F43
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id E04C6140003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:34:50 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DtMSs5HN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657691;
	b=24chVr0ODT9dzcoak1aoI9QeCVbgnGKxNMZ0qXHy76v2bDOfRx9wu1pNuLn1mGMbdQImvf
	GT8/Tj9oDrVJQuV9GLvpTsZnBcTWWPnDoKnDe6708D8fFuWkVE+wkYwkwRvP7XTDDPCkLB
	Q8I9gDnxW0k3CmveZIb/Jua+JIl1YIk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+uxXsgcqleITlZAr+XdLYTbDBbXhQ9Xxd+gCJBK8q9A=;
	b=p6fyHBIDOOpe83M7j4ZQ7LmOS/Maw9QdLFslkhIglHacEP9qPuEZIvOEHfCTpRIAoJxQIG
	KEFrm6JTqLcOjk2zyjt38nqCADEshLmIPJCPToAUrQK8Y3IlPVqDXD1DfeVzdn/J+tkP6a
	I9xiH/ObN0I64sY4zZNc/H+KzAxQi/g=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DtMSs5HN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C30B621F8;
	Mon,  7 Dec 2026 15:34:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE55C1F0093B;
	Mon,  7 Dec 2026 15:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657690;
	bh=+uxXsgcqleITlZAr+XdLYTbDBbXhQ9Xxd+gCJBK8q9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DtMSs5HNEpv3ySw8YxHzudDUucX0W8N8Dvg2v+Wy7XiIJfwuMKEfQKrP7NB5OyFpB
	 O6aGx3FJaV72Wl18akvvQd+JqGX6N2NB1yCZv8AIhUeWWM64zDClJd1zKJDIVLRrxR
	 RtxpIfsMbXWhtE8ZCNQKXwfYSfFVjJlWb0SrxPghPCAkMAU6r1UkGDbx2cSrpsznN/
	 50MHmZbq+Jb9rJmY+1H4MCUj8unaMXQKXBsicBDmYyOymfs8ZU4mVmtvzMv/FUVC+b
	 DWVPwlqjUCOp69bfVhLTSlwaTEYG8U0uPAF9NW20EPp+NzPWjEREOoaUlb2rxdoPPC
	 pmLRwOJnHAwDQ==
Date: Mon, 7 Dec 2026 15:34:48 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Kees Cook <kees@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chris Down <chris@chrisdown.name>, 
	Koichiro Den <koichiro.den@gmail.com>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, sashiko-bot@kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm, slab: guarantee kmalloc alignment for
 kmem_buckets_alloc()
Message-ID: <axbHZVUUgnBVoCGu@thinkstation>
References: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: po4xg6i8wdtoeo79ni87bqoupxq34qex
X-Rspamd-Queue-Id: E04C6140003
X-HE-Tag: 1796657690-325526
X-HE-Meta: U2FsdGVkX18HxN1HNHV7/G03i/tg/jmPFqSJl+0S2fkh+sTkBuPYQa1SEuPyQxuZbqrVTATTEAb8RBw6gmKhmLkqCwEB6i1Nlh1MIr90N5MwOrjquxOY6Aq8Mzdx4gmNapyy5ViwfYy/ZeAbwGlaNJsnNbod7cXRzx7MZmhCXgrT15aKCkiSXhm4zEldN7TUuzAK+VespaXcJEUaAXOkKIZc/eNl7sOs+S8/7ihP91whDoFDq49TDq6rnkPX8kfPiJQJHLd3jWg92pqqNqXDG6qOTRymHIDu54WWO3qQdUKFfl/oFedwor1PVlHTbaPW+OUtTSt5e5QggECxeeNGapHckOsyCBmFE6vOFMOr9QV8X4pRo0wWEUkmtxlfTb9GFGX6r6FDUE7mPnVgs5c3D5H+C+eNGdvVqsVD6r6uMPwdu6DE/D5VFxHE4mx8Wg/Ybm548Q9yU/6mXZIefnVVI2SIvxtXBZk853LOXvbTw4gRS1Zc+LkUVPU4oB8G1dMVAfDeSYuPvPyRGovvZX8zF26DGwQfVDWpjLbl+FnZD3KQ67pL/13yoZxA9vBp0MpH8jNcb6nUXDxoKa4t+rDkptHgtVNv5b37NKCMrz8ahLvj+LuwKCu6J8uagWr07vxOrIQn/xJz2qIolh3/9ui4n/OkSt1/q75PCBwrBQR+MrQbAAgxPCxcJka5L9Gxqb0jZ/VU4igDrDlw/fO/cDdiXyyTHOiQSvBLLLOaaBktk8D6vgbRNQ+RzTh9HCgLZ5bM978n8mOguGQywvxbvZUv7Jc/ZD77BvXVO3TcNN+Kk5+EhtbePofNpPyduBVHJCgjepe+GJkgkDEKMGF2dhCU+UD9xJ+0+Xtgl+QzRqajQkR8+4e+N5huovqlF33zVjMMPZlpRwdLOF6Mt7l92AmyP57edvemeaTzdBGWYe177eG/NRbESSl4EugrmsBR+/itzTIBhHbAglcsmEAw4Az
 i3tF46V1
 gTLH0CFDderYwkawTGXGSX/nqfDyc/91vAc/pPOnfdRyBFVPuZKh6jqdgW3Obwq8NEL8O3/hon+F5BlGwE9GMuPA25T07/wfQXjUWtemsSGkIr3YNxwy2CM478hsg+gdxq6YqJ4b9Nj7d4WUxSWmGf9oSnGLfzTsRS4XYMgIYhdUyMM9hRqX3YzsgDCTPDYoRM2tTAdYu98SBk0Sl6udQRDS+Sz1HHqWFtJagGfuazVUeF++OXFX9sODVTvj0Dt9B7WDw+6dVBdMI7igDEfCEDGQujh3CPvQspN8gJY9WpdswvKapynPap/ocOjYz7F1DnxnVKxDTUcwY33Qn3U9wgAqwuDCrP0MFY3OxUOEJiG96eJOkcNMGx1We0SyYf4qVj9CbQU7A+gzrVU5sJ5echd8NbLuOQ2qDJMLcPqadlOwmtRB6d682SIirCzU/W0H7sdPk+fitYYp6k8zcWIVbw+WLIaqwR3JlOqD+w9WPbbUgmlQ7S8O5VbafCEjhta577sLlHbHqne1E/jekTP4Tt/afi2WF/RiS9J2p0yA1aUiqp1t7j0bvOnnIWmqV/BXed2ift+Redicph0EVxT70CMSjqCMNvU2mJHfEj91pFX/FGlVeV3B0oZ6ZCQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 06:17:19PM +0100, Vlastimil Babka (SUSE) wrote:
> Sashiko report for my patch suggested that it broke
> __assume_kmalloc_alignment for kmem_buckets_alloc_node_track_caller().
> However it seems to me that's already the case for kmem_buckets_alloc()
> which does have this annotation but indeed the buckets are created with
> no special alignment.

Uh, I thought buckets will naturally have the same size & alignment
but overlooked that buckets could have separate alignment e.g.)
due to debug metadata or KFENCE doesn't know that it has the same
alignment as kmalloc caches.

> Since kmem_buckets work like a private kmalloc() array of caches, it
> makes sense that they provide the same alignment guarantees, which
> actually goes beyond ARCH_KMALLOC_MINALIGN guaranteed by
> __assume_kmalloc_alignment.
>
> Thus ensure same guarantees are provided by extracting the code from
> create_boot_cache() to kmalloc_cache_align() and have
> kmem_buckets_create() use it, with bit of a cleanup

> and comment
> clarifying that __kmalloc_minalign() is observed too (I initially
> thought it wasn't either).

Yeah it's very subtle :)

> As a side-effect, the non-kmalloc boot caches (kmem_cache and
> kmem_cache_node) will now be aligned only to arch_slab_minalign()
> instead of ARCH_KMALLOC_MINALIGN, but that's sufficient for those.
> 
> Reported-by: sashiko-bot@kernel.org
> Closes: https://lore.kernel.org/all/sashiko-outbox-247997@kernel.org/
> Fixes: b32801d1255b ("mm/slab: Introduce kmem_buckets_create() and family")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

I hope we don't need to guarantee kmalloc alignment for buckets in
the first place but that's what we have now and this fixes the problem.

-- 
Cheers,
Harry / Hyeonggon


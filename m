Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76ACA606A330
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 19:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxYVMW93
Received: by kanga.kvack.org (Postfix)
	id 8D5686B05B1; Mon, 21 Dec 2026 14:45:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AC946B05B3; Mon, 21 Dec 2026 14:45:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E9AB6B05B4; Mon, 21 Dec 2026 14:45:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5E5B76B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:45:54 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C2C481204B8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:45:53 +0000 (UTC)
X-FDA: 85569020586.05.B3E9C56
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0C93B40012
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:45:51 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SxYVMW93;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797882352;
	b=PS+djJgo9ZTPfa68iS0qsbYRlRB2c3CLh9dCpjQJCfvim1Cf0cCz8+N1S5C7lUaTtsJF1g
	ypyMoNAKsU3PVN6HC40UJ3FKPNsEFS0IjuYgLz8bpF9foM7+dtzE0T/+KOsexFgu00qfDA
	Fin585RhBQlxrJmc/4PXyivIOF5sg+k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797882352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4AzduUbjelHz9ktGTWx4hD4k5UNcpXo1dX0Wsw9fYck=;
	b=KtHOXuQHJGYhKnliiv8g1+wenUHCkJsIQqBvGqTKFh02gceV7g4AidytArwHse06xQ3IZA
	U8rOj8POkvOBPNc2T6mykp07pdEMxYc7PnYL6tXiFmPhkw476sY830if0/zfwKQidTkuw/
	LRu4oUyYUyTMRrZjR9lm2a07TjoQceA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SxYVMW93;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 730144146B;
	Mon, 21 Dec 2026 19:45:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D985A1F000D9;
	Mon, 21 Dec 2026 19:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882350;
	bh=4AzduUbjelHz9ktGTWx4hD4k5UNcpXo1dX0Wsw9fYck=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SxYVMW93Y8/JdIDs4M+NtbhOlRF4Dy+v4bmJyq2yf0jRlWeBg5VNSMEjmZ7UxtnFr
	 jsj3AcmkhcFHk16r6bg6PEMUqtyX/w4NKSudzzamDTQLE5goJmqTJSB1agEwfACOAR
	 PbVm9rRpXBgpdPeQlZmhQ/0/g1NWI0RqGlPJYMoQvnfbLk9hUqlNdRqjY1B84kBZsz
	 yzhf5YubvXtNiCUKTXWK/wnaiyPyZvSkXXX55KywTbXnYEHJNnIW53i8C0Z+jSOniN
	 JFcAemjnv2p7ARhMTxMgdxOsQA8p6m30O1Qyu9QmnP6Xnawr0Eyypgc8oyd+6AGvsx
	 KsEIHJp/Hrl3w==
Date: Mon, 21 Dec 2026 19:45:48 +0000
From: Harry Yoo <harry@kernel.org>
To: Evangelos Petrongonas <epetron@amazon.de>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Huang Ying <ying.huang@linux.alibaba.com>, 
	nh-open-source@amazon.com, Brendan Jackman <brendan.jackman@linux.dev>, 
	Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan <surenb@google.com>, Zi Yan <ziy@nvidia.com>, 
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when
 PCPF_FREE_HIGH_BATCH changes
Message-ID: <ayl91r9S4k89i3ku@kernel.org>
References: <20261209140603.75745-1-epetron@amazon.de>
 <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
 <20261209223838.90502-1-epetron@amazon.de>
 <92386b2c-afa8-4486-89eb-6775010c00ac@linux.ibm.com>
 <20261221152809.274253-1-epetron@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221152809.274253-1-epetron@amazon.de>
X-Rspamd-Queue-Id: 0C93B40012
X-Stat-Signature: pqfb5k9ihrhzpiyx9n98i5dbdhtg8e4c
X-Rspam-User:
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797882351-35925
X-HE-Meta: U2FsdGVkX18Z8U7QV/TmlHTy9qT1cxLhlUEAlDI+H8G2p57hVE57zbEm1N1O82N/MOev9SAyuj++SrXBZGMsc+aS112oMuMdtylSGWjHsOqJRXIwC5kfoxwg4RoHstOrw7W9oV1NLuR3OAThILrvuwJ8UU+NACIkQlGuCHNBq7F2ijiR8d9Ve/YsNPXUnMLFR61dGw1zKf3w0Drga0TTzaIDc0tutax+QxNupOtKvYATYh+WcFOIEowoNcmw1PQ2AlPtrCLyU5kIOPRE7+L2q/jEFqyduYhD8Os5LsW6iOLYnWc/KTnTLJs7coC8fShxBDRFoVH6/IAKYDJof2KSVBZFBrF8dMsYCxLiHHcwzkdUjsH88UeJuslpQdqjSemBDMVWyc912wTxBo3qBXUd8kutp8y9ByYyUL4Rbgzfi6XbaWluT6PryW6Vi5+0K0YyTl25UKlyHiIaKpbXmJNDSJvxBuWvxiw/Up8nCDRcN+ZDRP08Yjh1D/Ke21wyMJeOFRXnBrXJKco7+tP2cDbxorfmBHAbO4Jl40uwU076nOs1FkMXdNPccvPsLPszLckploBOafgVgSnRAQ+JDdXERFr9o108ZYGDbPGnMVv54YKLuaBQRcoIO9JOn5cUsDtiInAJGva5RuD9f1fzwPIsMEArH/rjSRgPMhZ3WYSxFTjCjrgioHDWCDEaxFsgGNDVfKDt5U0Q5FWp3uG2rjulWpeP9ZdU52NMDQdBaDeTVvvGN1//P7PJrFlBRjHk9K5vmPGuNKwXb695Gg3Le7/0lnP9wDF3/msxF43hGqS6Ld4SA6ImdQ+rLuCnSIRUrZ4t4WacaxBJO7XqbH7LQqFMm91Iy0/+mYpeqi0Dxdy4w25Xfx4ILfmR+AuhN742r1uhLr5NUq/Lbj1pQdcnnTyN9nt/ko5LPxy3w5VtBGHGy1amFt3DiQ79XxBwKW+PHj1v0hyx0zq6n8ryMJrcFgG
 ppvjuJSS
 cPZDwEbO1nMVuwOX6r8ANLgLajx/J4xIYhjYYilat0cFaop5o+Bq8lONBnGwXOSzEzyPLL9/FonGLxnr+cSzERa0zPjH+6wBQ5PsulBRKmkJh3AXrynPCZkVi2b3+jAibMbJFnKTTOjhuhCmKLk7x1gXdJzhtkcj/2aXSHx00DY8SUPV5Ul37lcrJCl0Y9aF/gVKF1KydotXmuxDnJfEymowInWHV60QXsOLG/YU32YhwWn/rSzxgcb3aOSKbmgrgKIZUEpBmKPSAwHnqdMVEn95fBluxnDblaftp2/uBHjU+VKXvpac9NXBSpHDrjWk5Dk1SQlmLXXUvhic9g5g0qB/lzQGmQ1h7Y7+73gMOoCjszw9bsIehur2alIQYPpbRAaLLL1ke8l/odq13QbyGHtUmsgm07+yixVB1gR72tbOsKqX+tlzb3UDbRtQwvEG7ka9TcSy7gWIoeLEiGP12hPgiPM6hg/28e46IUHHl5Oq4KwwkU6mXgqJaTMUGxWHVDnfOaLAKpKkF5VF481V4/gT5gg6fZHF0t9on2gzuS9BQS0cUrTg3E3vX+bkULnSndXjCJOixdVV8q9LAun8pk9/Su5Uk1HpgMMXyPLOPNqTu/l1Phvr6GlanSsv0AWZ5fbGQ+EawqMQja3l/OuFMor+F7g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:28:07PM +0000, Evangelos Petrongonas wrote:
> Hi Shrikanth, Saurabh,
> 
> On Tue, Dec 15, 2026 at 09:01:20PM +0530, Shrikanth Hegde wrote:
> > If these AP callbacks are serialized, and if the allocator can tolerate the
> > values until all CPUs are online, would it make sense to call it
> > once all the CPUs are online?
> 
> I think that is the better fix. It removes the walk over the siblings
> and not only the locks, and mm/page_alloc.c would not have to change.
> The flag is a heuristic, so I expect the allocator to tolerate a value
> that is out of date for as long as it takes to online the other CPUs.
>
> For the boot path this is what Saurabh's patch [1] does. After boot,
> cacheinfo_cpu_online() cannot know that more CPUs are about to follow.
> thaw_secondary_cpus() and cpuhp_smt_enable() could tell it, since each
> of them onlines its CPUs in one loop.
> 
> Once Saurabh's patch is merged and there is an interface that onlines
> a set of CPUs, the siblings can be updated once after all of them are
> online, and my patch is no longer needed.

+1 on waiting for Saurabh's patch.

micro-optimizing individual updates while adding complexity is not worth
it (IMHO) when the bigger problem is that we have to repeat too many
updates on large machines.

> Until then, if we find an
> acceptable path forward for it, I would like to keep the patch.

It's better to fix the underlying problem than to prematurely
optimize things IMHO :-)

> [1] https://lore.kernel.org/all/20261215180206.2250996-2-ssengar@linux.microsoft.com/
> [2] https://lore.kernel.org/all/20261210103526.27255-1-epetron@amazon.de/

-- 
Cheers,
Harry / Hyeonggon


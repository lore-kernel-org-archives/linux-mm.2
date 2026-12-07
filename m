Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BA43606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9mgALCi
Received: by kanga.kvack.org (Postfix)
	id AD8876B05B4; Mon,  7 Dec 2026 08:33:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A89BD6B05B5; Mon,  7 Dec 2026 08:33:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 978436B05B7; Mon,  7 Dec 2026 08:33:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7531E6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:33:01 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 11765C099F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:33:01 +0000 (UTC)
X-FDA: 85517277762.07.CB6940D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 64AE7C0010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:32:58 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D9mgALCi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650378;
	b=nenYMBdlsfUDuYCRfwvGSf/XPgdZ+EbZq3tiSlWKh2ua3Rb0RLfY3vmVUUVF/WIGUWqgic
	0ZGVkxzmzOcGRmzk3VCY42ry2wmQJ/ssVqOBrKW3pA5KXwyHmhV/kZwwaBv+9rcwTKJqsV
	Fd0fJW9Ur6qIikc3VskRFlKFu/ahokQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650378;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c4kPyHbgXgV/QDO3DVDywzilM4D5muZ1RzCXPgPi2bM=;
	b=GoZRv50GX7Lza4mS8pCAcNKaaHZfc0mG+LN2vOonOyE2Wn2r34bwuX469/Gyx6At3XxKqN
	rFIRe+fIa3CnSzFOZVWomXX4AGRTn8VLtt+LkdNuMIwPoTwOGCOJ/kZ0vQyaHurzOzh+FC
	EGzDFpho2kJAxaBaiWd/WlwKInc0Pvg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D9mgALCi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F2A040A7A;
	Mon,  7 Dec 2026 13:32:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7DC31F00A17;
	Mon,  7 Dec 2026 13:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650377;
	bh=c4kPyHbgXgV/QDO3DVDywzilM4D5muZ1RzCXPgPi2bM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D9mgALCimltagwpbGuWpAuGtP9T4c220hMTEDj8k3lFyCF0ZlbyhQ1QrF/zJZpLGE
	 Yq1hSU7sVTG/OPMBQUy29hwKxrTBh3yaW3y+pVu7PY0Iu734snF7CpCCTHdM+qXloS
	 vMSyEZAItJ1/bE2FUQdcUC0XoTbCrQXEYwAmMXnM9rsmtSLLs2oSjr19e65Nu5gawH
	 1SiCgDOA+cZlnjYg375x6R2iYpkYvb2LJUpAFnyk0rne1Ycb2E0SsaCm2aUoMNB4MD
	 ql70VilzlZ1rm0C0xcqR7dSgDn9+m6driJOfxAdSkrABHXAelGDMjmUiPldMPlR4Zd
	 R0oqcOVBgz9YQ==
Date: Mon, 7 Dec 2026 13:32:48 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Yosry Ahmed <yosry@kernel.org>, Usama Arif <usama.arif@linux.dev>, hughd@google.com, 
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	chrisl@kernel.org, kasong@tencent.com, baohua@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, 
	riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com, 
	atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-ID: <axa1c_3aLJ6HcZy6@gremlin>
References: <axLYJ4jGuzVBHqZK@gremlin>
 <20261204153215.3310837-1-usama.arif@linux.dev>
 <CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com>
 <c83e5dbd-9649-4133-8d7d-0092928d0572@kernel.org>
 <CAO9r8zNZUt7-Aaw-xjZiGyZP8CNN2DqoKqMQcVciiinN_rEkFg@mail.gmail.com>
 <20261204102652.df9598f8dbd35ebffcab0937@linux-foundation.org>
 <ab64d1bd-02af-4903-95b8-9c1cd00ee96e@kernel.org>
 <axZ5bA0h9NEY1TxU@gremlin>
 <58477278-bd76-4251-ae3e-c6b49e786db3@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <58477278-bd76-4251-ae3e-c6b49e786db3@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 64AE7C0010
X-Stat-Signature: m55gdorw88f64kuxxca4jgfj8nknggd8
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796650378-358034
X-HE-Meta: U2FsdGVkX18BU4VhjSQUj/QRCR18rbJWsJirEdkf0ObJw6tDs8dM1PL7hxCMt3m9Oux+O8F9P8Kfatp5EXBR9rFoWNd3O1G850UYsUvOQNYah1K2BqfgpWSFKoGf1lD2CO7Ig6Fhxumr5zRPMtOMgjssnPCzl1UEVSmiz1sSjV5dsyaGlq1PpYbDbCCa7pSZO1QD28lb4hXxnQ1aD21+WSIClqQbOKPVn6tGQWHeoXoJtxtPp4oJCfux4ioNTADjY+eZ8Jn1O4BCExhwqUg+mwgMfcUwQBwF4zEvJJcmulKqco0GhCaUQOphrtvuUxFmM5tr72pIaJ5zh0OIvmLJTl3aROu4KxyPjiG+5Zec9fgfc2yX38zZ9nkmFLXpw9S0Nih8qv2BydtXF4W8kHmPSTiJOwvXEYreaJq/wFRbpY+yR3pKc4rVFw68tbEjyLLwezUohiB8nxM6narh3aNc9QyzD9kQwDS/GQg6gexEP5kTC9zsill6KL/Ype4eGqZAsPx8wkZ90HCB0XT+KDc+6B7Dw8YYHvcN+/dd7wfDZGqrqlYuVJOnEtKUHk0oslNT7/swZF9vQ29WI3QU/wNOm+we++eZFbD+nC999ZyXhxHs48oZG5kb2krA5D3sgiYh5EsbLhqeA87ZelYmc8Xj/VqlVcrHzavJAxeBHQAbGlvaTPXDamVmCYvDceLl8UoU46y/tSE5pvJ601kJISLuG5kTC+RRVJPTry/4kTVMlwcwNgpuzUEkgHFMLma+2/jJgPF0lSdqYOEhJKb3BXvAmg6LRn0xIBLRVAjoe9v9oqhl2YFJltchC7RJ50dHleVYf7kDZIo9kb0kLFvIiyRL920AVDEYi19iHNFV9x/f16zcubWmxL8hyFYnALNteuzNtWKnUPHadW4AOoQ+HMNG1F3P39mbxh/1PpB47R7gaMoDVulJfjnHzapa4/XtdjdgN25qMkPIPELlsf00p3w
 n7EKwseA
 F8wYluzuj3sVTstooRbEQbOHZACwJwJiIp4HSl0s3pXLNzYMntB6uCamqE5CJ2nZsQLLERBPKG3R7XvIuz1nuXKydSepC9zjPr4G+HtpZfMOusGtpW8+EDJD0xy0P/iQU4bB56pTEw7C2dx2dcgG1pVYZUORjJDdA6wOpFe+VFgBxeJNN9JUrPXFcxOp4Fui5y9Qsu9G3RE1HyVqjy5umuBN1Lm4Df/tVg+waoI3tU1U0TZyNwPAEDxqcYKrffP1ZG/WCdD774UX4yhm2LAy7rIFB2xFUZq/7Uapaq9CU7rNEDQlrWnYFiaod3M7rmUeN2agdUEtgzu07LKMlB4pN1PlsXuLP0Cje2IRNxmlnPvUU1t9SuF+wvcWqhw6Rd7CkAPYDOxcQ3/sWWUJmWDyDvM7z/fNGhFn8Zd1tTTjR5mcB28s0S/an440zI6tLbKg+MCAZHO9dRgA09OYql8gpWvmn/p2iV/QaiZi3WbfkW+7/OqDbvIER3IEXCihKZw/P2Q71Ob6pGjPQZk0nN2QNmIpqjYCWGvz0Zchf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:25:11AM +0100, David Hildenbrand (Arm) wrote:
> On 12/7/26 10:20, Lorenzo Stoakes (ARM) wrote:
> > On Sat, Dec 05, 2026 at 06:19:03PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/4/26 19:26, Andrew Morton wrote:
> >>>
> >>>
> >>> As far as I know, yes, until something changes.  Maybe not very
> >>> "short".
> >>
> >> There is a lot of overlap with swap and memory.c, so I can certainly start also
> >> picking swap stuff in the next cycle. Until we figure out how to route that
> >> stuff in a better way long-term (and how to better separate it out).
> >
> > Yeah, we spoke about separating out memory.c before, maybe it's actually worth
> > doing something like that as a late-merge window thing for 7.5.
> >
> > That way we can get it done without worrying about conflicts as people have to
> > rebase for 7.5-rc1 anyway.
> >
> > Thoughts?
> Late-merge windows thing for 7.5 will likely not be a thing :)
>
> https://lwn.net/Articles/1111668/

Haha OK scratch that one then! :P Maybe 7.6...

--
Cheers, Lorenzo


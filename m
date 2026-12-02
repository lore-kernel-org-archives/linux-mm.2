Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69B64606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8tZ+zpl
Received: by kanga.kvack.org (Postfix)
	id 44E076B05CC; Wed,  2 Dec 2026 09:38:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FF566B05D3; Wed,  2 Dec 2026 09:38:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 314DA6B05E1; Wed,  2 Dec 2026 09:38:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 134E36B05CC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:38:15 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9EE23160344
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:38:14 +0000 (UTC)
X-FDA: 85499298108.30.8D1F299
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id EB4AB1A000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:38:12 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G8tZ+zpl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796222293;
	b=NfmXe91oGQ8nVr4odZtT/QaTIqVzUGzMQDu3W24L3RWYMpuTk40pwJv39HD0K5gwVA6gAN
	kUVB4lnbal50J+WE4b+C+HoMIYVnlNll1jLdr00LLYcDONm8k6DxneqiEIsG7dvU7sv0Xp
	r8lIzt/maVDifbKBu0CTmTSSjnXbVr8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796222293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+uIwE3g74Onqrai3ileYGGNIGyZAhhjualJYWF6aD4Q=;
	b=H3QIoZmL/vSjYsdYq8Lgop746j35rg8RQvugPsL3azBxf5xbbaiTRnG5O6JnoQIKmAsUmY
	zAvEz/BENn3y4G1ikv5sF94NOUiBPMUnteUdcfUJN/Vcz+SJrhIle3l9N1aVG6BP+07Sd3
	Dr7oGLQJ3lsEr+KZuf067SeIDNQFQtM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G8tZ+zpl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86361628A1;
	Wed,  2 Dec 2026 14:38:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2551F00897;
	Wed,  2 Dec 2026 14:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222292;
	bh=+uIwE3g74Onqrai3ileYGGNIGyZAhhjualJYWF6aD4Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G8tZ+zplW5l8ivyRDrwfdIAfyXtOT0vCjvqXwf4vuw87DnGRiIukZodIouIA4dRKN
	 46rFpBFrhxWAtduudVKbPpflDSuHiEDc8ZadgnvfCVfpI9uLHJx/o2RPukwjGwTwVa
	 LfyTNbf12xu/SsOb+Z3q9AMn8tCzTpC2VakGyjMJhJQ6mzeSaE+uLJjjYFmUr4IFZo
	 +VUmgvrdA8JLb2l6FC6sFGCt6Q8KR+x/g5vCFaEKyoDrBN+8gjvxlX77rTS2KnBrGY
	 xIBQEYL4lHpkHfXtYA4ATgx99HdDh0B5h75qUuMlZmO0D8kLei6rGKASsgtIAPjdF5
	 cI9oFpQQkou8g==
Date: Wed, 2 Dec 2026 14:38:10 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: David Rientjes <rientjes@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Christoph Lameter <cl@gentwo.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Hao Li <hao.li@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [patch v2 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
Message-ID: <axAtIMhdt9idAwA1@thinkstation>
References: <20261129212551.1812084-1-rientjes@google.com>
 <a851bc6d-2ccb-474d-b37e-37f2a88a1e4d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a851bc6d-2ccb-474d-b37e-37f2a88a1e4d@kernel.org>
X-Rspamd-Queue-Id: EB4AB1A000D
X-Stat-Signature: tcrjrrbgs1zn77y645qqdzhzi371jf68
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796222292-981571
X-HE-Meta: U2FsdGVkX1+nDIU5U7AXv18P7kj/69Cx93bAiC2p32Ovp2qLcNuv1kIy9dtFdP96//ggjKjM1rsnZbmQGOCtTIyq8DEg8cOjkL1k0aUNrhZFnstsIgRGCv78HDVHuZS0x3SLi4em/cZTpd1mnW4g6EY2Vm+NUlzJnv3WO4O98S85dPbqI2ThFeIV4M1P/YarI7nEt2Tx/qetYRV6cUuIgZzgKV098fO034I3wf4OLvKlcMUEyHM72A1sfQ/eFw/nlJpeFRtOXuzwxus7TNQSXTeiiIT8DiZV4YKzjVt8xpE2mYw9opOLOzquDkSLkGTZdVUC1ovbZe9StQKI+QLKLFIsJmLO7YaD5D4tRxgZlEsvuhVdxUcCMIsPjgC2r9GQlZRw/SyIgBbvvnT3Asxy/Bo/rtUTyBjoz4T+TJFCf0G6Eljn9YaO2VWMVVtBiXObzjJbn9LsrpUUi2JqgLI1fH0ptAycSeCZ/V5IHJzlVoaSWS+xjfyfBYlkyp7iSYMCGQXu5oh0GCcmVQUZ77WywHKDN/mpDxiaEgeNiP917rpsoXodtCfvYV/j5h7r4dSA42llezmbIBs5mFifn2ajj8COdJHeVWzEnXh5tg1WUIj7g570ISMAiw3npkUj9FHOnOSQRz7dgwiAu9ickqPwmHCp9WAY2wXeP55sCWWLkPH/geSF6FzaDcnVtVAbPGIM+XHJGYN2o/Pd5LjkI15HtMaYr6h4DPqWuG1G7rorvJ9Mca5CnxkvvFASicta/46eIJziUzPMHfyjI/nb97ZjVhNYOH9W9/fTQXJpwQ+2qfNDAfjyWmYWCR5kzTSzbGsobV407joTixnGPo58NErUvstZdyWBj+egjN/0Q4BkWu1w18bu28bKDuBHS1noLyL6PkIriAT5lV3C4A0VN8Z2h/IbEqf5Mu3GfLl27EZIXW9YDycw81uuwbGOfZ1HZg3LnbZPSrNvfMhlzsWneQn
 85hYwbCA
 xjoPJB7kt4S8iQ+XJQJdeomfsi8WCUwyNpJmaOIV7PgA+rlfOBRtl5iKbRPxT+kih7PoMa4QXzzSLC+HLEFxcabhm9zLL3K43xzyOtTpYUCbUOTynmUTH0K2n4NVicLBfk5nwAc/vMIvdPyW3H9bLLBb2eNRqGt9KdKbOn11GaxNSrsLB/GIOAx47aJSNS2hSt/o4yVdvC612v9FpgpZtDdZ+84c+rQkO6ftd+viLtL3UKKSD9KBTTK+LaBqJty5V75AH5L9AUdKt05HUIKByko7koOyuiUto2Z516jhI5fK84gs59USBSexieAxjEhRehL9JXQf9ZPzbdaieBUWI/USNTN+LT/7RX8a5ZdZl7xQYb/dKtB1oFVO/kzywcFE3baBcHqEfaEUDhJQ8DEK+r9d74jA7V7f0rLovj57UBejbXXOkwGAbDvTFadB07XB7339zGBg7UHpRyOx3hpfl2SKzIy4dj2ChVW2t
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:09:00PM +0100, Vlastimil Babka (SUSE) wrote:
> On 11/29/26 22:25, David Rientjes wrote:
> > Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
> > staged in mm-unstable.
> > 
> > These are two additional tests from 2009 that we've been carrying
> > internally since then.  They were converted to use KUnit just like the
> > vmstat variant.
> > 
> > Christoph Lameter (2):
> >   mm: page_alloc_kunit: add synthetic benchmark for the page allocator
> >   mm: slab_kunit: add synthetic benchmark for the slab allocator
> > 
> >  MAINTAINERS                 |   2 +
> >  mm/Kconfig                  |  26 ++
> >  mm/Makefile                 |   2 +
> >  mm/tests/page_alloc_kunit.c | 490 ++++++++++++++++++++++++++++
> >  mm/tests/slab_kunit.c       | 614 ++++++++++++++++++++++++++++++++++++
> 
> At least for slab we already have lib/tests/slub_kunit.c for functional tests.
> I agree that mm/tests/ is a better placement thank lib/tests/
> But in the end you'd modprobe slub_kunit or slab_kunit, which is not a great
> way to distinguish those.
> Could we call it just slab_bench.c? The "kunit" in filename doesn't seem
> mandatory.

+1

... I had a similiar impression but swallowed it :)

> (analogically for page_alloc while we're there)
> 
> >  5 files changed, 1134 insertions(+)
> >  create mode 100644 mm/tests/page_alloc_kunit.c
> >  create mode 100644 mm/tests/slab_kunit.c
> > 
> 

-- 
Cheers,
Harry / Hyeonggon


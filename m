Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0AE2606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dhkJgx8C
Received: by kanga.kvack.org (Postfix)
	id CADA66B00EF; Sat,  5 Dec 2026 20:57:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C85AB6B05B1; Sat,  5 Dec 2026 20:57:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9ABE6B05B2; Sat,  5 Dec 2026 20:57:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 801856B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:57:31 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EB26840797
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:57:29 +0000 (UTC)
X-FDA: 85511896218.14.283C789
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2ABDD140006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:57:27 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dhkJgx8C;
	spf=pass (imf23.hostedemail.com: domain of rientjes@google.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796522248;
	b=fs7PzcOwDAcQt8zzetEP49LuUAXpeuUu1+Mz1g3UXq9ltlUbHBxCrv8+tRJszHaTV1WVxO
	lDaDfcZhnXLgi/bqOqFJe01/SA9jJpoxM+aJcnC/0QDxPeVAeCzutiiu73sPYekc17VG0q
	jpluxPOtjhFYG95hOQ7WCFizq1Jg6Nc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796522248;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uJtzQLwMznkFbO8h//uKH5rnQd1WqADB6Fn45fK9e8E=;
	b=Ns6Rx8BWygard+UUgs+4nw+5SdQAl6KJLgpmPIFhi+fyUGhU8wJcdeacfwZQjC3VTTMweQ
	k3ezlt/mA73vRhOix0/3oZVed+w2ORHO6jUuQAfLHm2W+lZJHVkNHMMU47tUTQlmlVRWGP
	hqYDAbD0MSCCpdTdRmu805vQhRRdtyc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dhkJgx8C;
	spf=pass (imf23.hostedemail.com: domain of rientjes@google.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0afdb97abso32565ad.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 17:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796522247; x=1797127047; darn=kvack.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJtzQLwMznkFbO8h//uKH5rnQd1WqADB6Fn45fK9e8E=;
        b=dhkJgx8CDSSR+YJUyNUYvVznzwTwphx/L0473FvuFhfT2rsPnOomRjtuRiinPp3N9K
         dOPVYb7ndIccS+zsV4/cqanwTyh297jGvGsU3I4ep/jpgPCdHwlo1e4akVlvKtPGxKLG
         ctNg0vjnSoVY4TeANRyzzNonn6JcjgnY7c1HUjZrbteqmiR2gpAvkB4M4o9UxvlPRxEn
         yMstnMONAGJwP8OeOZxcMjn7FeLp/hHzOb3b+BOuW9RF5YD2KZgBfe4vUl3YtuTVdNNY
         2QTjhfmlTmXdbL5NateO03GEcmzdXFvRApnLIgMlI+5rAitsoaccio1SI0UZP6TDmHLM
         11Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796522247; x=1797127047;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJtzQLwMznkFbO8h//uKH5rnQd1WqADB6Fn45fK9e8E=;
        b=GCvutmRCfG47V4Dwl/s82vmzMU6I+2rY8Bin8PC+MfXdRa+EG/T6Rc5LsuNTXuMZ5T
         kceBXhqeOw5cvYg/bz/F58y8jLEJZSUutRzi6W27C/NdOhK4OZ0ci4MX8XMEzvtrEqhJ
         pHIcdQlWUnltkoXaSGmJPHOKG0IbE29hGZCT6RDFr6LNMEHjPWYeH7s7QPOTUa/PSrog
         WJ8Km/0YxGhFlJnKD+YPVvlRMMwePClex/HB+iZEVnJwKDnhiY4sqtx3lHY7ClW1p0kz
         O2bHTV3YUqHsithx3yJgjQ0txGzZCCEdxji9vHO5Seoqri0Pe1q7WoX6vP90pBmn0U4V
         KmgQ==
X-Forwarded-Encrypted: i=1; AL+hErFzZ1D5Lb9pgZT+vGFiwuiESM0XjeiyCmmQZir2qKhanX74SS7UEmRrcMbZkstwhwsBpWv+/2B09Q==@kvack.org
X-Gm-Message-State: AB4q+uFnOgNNT3ZRaIkVxIdFLNak/Z775k087rE1RLh9FjqJ4pMsR14T
	5YduBmXGwO34YHf9QR22li6spLwjX7e+crdDrKEqv+lDoErMvSaBwoFyrl5LvLSu3Q==
X-Gm-Gg: AZFdTZcr9GvwjBqK4tnodeU/Wcv20sgT6dR5xHwp29Ib6HJqOHG4sY47yuzckS+vYWT
	irjD3KJMRnMwdk7fFS3mktbSOW8jKkS0wwAv1uul8VAw2/UPBtOfSGFKihChiCTatfpV/fDtUQW
	25F/d+lbrfIdgOPzB9L/BnypSUfRxu0q0+4s7C9/NhmqYjmLZR2iw+rB2KAOqjuY2iaPppP3ymR
	68YQq6YfA4xrn0f9WIcmdcTiyoyKopidqRI0fvx2pH+0SeUi0kpVGqmYiTnU02I4xZo5gJfUMke
	ahYBv0dQ3moI8VZFwKahuw6BqdDI2YXYxKxgLmA7XO6jVc+5cFJWl2PdRXah6v0D1qRwKjsLdVk
	EmS0+piXEzFr0fEHWONciznT59ZZDTlQcQWu2f68nh4U5AJcYvhdZX860xruT9/X3tcAcj1pdEo
	KDi98f9TWLun+szPkrbzVI9YTzACoVJXJ1txJkq5XFt9Un2ZnxHYeKt2RB2oRHxR/dp/zJ4+NgR
	pJeh+OGE6vNmK5wl4acr9kaY+C5KMO659wQJ8Bz6emp8lJh00m8vQM2vTM8FwOtDkv1hC0a1aiO
	NV3iu38ROJodb5vJK5pyVE3BF2z74GMyVLOjR2iGDE4QcdwRkN2xpd+eVQig05+c8uFoffLXx0K
	Y7fnqde9vi3WvK7uzQWkBLkPfMLnnip+fprq+bcGn1aEDKOFICs18rXTjoFvHpDDF61fLoCtfnJ
	O7YHDyF0ekeKet9O8/5TRy4iwIsRHoC05NdE8Z1UWuZg==
X-Received: by 2002:a17:903:40c9:b0:2f0:a102:c16e with SMTP id d9443c01a7336-2f1f4d5b069mr1389365ad.18.1796522246305;
        Sat, 05 Dec 2026 17:57:26 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:4af:b01b:ed89:6bed] ([2a00:79e0:2eb4:9:4af:b01b:ed89:6bed])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm16082956a91.17.2026.12.05.17.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:57:25 -0800 (PST)
Date: Sat, 5 Dec 2026 17:57:25 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
cc: Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch v2 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
In-Reply-To: <a851bc6d-2ccb-474d-b37e-37f2a88a1e4d@kernel.org>
Message-ID: <114556d4-d622-b217-f572-32723b0e0f07@google.com>
References: <20261129212551.1812084-1-rientjes@google.com> <a851bc6d-2ccb-474d-b37e-37f2a88a1e4d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2ABDD140006
X-Rspam-User:
X-Stat-Signature: 3q6fwkch7zcpsrxt41tghqjjzo6rtqxk
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796522247-557143
X-HE-Meta: U2FsdGVkX1/7MRYjictKMNaAn1aHlDIeJAOeIHNIvkD0SrN325Z65Rqr8Q0VG34a4t7FOtSmEBkhcHDpmaxm1fWQ6TA+hiUn+iccabrEmNzDdxG2BdsvMcaXqNG7qVn6S0sEWXSOY/PV3WshJ5DXXQJvuUTI2GWohO9JfMKsJq5SDsheFzSClywb3JPfx6jAHqXZvN0oE5lkGbJULlvVwkmqDwARcEzD3J/4tHafh+XYEBCrSGY0MEPjZmGR315u8NITGRJuIFaSpuEtw3wpDT5PTv/HwwYBjau7D7r92b86ANsT1xfLUGHfE6f3ZIHAstYBegKFyoB+ulIjkfqKKGnS/J9rmoKjL2rae5cfJhFpLx6STqHUcDUJWgkfMrwv+NW4vtPITJNF0N4CucWHLmolMvfFZI7cqhHfn4oVdRbwcDPGtEWH/8CBm4xuY6XGPLvsZJ1ita1OLpUB/U6450UhvjaUwbwgz6DcsSg7sj4R0tMTr7tYtXH3bC55nnNrvQ3g6OqdNiZ5ZoWe+exUGlfNjgXzI264cZnuXT/eLzf67Y2mFPPYoaswy5w4yiX+DV97uU5hcTjGbuth5vvCUMmRoD2HHSo+N7v92h8ECyOqLjY70WckNfNEvqWwxrLw8DOQVpC3qS6GBOnNNjrTkSaniefRW4vxphF4gw7e56/3CKmBWQ0sS07Aig/DYJAwisxsgVZkzRbcOx0IwBGyqRG8mdDtGg1Sq30B2208ysTzE6a2+No4fSSWcObVve3i0JG0aViDHB7jyTbSTDq1Pb//beyCTv9FcXFEC78SELaXRKoV5pXqR9FeK6PT3kvvCeSr+8jf6WuCfAMr4i9LkhwES1pVtN1oBPF9x92SRcPai4UKfxsOZoX9IkS/QC9tbpZmgdvSb6vjMn4yFJrhdvNacOfPokjj4IKYUXNWLF2nHpc/s07E7rRWK6F0pe3AHKhYtBp7Ltg7spPC3kt
 Fz1ZKHFT
 ubD5pFmIa0EjbbP3j/IMBZZM4pX7agqtJs8ylCCexnAP8Ma2DoQDs2UDudt/NLy3esaySLqpC87hTYslaFTI5P/ZgU4a2zJC36WSNO3qsrpuwe9q7M7fw9BYaf/p6O9uYizEfFsi+qBkaOyl2V0x1CXwqDma4K05yA8q9GB8CzKcUU9Pk1Q+mMacsOTDLlsVzyHmMVWHSlgNbl+zuIBqsEwFvkEibrc6Fo0kJeU361kOktnZ2dsPqjnPZRvpoeOEY0bQr570yPZ92YBCzpEwWmzZzei3nirw2aI9PrAAUwG4AUydwFEPp7+MVW2YiLi+0r40AQP1RJFlQoWZl6h2+hPd49taQO2hDy5yfUZH/3C/4vmfolbyGxclpcRtmDPauBlN+XQ+gYO3rZkXSdY13IFmTJDk07/I63AnhaGYx6HJtEF8DAurZVEtM7r0XeV9SVYBm8oe0Jj8HqL996Autknw6HlwA8qoZ3pfCPByGmzk6OJJ4Fy1I99MJkAgXmL1JqX2p/gZlNeLoja5uRs/TYG+D019ABBR6/A+TSye/UdP3KZKoA0ukA5Ypdux/oDr9F+Agly5KzotsOxEqgKzE5U0NFA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026, Vlastimil Babka (SUSE) wrote:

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

Ack, agreed.

> Could we call it just slab_bench.c? The "kunit" in filename doesn't seem
> mandatory.
> (analogically for page_alloc while we're there)
> 

Sounds good, will do!


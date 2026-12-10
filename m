Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C3C4606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4EYQyJj
Received: by kanga.kvack.org (Postfix)
	id 63B1E6B05E3; Thu, 10 Dec 2026 06:47:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 612526B05E4; Thu, 10 Dec 2026 06:47:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 528976B05E5; Thu, 10 Dec 2026 06:47:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 37B9B6B05E3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:47:31 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CF1DF14069E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:47:30 +0000 (UTC)
X-FDA: 85527898260.03.DEC706A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 42A00160009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:47:29 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j4EYQyJj;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903249;
	b=0bvX6iF5VCk+TT+LE5gkZ8rwJBuobdL6SKmaoEAX5hjZPoM22TwHjQ0OlFymXf1ijDtmij
	/rmB/BkZ/ZOc2fz4KRjZbIatLTUaOrFF4TT9q8ZxJ2EQKdfsbHqCjFcQ9LXrQMqHRPeirS
	7gaezJUicf7GEF82+GQZYNeYVnRKGXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oQzpS5PqxAllnQg5wGAUt6vUfPoPf546xi2rBX+D0Kk=;
	b=HCdFwHq0hmfFrgGrdst0DfbM32qNC+SxCLN121f7om6uI3XF0yEqgzkqZOd+87Q96tj47g
	27/Vh1H3M88rL1WfTsK5MgmWxm3op7skBvM4jI+CzqWtJiJIxkQHnEZIr1cEtTAT7DIzqJ
	2agN2VmyXexJP5dPfUZ9GdfcYupybDU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j4EYQyJj;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE92162283;
	Thu, 10 Dec 2026 11:47:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702F91F0092B;
	Thu, 10 Dec 2026 11:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903248;
	bh=oQzpS5PqxAllnQg5wGAUt6vUfPoPf546xi2rBX+D0Kk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j4EYQyJjQxm8R10H1qjv5XgCoyeHqrN8WkTsFtsl5gbt78EgIBxeusXlRNg014bRm
	 TVrl1oGafv2HWRLGkHSuPq8rO7Dkxy17zYEX2KslFAW29Kq22DXFFvpVJggAKB5LaJ
	 P8NFM+bMkYb5k8kZtRS6cSrkiYwswYTu3Qa7EdfLJiV2u89k7BRWPac3J+C/EfeuDy
	 bkOmWR3nomV59P2WiZPOldBwzJsRBHNxuT24M5eDoIntj4HoUQHW9W6Rwod7Ps/ibb
	 LXRWEOcg8jRCLb/L7TbGWb+eWk2xgoQn0QGzsX1XLgU9oOo01yO8nIE6lxs5Vqs4le
	 ah7asYgvRjjJQ==
Date: Thu, 10 Dec 2026 11:47:23 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Qi Wu <shijing.wuqi@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm/secretmem: avoid spurious SIGBUS on concurrent
 faults
Message-ID: <axqQ9-DcA_ycS87h@gremlin>
References: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
 <b9af2969-574a-4a8a-a6cf-ac3b5bfe07f5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b9af2969-574a-4a8a-a6cf-ac3b5bfe07f5@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 42A00160009
X-Rspamd-Server: rspam03
X-Stat-Signature: yyf68q9xkzdi4kcofzba4p3gsosny8jd
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796903249-586213
X-HE-Meta: U2FsdGVkX1+LUSN+bF+3x3HBBw9Q1bTj3KsTfncCDzFpcMmqhBKaMnh8hwEba9zqT+BNoQbIC638sp1Y8wn1Es4767wPNG6McDrUmjOTdmegrW5Vehc8J1Nbe5d7pV4jTGQxhFnIiu+aNhkLq+Soc6rdlR++GSgnGDL9tSZVRl7WhZ48iSoLSqwtA26vMT/5xcF8bKozWKZGlyObRNaOSq1Araxccv7NbrikGXe7ttylUDDg+PXslnKi0llb03pn4lCD/Hnim79ywXsHwXM/h3fj30w8W+6j/S+YgJiO/lQKSb6FvsSkRVo93qKXb+RzVsxo3kqrAfbL6d8f3scpT5nlw+BBkanq7j0fT0hC0OouR1SBg9sfRtqljwTZZEbdXYGilbHYPZeswNzlEg3P++kDbN0xRxR82Yhn+l6OI5aOkLyKGwcy1FE+NlRhARHTY24/rzyEK6FeJosJvRAfH/N8qljizlLWNHmLwINGtR0m/hHuGLMHQmdosLgfF/hIIuAknwJzk9XQCkj/DOgDBrygoS/UKOBCVouArKdOrPrEWTpdkgKGfSjGYn6HbNuXjBit0CteFkXBfUI6f9SjLvA+Wx0kMwspQZvsa/7E/da8VaJjTysuQzxPy0ZWS65cxouN3oky5OnoEPpHJ38SOHouGkAQ7R+1QYTHHNChoQLYTYN6UU/P1AxA6+kkz43/wjaoJVJPj9iedaeCfm/rm/rni/fLlnCV8zpldRJnWC/4gU73moYz3dCTrLRbkpQSzSncCnPMkyrJ7H7rMoIIJCM8tNi8xZ2RTH+mfohfeEXYGCRL+FqX3eSMCJuWZN+34XWnx9v9Jx1E1pF7JXQXXq15DE/Uq4r0zJnsUObvoIdKGZ0M8BQ/DDgKJBXOjd0BO5Km0YZQA/OfHtuIboBk2HZssjXTgx6OkAO1g8CiCTv7XVdhxYJIMJFSk3SmfWoFaOctP9bRg19rC6jqJc8
 HkB0CVtx
 o7qS5EWxt5Cx3fLnWMdd32EEiauWqD9AwuQqeOrotH489lFk876MNJUNeApJwO/3YMdXDUCxb7KeF0VC4Ll1Uj/FCq4L7elEUNBUv8QAwCnkRAgK+6zEWORc/c+N9sJ+xbDidEsTjES4GvG2Dr1e2kkwFDMALg12lWNOF5lXMXHrnvjP64VGlm03vr7ema4WQ7GewRbBbImIkax0ASsp9UW1lwPoTrfc4IGAvFzGsMG2cA2KO5y7/ALddgWq48dby0tVhRtnbZQcwowoVQeSbAEc5VfFY73irLZM6MUhYhkV3K61XqibF0OQFF4brPwpg4Jglx50hDNxwbaBVgNmN4sUe6bzmjNcNR2UdBAKiAQVx1lrH14Cf7lcZHi3fYJCOmKmj1yRfes+ghb5DPOmylqUxNqYHKwFUFrci4mviJbsOey2buVz0a+cmyX75CowaKAYjAPdQ/YCqt1lcmr896qTdW7V4G79ep/yq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 09:52:41AM +0100, David Hildenbrand (Arm) wrote:
> On 12/10/26 04:25, Qi Wu wrote:
> > secretmem_fault() charges a folio against the user's RLIMIT_MEMLOCK
> > allowance before adding it to the page cache.  The page cache only
> > serialises the insertion itself, and filemap_invalidate_lock_shared() is
> > a shared lock, so two faults on the same pgoff of the same inode can
> > both find the offset empty and both try to charge.
> >
> > When the remaining allowance covers one page but not two, the second
> > fault fails at secretmem_account_folio() and returns VM_FAULT_SIGBUS
> > while the first fault goes on to insert its folio.  Both faults only
> > ever need a single page, so the second one is rejected spuriously; a
> > retry afterwards succeeds, because the folio is in the cache by then
> > and needs no further allowance.
> >
> > Add a per-inode mutex covering allocation, charging and insertion, and
> > re-check the page cache under it.  A fault that waited for the lock
> > then finds the winner's folio and reuses it instead of charging again.
> > Faults that find a folio already cached never take the lock, so
> > re-faulting an existing offset stays parallel.
> >
> > Accounting is unchanged: the allowance is still charged once per folio
> > inserted and every error path still refunds.
> >
> > A reproducer maps one memfd_secret fd MAP_SHARED into several
> > processes, leaves room for a single page of RLIMIT_MEMLOCK allowance
> > and faults on the same offset simultaneously.  A control run faults
> > distinct offsets, where no folio can be shared and a SIGBUS is a
> > genuine over-limit failure.  64 children over 50 rounds for the shared
> > case, 8 children over 5 rounds for the control:
> >
> >                               faults   SIGBUS  retry_ok  retry_fail
> >   before, shared pgoff          3200      939       939           0
> >   before, distinct pgoff          40       35         0          35
> >   after,  shared pgoff          3200        0         0           0
> >   after,  distinct pgoff          40       35         0          35
> >
> > All 939 SIGBUS in the "before, shared pgoff" row succeeded on retry,
> > which shows the folio was available and no extra allowance was needed.
> > All 35 in the control rows failed on retry, which is what an over-limit
> > fault looks like.
> >
> > Disclosure: an AI coding assistant helped analyse the race, write the
> > reproducer and draft this changelog.  The fix and all measurements were
> > reviewed and run by the author.

Firstly, thanks for disclosing that, it's always appreciated.

>
> Who cares about this races?

Agreed, this is just silly. If you're faulting stuff in right next to the limit
in parallel then you're just using secretmem wrong and tough luck.

Adding more complexity to this is unwarranted unless there is a GENUINE
use-case.

--
Cheers, Lorenzo


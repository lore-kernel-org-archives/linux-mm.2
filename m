Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9FA7606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fN4wxRw6
Received: by kanga.kvack.org (Postfix)
	id 90A946B05BA; Wed, 30 Dec 2026 12:40:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BCEF6B05BB; Wed, 30 Dec 2026 12:40:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F9706B05BC; Wed, 30 Dec 2026 12:40:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 592D06B05BA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:40:58 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BB04E140BF1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:40:57 +0000 (UTC)
X-FDA: 85601364954.17.FA5A7B8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 23724140008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:40:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fN4wxRw6;
	spf=pass (imf26.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798652456;
	b=civG7+3iAtV0a9X6xQ+GkIUQv7V9XjNt+sOWUSXQ7OhQGODnLJhA1EgV2WuObyhvxZi4YZ
	hNnJcKUpwcibOsI9WzR/dwAWS0TMVdU4sDBtjZwiFSrfzunRuwDn8N9A7io8a/VOey4QUd
	z1I0wkXemOsz6JfbZGm67msccMVbB7E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798652456;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oj8MUpZCzSHD5nNJKfV9XeVR15qU7yAqFchYMtohgSg=;
	b=OH6zZZHXLDPFkz/AHt7e60pzXeiclRP8MAS3HxRDcB9kk5tFCvCt5QqKTlHX1pk13NHcQA
	8kQ+XjjEboj1icQ0PufeFIRT240ZPd+oiiTtGTtP/rx+gbJXCLwaTzx+unPXV5YDJNCjlY
	SWQ580PgTjSo8ja0FERM68xNrLhPRwU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fN4wxRw6;
	spf=pass (imf26.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 54F73400A9;
	Wed, 30 Dec 2026 17:40:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4EB1F000C2;
	Wed, 30 Dec 2026 17:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652455;
	bh=oj8MUpZCzSHD5nNJKfV9XeVR15qU7yAqFchYMtohgSg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fN4wxRw60Pyq1gV7tNLA0CBP9jo0d8b1mTlHd2FztbrlQZbuk0UDPl0DKvaZyfw+a
	 WNhSfmGB7rpRLWcBuAFJMqSgurTsex7FqrzppSYMzVhBVeamhrdnSe2DKSiJLvR/Qq
	 DLcTUxBn4WpymOoLHEHwFWuxOweChf9GCbQyzqSupTTNWkfJpF64Ro2iQKVFKRP+j3
	 dE2iqJNUIBOeqrEQU0gs4Fsdv6rYA0KLK2L7p5cp4WCd3qmGnaUGrbJitbpgj2wzjV
	 EVXy6R2JibX9siYsfI1yH39JZFQNiCMRj6wjFlfnTTw3VCPBW6bhw6OEjZsN8SGTaM
	 qroKsRbMma5Lg==
Date: Wed, 30 Dec 2026 09:40:53 -0800
From: Harry Yoo <harry@kernel.org>
To: zzallirog@gmail.com
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/page_alloc: inline free_tail_page_prepare()
Message-ID: <azVAZIa8orCs-E-e@kernel.org>
References: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 23724140008
X-Stat-Signature: myaf4swbjcmigr9mkqagcbqikddf94g9
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798652455-583067
X-HE-Meta: U2FsdGVkX1/9B3qI7DnAk/jV4+WDBhRL0EbWietVN+VOhzy61ij4bf0SGepN1j9Xoq/2YkeGp9MT7ZHMIRCvSc17kaMWcLjBh9wrmoox8ffD9cygtuBAtrXtZ5X4TeGO+sZKbQV3jCYkjxdnB+V/KZdd59VKZ0NMK4s4dAwKyLIVNSb4BkaqsAwfGpRkqNPsUT4DIzV48wsMWYmxokc16z7TwXdY/FM+5h3NGMPusq3m+wIxW8zzUw2BCCqg+0nF/59q/KEGvHvVmlXfe4JNsMMBE9HRhPiIDkCb65RC7WkEMX2ifymOUuDZJ6ZW/AMxHfaiSIan42pDw5RBbxHd3WLm5gxMW5NjnwnEafm7k6pC6+Hvxq/5YWx9z1yH/LG1azvLlNtHGGqrx8VrOdL0e3jgYH9qa+O3jucGhGbERJe0/veScgBTC1w2Zd9XOuK7jfanrGlu35/Ifn1vEFYd/6c0dHhDPp6nWZ10TaNgQTouNYQu6ivcj/Hg2zpeSwnA1hjm+SLnJ8Ag5wm7kW5I3fCtEL45x9nX42rezEsCyXr+p44ftH/G1B9MfGp91G6W7iXwdNng79XXiPtos0ZpkQdDrNwKmT+2G415B08DI76vVpxk1XGrksvEa3jJT1FtNDNDu080ozxArhWISahuPUDB2Q+iKf6deoJm7FWduw63YHKYu88wvSrrvHU59A6+x+ZI7fWlQqJbBWN9QNBF4kaOPJ9xkyy3xkVmEl/92hNmV0+eiQd6fCSnrqKvEAQkWgIdoIjKdLDbKMSOb2JgtSCijiP2OBUBJaU1QHxpeXVFN3HUebUEd6rRGgHSlJbvoowx0L45pmTCNR7Eryv25vn60B9R09XvwX65ieAabcVyJdgt66xAZEZB4bew0iq6yPXCtIn+Qp3CsgE7WLyN2rEvnpTCdLblfEClgOyOdw4URi8/VDKQb4ASOTrbEpV1+Ik731IQ/gr5SDaevZA
 jTuyEbzf
 YAuUvAFDcXr8kspEL6bZbSVH4P/vK7Buib0Fy6Fv8ZB+Un470KaX7iqy2hVx56gy5E/8rhGMXvJv2T8ykILnvvK1ms5ZfCLxq6LGEWisw594DfZrSXNu/dRlwM3BH0oyQBHoyweyt2KHUdd8GiJgCsbBAunzul3fm3ujhObs/M1NHM+3XvZtcESsIasKamSp9PBi3HJfc3F1jZOJdfXv+2l554thF7neKYdlSj4ZoYLrqBHjSglrXVb8rheGjGhd+3ozWgcLIB+FFB2K3WbLzijLSf9UgjkIH9DUuyQ4s8kAIGc9jXchiVVlG79takKL/fVCZofxFxpuO4OV6UmYOX4bcpzk6Yb++gueBOmwPHu/IPU2afYVjhD/Og5ZPce4zUfg6yYHQNiEf0WgziRtIXeDzOsmPiypfnfVkcC3y4gaCpX2I7IfndflXFi0jkOZ1Jr8lVfx1Hq+uZcMu60/lJ4hrwP2hIFK2VcL2MkREWO8pbrUKB3s+O++Bbdow5K6zZdOapf37tBjvsqBp9vu/BcjKuCbrrSOcVuILKPxECxtH7qs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 05:12:38PM +0200, Ivan Bush via B4 Relay wrote:
> From: Ivan Bush <zzallirog@gmail.com>
> 
> Freeing a compound page calls free_tail_page_prepare() for every tail
> page, which is 511 times for a 2 MB folio. The function has one call
> site, in __free_pages_prepare(), but that one is inlined into four
> callers, and gcc 16.2 keeps free_tail_page_prepare() out of line. For
> all tail pages but the first three it only runs a few instructions,
> with page checks enabled (init_on_alloc=1 does that) and without them.
> 
> With Safe RET, the SRSO mitigation of AMD Zen 1 to Zen 4, every return
> is mispredicted by design, so the loop spends most of its time on
> these returns.
> 
> Mark the function __always_inline, like __free_pages_prepare() which
> contains the loop.
> 
> MADV_DONTNEED on faulted anonymous memory in a guest on Zen 4 with Safe
> RET, CPU cycles per folio, median of 12 boots per kernel. The change is
> the median over pairs of boots, with its 95% confidence interval:
> 
>                            before    after    change
>   2 MB,  init_on_alloc=1    21440    11654    -45%  [-48, -44]
>   2 MB,  init_on_alloc=0    15968    10441    -36%  [-44, -34]
>   64 KB, init_on_alloc=1     1804     1492    -18%  [-19, -16]
>   64 KB, init_on_alloc=0     1607     1433    -11%  [-17,  -7]
> 
> There are 511 fewer branch misses per 2 MB folio. A whole cycle of
> fault, clear and free gets about 4% cheaper with init_on_alloc=1 and
> stays within the noise without it. With spec_rstack_overflow=off the
> difference between the builds is within the noise.
> 
> The kernel text grows by 1.6 KB.
> 
> Signed-off-by: Ivan Bush <zzallirog@gmail.com>
> ---
>
> Built without new warnings: x86 allmodconfig (objects under test),
> allnoconfig, tinyconfig, i386, W=1; arm64 and riscv defconfig with clang
> (mm/page_alloc.o). With DEBUG_VM, DEBUG_PAGEALLOC and PROVE_LOCKING

> a tail page with a corrupted ->mapping is still reported.

This sounds bit scary.
Could you please take a look at what went wrong here?

> The mm selftests
> split_huge_page_test, khugepaged, madv_populate and transhuge-stress
> give the same results before and after.

-- 
Cheers,
Harry / Hyeonggon


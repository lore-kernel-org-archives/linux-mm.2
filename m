Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4245F606A334
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqumb9zx
Received: by kanga.kvack.org (Postfix)
	id 5D7166B05B7; Fri,  4 Dec 2026 10:15:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5AED36B05BA; Fri,  4 Dec 2026 10:15:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EC506B05BB; Fri,  4 Dec 2026 10:15:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2F4D56B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:15:00 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A157E120473
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:14:59 +0000 (UTC)
X-FDA: 85506648318.09.E5E8163
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 0BC1140014
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:14:57 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kqumb9zx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796397298;
	b=GvC+F2NBrfV1l0YgXXajTZ7C3EvmUljFvt8ZG4tXz9mLY7vcnVeO+HAugBWVVaexjIDn68
	8ToU1FwlpdTzby3WbGAzX7KvKcJpAtzKI8MQvBvhXXOsmJcr3KQrMQWc8K8mGjrp3W6PKr
	65+1Bd8LwYClG+RNreo/1dUdEXI10Ds=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796397298;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7BwvOUzjta0q2GnOMXq7PbX2DFp2qvrqGiogdKmhvGA=;
	b=ylqeLbIhCe7h+gDA//XV07Pfma/Vqfsd+MNyBc2PjeMlrfC39YiTpIR+dyp5ke+n587hAb
	7NlU3jSAwWqpO+PsCtbvCdTRX8FPL2W0CDtbLmMi82u0YAK0hIwg/mWyXhWtMEi3ohlrhZ
	+K47oLOIN/wR0nShGQ9rmTLORKvI4hQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kqumb9zx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D958C418AF;
	Fri,  4 Dec 2026 15:14:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F08E1F00939;
	Fri,  4 Dec 2026 15:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397296;
	bh=7BwvOUzjta0q2GnOMXq7PbX2DFp2qvrqGiogdKmhvGA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Kqumb9zxqfzwZxAzfIYPLyxiPZsRXk0XMpEZKeT42V1IvfX5navP/9Ns6V0JtQXmn
	 A2iBIj1lgE428/yHXh6Xhaq3fR3RA9BTZbUYIoof+tV8g05LEJ8IYh6OzjOkz0oRyq
	 GMGicWegvh4mfSoBRN0vJvGpsOrO80W319n5MhoHENF5jnNPUvRGHKxM6HkrQBrdpj
	 IOGJGXOzz3WpETItu8NPYrRu2xgDjHxtYKJpkC0KfmFZimYJ1H2zQ9GmAY6ynleV0i
	 yHg17IllVD/RpZo4gkOqeu3GbLhtlKxdLRjjEOtK6CgVyb07bZFfd7Q2Q9AcnfeQpT
	 u4Jq4vE6mo20w==
Date: Fri, 4 Dec 2026 15:14:54 +0000
From: Harry Yoo <harry@kernel.org>
To: Li Peng <pengli01@cestc.cn>
Cc: vbabka <vbabka@kernel.org>, hannes <hannes@cmpxchg.org>, 
	surenb <surenb@google.com>, mhocko <mhocko@suse.com>, 
	"brendan.jackman" <brendan.jackman@linux.dev>, ziy <ziy@nvidia.com>, akpm <akpm@linux-foundation.org>, 
	linux-mm <linux-mm@kvack.org>
Subject: Re: [PATCH] mm: page_alloc: use correct names in comments
Message-ID: <axLX8GsmtEv5yOjq@thinkstation>
References: <202612041514435383505@cestc.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <202612041514435383505@cestc.cn>
X-Stat-Signature: qh14j8cx6z3xhtwri5pwd1wa1tru1dbm
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0BC1140014
X-Rspamd-Server: rspam07
X-HE-Tag: 1796397297-723444
X-HE-Meta: U2FsdGVkX18rv5CQbPHTWdUogpeNrQH/LZkVn9PryGUzzlUfowX14+bCwU9yM1VNc53X5Hxk1PsPEW4MSdv+BtT7vnccwlte2FRJicwGbL/GAVJeS8M/4B4/lCZW3FgWcxbKaI3iHibHwLSifnQpi7IFv0uQ8CzAWy6DIR5uGEacdjbg4Qoh122/ylRe0v04xCRz9Ps5FG7uuv0apuatSKMz3HSJHgUqUIJmYN8Y6HDi4QxWkQVTOfDiXqJ+JwqPNCAC/y4KxiK1GXJnbNaN4VXnnTtltyGFoQ2AHMU9CmQ1kECJ5mOyEu3oHKIwVWQ1slJcP6SCCMUZ1Zs+BDa3X8CkwQTccs3JpIuqyjvq/sWD5EpsKqqyI0Hn4kWH7WHJoHHRBTgzw89jSSgywzF2cSeOqSmzrb4DmbuHUOSnhLvJjl9j+KNOLVCV18nfiH8cNemQZhcYQVe1AFm3uj6zaSHkhz4KIfzzVQdOqZTHKFh+R017SkBnt9KSyt+szgM06P13Ez2aoaOONPhybfMIWQSmROdtWjvhpEdjINPgzQ43ZBes2xpaXXVj16sJRb4bstdqM2IpMRfj0W9vBDGWWzH2RRXY9GjxgxKI6JoiK0WdiYxEm6diaZal0y9Qddbm6Pv4BMUmdgsr2IoCikLsw0dvm+knmQ4BEvlhVAm7wOpURmZR2isnPxazo1Rs5FfP5l1lV+DFUMIURFbwaPUAcbwOnwZggbAr1F/b14HpolI4hoIR9OgfQALPT/vCjWAphyEJAK/5VnTznJr0gIO9KVsKc1iD3vKRVH5C7HKY75yS8EQsPp9QHbyBcKBCsZzWRZ1Q9olWQrHxTIpNEbnC5f14pUJcdFIHzREvY+SbclNSdiXt6dNVZFkFOLDP/IMH/o4k+QF/netrtFFhBgpBasveXik5HS0Jt03N+Jh5g7S1048CfySq46pf/CqXz1toPwZn41wU5ZdUs3npdZH
 MPKJODjx
 OIoCnDzUV3IGM44euf6fYv4Rs9+gI5tFOYlxAcSibHdkSZTLh2gp4qhhIlvzcOBd6m561xuHZuoMngMTdxv47pwNU0RR5/+H6RqV9HWV/iHM+vxjDQsyYwxOiD74/Hy2GYQ3S2HtTDdF7eijzlyrMMvYTL2WnS+z6WMWFiCPa2DzbWuN2wNeeqnERv02Hm9pYAEQngrQYHIwCz/b3lg7cJrZJ8S+cjOEijD2YIFkmxtIKDAWL3Dduyft2AVlBrlsamwV13Rxn/wusv1QEyUvLYqWkKZrRySuIIU8//q0YpHaBV4XMafrh/Pksh+5OljxR/cNmMKIx1ZidnuMkCmNx0E60ANiIv5fgvvTjIQK1YnlfsR11BPyBsOoU13qA3m5pmL48I2t1EKN5hEo+EdF2WE1VgLQ9AVFTbeUdAPrReqvrUlwGYtrHxwBjj1CefbvwXk7NObigqRkXLoi85ohHaYxsBpIG8bJiFhX7sYGbE+R2GJ1ZvUDeNSvx3NGnSt7G6rTu9N52cdHYRzVSH/dAm+ce0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 03:14:43PM +0800, Li Peng wrote:
> __alloc_pages() should be __alloc_frozen_pages_noprof().
> preferred_zone should be preferred_zoneref.
> 
> Signed-off-by: Li Peng <pengli01@cestc.cn>
>
> ---
>  mm/page_alloc.h | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/page_alloc.h b/mm/page_alloc.h
> index 917653ae14a3..eecf8430a9e7 100644
> --- a/mm/page_alloc.h
> +++ b/mm/page_alloc.h
> @@ -69,10 +69,10 @@
>   * family of functions.
>   *
>   * nodemask, migratetype and highest_zoneidx are initialized only once in
> - * __alloc_pages() and then never change.
> + * __alloc_frozen_pages_noprof() and then never change.
>   *
> - * zonelist, preferred_zone and highest_zoneidx are set first in
> - * __alloc_pages() for the fast path, and might be later changed
> + * zonelist, preferred_zoneref and highest_zoneidx are set first in
> + * __alloc_frozen_pages_noprof() for the fast path, and might be later changed

I'm not sure this improves the documentation.

>   * in __alloc_pages_slowpath(). All other functions pass the whole structure
>   * by a const pointer.
>   */
> -- 
> 2.53.0
> 

-- 
Cheers,
Harry / Hyeonggon


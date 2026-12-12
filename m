Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B524606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 02:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8VhBsNE
Received: by kanga.kvack.org (Postfix)
	id 0364B6B00EF; Fri, 11 Dec 2026 21:40:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F29216B05B1; Fri, 11 Dec 2026 21:40:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E174D6B05B2; Fri, 11 Dec 2026 21:40:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B83296B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:40:21 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2922B1A0B8B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:40:21 +0000 (UTC)
X-FDA: 85533777042.18.B2FDCFA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 86142A000A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:40:19 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a8VhBsNE;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797043219;
	b=F/n9yow25E5bLupOzxQ7QBoVGeu3JIz1x+4Z0Umi17tr2gUep4KRYNvxRkkEMzucmVQYBs
	je5O0LsoE5XPeKVjjx5NzUld6ctSbOi07u8xkyaDhno/QHSrmeAZ0SMgypSqwC32luejRb
	xktqkpkPrE4/jj70l6qzJ/iavGJfI4o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797043219;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DRxomF0bN58RP5Bip6zOR6X9jDARe609qE0chu4HmO0=;
	b=RO92lzF1Ef6w1lBHO/pVt/TXm07l/GoaYPzw28lylLghVgmgkEWxhopTwT+K405ybYCB14
	D8witjMcu83JyTeJfCOI05zx9siuZ8rl+VDGOhhbu/Mltm1tYTg1n/zrfvc5jvN0hgbhDw
	OamLR8dzzS6QC7xdf3b9XcKOS+56r30=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a8VhBsNE;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 422DB430A4;
	Sat, 12 Dec 2026 02:40:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4FA1F00936;
	Sat, 12 Dec 2026 02:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043218;
	bh=DRxomF0bN58RP5Bip6zOR6X9jDARe609qE0chu4HmO0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a8VhBsNEjyO3lB2cqdRlq56S/p+2tWhko4OrAPgijGhY6+5Mn8ksHkbOwS+EMXIcY
	 R/748KBDsbAMzGhKuItHqEP8buld+bxkSsFbVaDfwUuH0tWd0cDkqfWmBcNKkvt7gZ
	 sHsYGR3CWpmvAx/J3rfN4FWTiSXQF/mK3m3UjiHhnBEnfT7aalyi84BGr1JxtIAbb5
	 8Ue6IL24G9tko5Sl2Eh36cPNUQjh9mOPiTDWW8INWIDzvEbwXXhhvqH5qVLtMQzJ4b
	 nCJE1firk/stge5FdEEGIYV+rL9EhdRTz3wTY+Z7nBvAmJ6Pa2lVM92cnWnkADLv9N
	 HwjKvFkghbeAw==
Date: Sat, 12 Dec 2026 02:40:16 +0000
From: Harry Yoo <harry@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm: memcg: document the stat-update vs reparenting RCU
 contract
Message-ID: <axym0p9BhHOtDn2q@thinkstation>
References: <20261211062223.515838-1-hui.zhu@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211062223.515838-1-hui.zhu@linux.dev>
X-Stat-Signature: wcubshxtic4665wc4hestcxu1a866a9r
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 86142A000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797043219-865037
X-HE-Meta: U2FsdGVkX1/1JIm2ko+aLiEqzljTXRZ46T+mWuqPKqnuvsKqL0Cq5pRhcrQ8ZW2PgZ0pT8ypnmXwpHsjL/Lii1/2OgBl2i7/Tbh4PIp9Fqvc2gV9XSYyK7+iaxpB05/hmROc2KHap4mW3NfgEIqu1osQUNi9BYuUxXn1Y36TEH+gGU5kq/FVgnamB3X2n2dsW6Di1tWrWN7b8cDuYMqg8FOdqXnJNIwCVgueI+8Dz8zS5c1WaJpeN1X61QTtNynY9NfFfO1w+zVCV9dkKP86bupI8W4cLy7WnhpeFFTQVzyTfVeJCFinxTNoqaGuauU8zPJzF2uYhDsg2gmoxlJUDgHHAmY3cM9WNZTStAPOuxxRs5tsFtzTnOFPAtG0DytUEjDMyEJQlxthZ6bEpKyOjdEVW892j542fwgZWeURPRLpa4P97ekfrT5j86iTfVJp6HKAxDnSEGDOVtsJCPEDPIcDh+Qa4+Trttc7DtOqIU/RW+af5be5FDgO0QU5zp47A3gVOrzu42a7txD1dug6QIIJmeGf05HRZAGTJ+s5e1kdpAKOTxBKB9PWuxzAXlOQSW1MCoPr+/b/ylZ0rrkaXpM10p+Pitbc3kGxozjwaHgVJnw3KgUwNIPRNqFNFjD7hoFaelTqUFw6b7KlSQ0U7QWUVPk/IEdT9o5iKYRz2FyY8ElAKrGSBTC3nJhTKDYu0f/WHKAnwNaZSu+KtryqYZOtWsfc0IGmw9/dt3GHN3b2u4VTAHd0WGQB7CeVv1Ki794Jdzpp+w5ut8HgYoTgqzkfgacu//fxx9OMLaXhYHtGJbXaEJ7jy1ls+LaN4mZHGIiuXFZzN3lwyxmQ9VAnw8VByTYpDTBGOAoMwRPcvdEAfiBSMK6Lz8KNr4/oDHVxMIWTcmbAJCAW+EvE3OpQhAnCnS+mEDAKoFS+qYKwlhTCBUUj+/JPEoTAeXV+fbfWg7qLDkqpfn/wcz3tNwm
 542OO64x
 RMc7b0mpGPV5AT1UHm5Hvf9jL+BjMLLntrv6hyDEVKH3YujTlFRxKniGJmUTYPjxphrKUfbDGEvSLLI51V7DerHnWZqxMherZ25MFLNDqDZox5Nblt6JM/SXqjTMh9uTsJHpYCG0IbeM0scXMxcRpWvlJhZjb70U2HLD6Id047ptShb4GJ3lyiOMVnKljzxYfMAhC6reuV75Y1J+gVDGne8cKVLU9nAo1ERwDFxJLrsv8pgWOVv/0NLBrzg/MzYqUjFwyUfAAmgRWC9h0r/79OhswfLUkbG6T4tUTYuXRxspYiS9FHUp3muFczNYYkxFEesmwy0TZcuEf4/lOQsmCygrlEK4/W+F7eiMrNOeS6IQpAWuGOF9w5fsbW7J5aC15orPp0VbeK0iNZ6xPWQehfL/y58au3ajnFpdWvMjJ/A/2s6IWybcNwLQzXmmea5OiVfAL827VMMFYDtbVdiaesc/0RiuHANLAyGQKOwcUrEg7w3ayOA5tfCfHWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:22:23PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> The rcu_read_lock() in get_non_dying_memcg_start() must cover both the
> CSS_DYING check and the stat update, not just the walk up to a
> non-dying ancestor.

The caller of get_non_dying_memcg_start() must hold either 1) the RCU
read lock or 2) a reference to the memcg.

Otherwise acessing @memcg will never be safe.

If accessing @memcg is safe, walking up to ancestors is also safe.

I don't understand where "The RCU lock is needed to walk up to a
non-dying ancestor" comes from. That is not true.

> This is subtle and was broken once by commit
> 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying"),
> which lost stat updates racing with memcg removal on preemptible
> kernels.

I don't understand why it's useful to mention that it's broken on
_preemptible_ kernels.

The contract is built on RCU.

Well, disabling preemption works as a RCU read-side critical section,
but it is quite distracting to mention it when explaning the contract.

> That commit has since been reverted, and the revert has been
> queued by Andrew Morton.

This is not useful to have in the changelog.

> Document the contract on both sides: the updater
> (get_non_dying_memcg_start()) and the reparenting
> (reparent_state_local()), so it does not get broken again by mistake.
>
> Suggested-by: Harry Yoo <harry@kernel.org>
> Link: https://lore.kernel.org/linux-mm/axsZJTp9BJ0sccsi@minisforum/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---

Please don't respin this immediately with LLM :/

-- 
Cheers,
Harry / Hyeonggon


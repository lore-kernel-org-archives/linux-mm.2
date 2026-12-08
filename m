Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B60DB606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcnDqYKB
Received: by kanga.kvack.org (Postfix)
	id D1F906B05BD; Tue,  8 Dec 2026 10:15:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF78A6B05DC; Tue,  8 Dec 2026 10:15:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C345F6B05E4; Tue,  8 Dec 2026 10:15:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A214B6B05BD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:15:27 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EC86A1C2152
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:15:25 +0000 (UTC)
X-FDA: 85521164610.01.AA14F95
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 552842000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:15:24 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YcnDqYKB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742924;
	b=mNQ/VGStw6JM3bJ58WRBFItBRG97+DuywiwJjKRaHMUxbRODG62276GEH+63dNX2iw2myJ
	REjj5tl26QzNHrXkIaFQm8OBnfqkyUfrXc0WD1NtrNOdPqkl1De0kjpY8npsfBULWKXdzB
	8sYtfq4DDF7DFwAZPmXWAWTNJaroQc0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742924;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ROaoghjXROVVhtyaePAWQEhWsB3JNzAlXDQMH9iuP1U=;
	b=hsxYQVXKkaSOnkBfEINOq6NRF2p2d9m5Dsobkc4ILYJuCZzZx65/gm53b0KvJnw3R3GB++
	Mg1y7GAQ3q676zblq73LetmPJCgOQ52qJ80HqntrOyKBZkg0vBUe4/6jzbKy87yCznKDQJ
	Pgn+Ry6CGbvCUf3raAjiivBWpEJUlps=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YcnDqYKB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9986161EBA;
	Tue,  8 Dec 2026 15:15:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF551F0092B;
	Tue,  8 Dec 2026 15:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742923;
	bh=ROaoghjXROVVhtyaePAWQEhWsB3JNzAlXDQMH9iuP1U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YcnDqYKB9e65058+eQwKsSY2KOEZmn6ib+F+p/xSo7V7ajoqIm5Da4S6Lq4r7SpdD
	 czLY48+zizkHaxpRNY0yPYGMP5AS/GATsQ5VN3/EjiuHkomMu432dPiI4R09q/tKGm
	 tXxQQH2LtAAwlaLamYJwP13XTC+y+gB3EBcmeZ1FeEMHocxzYvNdLd6rXMUItduxGe
	 f/BaZ7nLfNvTYm8pTtNsPU0GowJZbgnC/IEQ+hBcOqp4xm35H2UNh56RBExkOjxfnE
	 H3w9iuvuFu0QnkfxPGZVUQJKDITU+VTOTASa4VHvSBSE+G209GZNaaXWAzrdXlqqoV
	 jCwgaiDGK8FtA==
Date: Tue, 8 Dec 2026 15:15:21 +0000
From: Harry Yoo <harry@kernel.org>
To: Kanishka Solanki <kanishkasolanki456s@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/page_owner: use per-CPU buffer for saving stack traces
Message-ID: <axgcEs7KZ0QZhwve@thinkstation>
References: <20261207175806.82385-1-kanishkasolanki456s@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207175806.82385-1-kanishkasolanki456s@gmail.com>
X-Stat-Signature: dzacfnb63xnuhjcshc3p8w3ufdro96t1
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 552842000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796742924-473033
X-HE-Meta: U2FsdGVkX18IdoT7jalLaRnU8gFgOz8QmYh6DWteqPdwdBJ4rhucGe6SE3AWHYUMkmMleczmpA6EK97N8gmm/0VLweGNqClSZgjhCjdiDw8HtFlyUV2aSyBN/gQc8Ll1s/EPrbYVnEfrmDlhZLo0waRRgc2ATJbKxhU/NsuXdMOPw0q5ro6306T3h+pL1nJscVta/Ql6Sa7+W/Qz/1Wx8mDQF13e6Mynti/apGTXRBtK00+Erutv7l+n8vi/6qURyHNGmixh+MwSo7mvwb+vMqV3OTVZrNeQOQ55fEt8CvNLKmh2vHJPQdkrIPLG0/jH/oi+6fC6AYCdJTMbQDyRggcdlXnA7sLgzh8eHs/Td8AlL2pnhYNDugx1laDdmUyxgN354xmCXjsmVg3VsM6X4wUlSsImZFcYgkolHBqyjnjkl4g1G4FWstDO0Duc5TCAcKGEZ2IBDPq3CBGgiaKnIXpyv57wJBB64I6lJzL17jxPSMJn4do1qglepvR+FucHuO/GxqcJlv5DuQ1jN6C8TmQ3SbUbg+x6RQuOcuRGri1xR38tFWk1bDhc77D329xkchgJH2agXgfDxjzy9TI1D22T3DQT9VG8JqM3YNtad28WGVn1oNJDGdqAO6gDPVCUbGv/I7K3281LykuTtpZNOUfNNyjob0fD2ccYwyaZlcN0TTctmPtYcF5FBB91PxOxQWaKupQ1vevvJg9YVGfGL4+CcLhWLFxsns5x/l+ilavC/ydLDcgeIY0F6PAElfWNa2fxOBpoJRYiZn71G/bFHMmVsJN1nULf11Xdc7iWqzFKG7jndtVfDixMS8OS5Ae+fZZWsIx298bYSukdkkH0VPoj9DHQgrSZclmbyndpdgpj1oVNlSHCMzFH2MvdX0bWtOfzxTlJRrzut9vufbZbHX7OzZXK0evq/KRSKrnBtCHWtzOPNn1KKt00F0g+wQG6YnZhvxBljxA7qOGzp1v
 dES231SP
 /2NyPm0ZpJ1IsQPoLjZko4ViO+JCJKNjJpu/GplNC7bNZzPK58dxGKFNQD5HVWG9VGDm56l1P/nRXjr7j/+wNr/Gl7QuH56f6RP4TKnbcWWciZiF3qGkq2kpbfTcH7a3jr4831lDKgDsMnDfpG4GW24jTLSuj44J3EVzpk3ewztyw96bDiw8wmb2Y5+8rtMIyIEDMm44iIfYhqcXFUQPxA30aSu6XvfMywO264PNjRzhIp0o1a8A0KY3SNR9JDUoFEB6omS3eTiAdLKACCx5RuBXtttNgtTHYPXRG3qs0eG2ZQym0TuFGEfCzA07UNlRdZE+LHbbKQYlLU5Vku7eeTNz2yZQLFQUfSefvmnor4lY5hcnF7OddjuWoCBcqMhXG41WGLsXa54QQP8vUVx7LCckc9sM0BLCbPZ185q2oIYvGybQdMZ2yeU3l/vEqa3kwv6SDlyHFMR64/DNfT9BrFsfpZ4fITMTVjZhQZNIOXaTPxR4j/UmPHVznCfEb8nPjiaVj5oMOv1Ou/FIbvYgoU91QySlACIss9TgEFId8/mJ6mV3KNz1HE1f4MV/GefjKwRbn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:28:06PM +0530, Kanishka Solanki wrote:
> Currently, save_stack() allocates an entries[PAGE_OWNER_STACK_DEPTH]
> array (128 bytes) on the kernel stack on every page allocation and
> free when page_owner is enabled, increasing stack pressure in deep
> allocation paths.

I'm not sure it's worth the complexity.

with the fallback it doesn't reduce stack usage in the worst case
anyway?

> Allocate a per-CPU struct page_owner_stack buffer via alloc_percpu()
> during init_page_owner() and synchronize access with an atomic in_use
> flag. When page_owner_stack is not yet initialized or the current
> CPU's buffer is already in use (such as when a task holding it was
> preempted), fall back to a stack-allocated array via
> save_stack_fallback() and adjust skipnr so captured stack frames
> remain aligned.
> 
> Signed-off-by: Kanishka Solanki  <kanishkasolanki456s@gmail.com>
> ---

-- 
Cheers,
Harry / Hyeonggon


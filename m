Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFA75606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeGWE85N
Received: by kanga.kvack.org (Postfix)
	id D78F96B05C0; Mon,  7 Dec 2026 10:55:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D50776B05F6; Mon,  7 Dec 2026 10:55:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C96536B05F7; Mon,  7 Dec 2026 10:55:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6A7016B05C0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:55:03 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 11FF18015A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:55:03 +0000 (UTC)
X-FDA: 85517635686.10.564E3BE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 7D26FC000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:55:01 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WeGWE85N;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796658901;
	b=qYnl0Vwh+PY0IG/zAy3hAK3RnPaTKxVNkeJ4iMTac7sHdKRHxFZfZkPHB/CxP/OUqVNZz2
	ys22oPS9U1bz99j5rjKmjU+3VxE6KiBo2nBbiDV2SZn8mX/EHgm2yv7xmOhrPMg2sFTmKq
	K3ahriOiGfzZwc9BvntNIvSW1Momahc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796658901;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s1FpUbA3sx9T0P3e/IRpntHlwUJJGjHdTTt669DyWok=;
	b=rG6/qgGjXVy9lWcN1Ud9+fGKn9eA1u/bFoJCQP4aMTiVcFtGWn5qtea2j3ha0I4sC0Y8IB
	KdlOz7nCucu3kzSEPemJ6US2d+azwXC9TE7gxjTqCbd2SNRfswbtX3An3isaOGmkjSr1fY
	2VLyrDNnzgc8OaiJ535QNRz2W+kcn4Q=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WeGWE85N;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9502842373;
	Mon,  7 Dec 2026 15:55:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D1711F00936;
	Mon,  7 Dec 2026 15:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658900;
	bh=s1FpUbA3sx9T0P3e/IRpntHlwUJJGjHdTTt669DyWok=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WeGWE85NbLYj8urwRN9XY1ehlWJcyiS5m5EC2r+mgGX115giP9vErgxWata1QaxIJ
	 aVseSLpd2pn/VIpn/a0/YgtZTZIfQMtFCnJ/ks6X4+KBOVMmdA9/VE2l/bbSsbX8U4
	 V3ZNil1zp+EmXk6aMnx/QOJVjgZx6t34JeSUANcXIsQ+BTA51rrbOsACXEaGV4kzD3
	 uU+qmzTip7FR6iXaxeO3c5SLsrIDv1yGQK0FBTyAiJh9qete4OmmzjkTb5xVg+p0mt
	 2KwWJ94aXG3RwAN/FNxD7WilLP7lLEdA/CaD7ir/8MSL4QMeM4bE51iqTOC1EOHbYJ
	 1vNM3eYmJiizg==
Date: Mon, 7 Dec 2026 17:54:53 +0200
From: Mike Rapoport <rppt@kernel.org>
To: me@amir.fyi
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Muchun Song <muchun.song@linux.dev>, netdev@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH net v2] tcp: avoid table_perturb overflow on single node
 hosts
Message-ID: <axbWzZjsZR54UR8F@kernel.org>
References: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
X-Stat-Signature: ptnnxbse9w9hnho73g1scoffxfy9iayp
X-Rspam-User:
X-Rspamd-Queue-Id: 7D26FC000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796658901-349183
X-HE-Meta: U2FsdGVkX19YQiv7PJPsw/35p5KUSu0pUJoj2hSvq1quwlTYgXNQ0HsryHcjBd24E7wTfMZa80kzrIyjmKiZcfZ0NIzg9HnwbY9gge1/bTZpxpxjzx0lVzO4HvQkbP6bOI4KbGFRfNr4ZKUbjBXa+t3e+afsqbPH51cKSUDhyz/SI7yr2TxGJJKWcf9IPvXcpjGTCb9ymPobNeiFn3q4rS1FALE0RFIfK5nGT3OR3Fj9/itPQGnuWaUcPdKZSTGZIzbEIfYTF+9uPvuxSALY88MEtW71zHXEr6Bhj9nXWTSCi8jkCqnyOj4512o6RR7vJutJNBitv692L72kzN25EZHAoXzBG229f+vBbYNeeMiGHlOItD6R5jSCP7ABaBs3bFGHRyjJ4BkXh5BNvbeX7R1Qt44oAOmMCv+5R2ZDVDrR4Zrr2ArGmvAPj+7f/vMAxOcBdM3tLnilBzHZ0J6cCpV8P7H0unnb4Tg3OZbG7txgupf/9nsWj4julsGuf98zLMHJM9KiqmyTn7NwJk5YKGOM7gvWhntfokuTkTOgcgLHTchQma3yL9fNkVMupIpYRJ/go+qObZW+r7wwRx1z5AAUOooRetoJKa5rBb3XQoMEdMzzNFieMk5Cw0DJvoczeQca4qWqivC+9PlhyrEl96F8SRLK5R3Mo0ozm9DtWpDQ4h9nPLEc0ojd5vvODR+1DGOwiifaiGzNgNCfzOCtI+hMMr5wTdP4d8rpFBNj+DZckgrSWuDZb2+MjssFDGxZuPc0RCAPsCxMGP3bK6Nw/EuXR+SPTGTYbNCqPi5FuPgPtXm9ncw3xnLsDDtzK19uKOVlHW75r08Nr1K/VSmK86xLpWP/5jnKc1tPAbjKEuqHONm3CKwohPmBqFrf3feAax5LIVgzJZmH13rI8kQ+fsNppX7l+D/WA0aXs/RapGy7NjQoiCFBCuWk9Mgdz0kGhvoci5BmtQUrIFftxHO
 YJqOkeMh
 60iDRUpVCLxlghMqDfhzc7cTBHPLuKPSfeHHr4t53d2PPz9WNUDd43f6PjK1OF3pix0DnMD+nvkEBzP5/vU3FPyb6oWACrX5Jb+4ps10zRSBF7SLwQWkzbnr0JQEPYUDyXfGI6qYk4E+YJWxGHcGQNj6fiNMEZlgbmn3gOSBfLBuBB5WCm+qcYAmfRFjR0zXhymdNpMTLUwXaX7XXk6EnYsxQ8jGVPpSnm+QmKT4S9bUNKJGYJHGmaKa3u5+K/Ei/tWlJDkcZlBITTyA/4ukzG1H+t4G4KSeVpfUAAK79Dvg5w7t33Fu03QTmxhrzmh79KsaScvh0UAGtnqLbDfW+Cz6AF0m9vW0ZfIYjtpPtBN5/nTn6N5G/mpBizs2/d0GycAEW0Hur9a8rLNTywvMxun36glxbMbpjggCyF82y0kslTFdnX/2Bw3msI0qceIGdfefloo3IOJ3sSCHYoVmxrJ0r5wIK+yUJzZq1NSGduQXYLqsT6ufSLHtsXCl/F3SSSiiKABrrhpJ/6TsnC5s9RjLa4Wr2Wb2a2Qq3a/rMqkaar5c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 07:35:03PM +0000, Amir Hosseini via B4 Relay wrote:
> From: Amir Hosseini <me@amir.fyi>
> 
> Since commit e67b72b90b7e ("tcp: use alloc_large_system_hash() to
> allocate table_perturb"), table_perturb comes from
> alloc_large_system_hash(). On 64-bit hosts with more than one node with
> memory, hashdist is set and the table comes from vmalloc_huge().
> Everywhere else it needs one contiguous 256KB block.
> 
> When that block isn't there, for example after many HugeTLB pages were
> reserved at boot, alloc_large_system_hash() retries with smaller sizes
> and ignores low_limit. The caller is never told. __inet_hash_connect()
> still uses all INET_TABLE_PERTURB_SIZE entries, so the first connect()
> writes past the end of the table.
> 
> I hit this on a single node QEMU guest with KASAN, using fail_page_alloc
> to fail just this allocation. The table was halved to 32768 entries and
> the kernel crashed on the first connect().
> 
> Switch to kvmalloc_array(). If a contiguous block is free, the table
> comes from the linear map. If not, kvmalloc_array() falls back to
> vmalloc(). Either way the table keeps its full size.
> 
> kvmalloc_array() was also proposed in 2022, but
> alloc_large_system_hash() was picked because it spread the table across
> NUMA nodes. That changed with commit a06157804399 ("mm/vmalloc: request
> large order pages from buddy allocator"). Now vmalloc() takes the whole
> table as one block from one node when it can, and only spreads the
> pages when there is no such block. That is the same case where
> kvmalloc_array() falls back to vmalloc(), so NUMA hosts lose nothing.
> 
> Fixes: e67b72b90b7e ("tcp: use alloc_large_system_hash() to allocate table_perturb")
> Cc: stable@vger.kernel.org
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Link: https://lore.kernel.org/all/aw7fxwCeHX5jFYW1@kernel.org/
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Amir Hosseini <me@amir.fyi>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>


-- 
Sincerely yours,
Mike.


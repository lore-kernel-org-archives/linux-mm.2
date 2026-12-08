Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B159A606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W19qNSKw
Received: by kanga.kvack.org (Postfix)
	id AFA546B05BA; Tue,  8 Dec 2026 08:47:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAABC6B05BB; Tue,  8 Dec 2026 08:47:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E7116B05BC; Tue,  8 Dec 2026 08:47:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7368B6B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:47:14 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DEA50A0BA8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:47:13 +0000 (UTC)
X-FDA: 85520942346.07.2863DAB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 50C884000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:47:12 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W19qNSKw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796737632;
	b=rJGfhb+wiyPYXFj4mynCSz9D9F3/ZwNbA1Aas52ke11uYWuOGUpMbUgN9dxMAxp2gTwrYm
	DJKdGLUSxzCBu7J/k8avyHOTrMxkzV4oJqo3g0+mjnPCIaf+H1UAMjNnVBJpt4cEyQC5+7
	ZkPozalF9GJK8PGJQmLFB4dZBg1P9DY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796737632;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Xu+bP+80Zts3WY/8cxgKEx12f6TAFF6PNSnv09YBsA=;
	b=v4qXVW1kw5l7RfI46jgzAtUyCZT372hBYsL3tcV7EHVDXloeIfMiNZwB9skOErulj+L0+M
	5JGYjLfH6FYTZ4d/QGW7RoGs9AEVSLmJf/QJdFIlpaQsQkV48oYAlGh3vuE5xDYv4Dzchb
	3egieIuaqmS6A9+i0we1TT066SdX18A=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W19qNSKw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BACC96020A;
	Tue,  8 Dec 2026 13:47:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081C41F00936;
	Tue,  8 Dec 2026 13:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737631;
	bh=3Xu+bP+80Zts3WY/8cxgKEx12f6TAFF6PNSnv09YBsA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W19qNSKwO7bmFuibr8eWr31j9exbLxhOCz0t+tb4SC4HZ/PM41uRKJd3fIh2OY8ZO
	 dlvTyDHH44+Ty8bCG7aov7j2cwczA4UZWZfUR1lM3mxiMfy4WSq5JIGxJcgNZ3kiPX
	 me51f/yn6Tkc5kQ1w7Gp/SzcTlZO375caa7fh4vdtz2aHCtypEoYXiV1WTiqdgsyVD
	 W9SD9hb4Gcx1rituF8g8ahFkv2tV63Eu+OlWfC8vKhfnPPz/yBjw1dRjn68M+gOH7/
	 gAGFW4YyigM47WYkZ7ybbGHgWzsOOoQDYBsJOv567izv/MAjIjs/lozm5DbyGm0urC
	 972ZWxTR8TPCQ==
Date: Tue, 8 Dec 2026 13:47:09 +0000
From: Harry Yoo <harry@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dave Chinner <david@fromorbit.com>, 
	Kairui Song <kasong@tencent.com>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>
Subject: Re: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
Message-ID: <axgIAe6elnjZmeoH@thinkstation>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
X-Stat-Signature: md4rshyoxsqanbgct9d7ffbtmsxac8mg
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 50C884000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796737632-120649
X-HE-Meta: U2FsdGVkX1+17JM/YKvmUZEEHdDfCC2/9BYO3Y2ukarIvHFJMAHQjg1U3upS5m1vgRicTf1PPU1fTlBb7UB1sMX3Qk0xMGefnRJoDojBnsYzMR3i4VsZtu/JrtK2I+pcZBRo1pbXYNnsxLCe0gMjF1wkBR0Mwvx0DUqsXI71O+BbREHADr2RIAmq5Lt7Wr8aUslx/9AsavIMhOSsDIuZTY5vMkvqWOPX5ZXJ9TReZoqfCdQ3Z34GhY99olFUOFLJqG2adrBrHgDbmpfDmpOpZZgQgnDggpoi4ItLoDqosPHOnNIiAthoN8j4fbvWX4E1EVYyg4QyQVmZosrJcF3zdpCzMRLv99CBJd3fHhpHe/1oDn/fqvSK0c6pUd6CPZDMjH5yKAljmao0cByqYUigcYqk9dRJDWa97fZcDoQeSQKQSyBTyJ8TDqqpeWXjRz6zOWhqvidou1QiAZzQ1c6d5vs1UZWG3tHt/rx1UFE85ckPebbtTAVe6U7gCkbfj/rnc5raBIL+PyHu2W1kgmXFXs8COw3Vcc3quHIRxRD18AKLYJRivStl5VIHJ6wy+/TJhhBsYfDyuoL73d9nsY7Jb9LcKg4L+aBnJ+ipWG8AuWGuKckPJ76OJsnxddhrSVxf/UIa43FbDZmKObbfFXev37q001xMj+u2guM8AjhA3E+MnlQcOl5FPw8gbs9NO0h1f8s/aL8av4C6loWCAaG/yK1/kx/OzfgisXHcwLZh9djDY/CH6kHULIZDgMzL7LtJaNPo4nJIxmx3aQPIoU6ck8SiGvvdx0537nzqClQt+Lvmc72iNzRmVl0Wc7mX7Xo+g8w/c8Y5kWOvNHccvDeIcBFkf7WHL9JugE9DBTZS6aannPDXhuRlan51VE0pdetBOj08FovtvVof7HEvXyoRs4o0cV7fj5TrealBI+egUE/0TKGFgB7PsFSucEoNIQoLnkCKjpundZHZokI6JLI
 kX2vfG4C
 fuJHvRHVTjxqtVq7sUMqA3Z1zpsoyv12djPqSCHy+J99iR8DDrOPLvL42iv/NBdC9v3by5Cfj9f9keXyEXvm9Iq5nLq4Xc6XC0STaHbMjBxEK78mn2epyqBTNjyAxS3C1h8DBTz7SOZ89P2EMqKQbudUj3pNGDHzLwzbr+4hxWG/nFuAnoJJy02VUbqW4aAW4RjrRYtBnuwlFG/Os0FJ26kZn1hXjiwCrQV/18zr12jWedw9r8imeB6mOr4ax1pCb8V7QYr4mvn6hXKr4/0cdoEax+6BmXT+Ymxz1os1qyX0cnNwBlcY+yeYKuEJ9a6CnFeFXX+EfmWIxGGWoGyQ0LlF4owq3Hc0NenoTU+sWZQsA5jJUkN6SVXmaTD3t0Dr4jJ8M6cSX3z/pvhsbDbHcvUJk9wcPpWiUWJ7Z7Ns+9yNq3+Qp7H6JGM3W91FKTvEXhNq53ClndtybuXSbQ57j+7cLgScGVZtOX/NhKOBRPkYOexWaKx8pz/PzD3xK6OnAlJCnca6xXiEaEvCkHeCgxbwecVGaJozscDOY7zrnJPYp/3WJ60iTKDPSs092YDc2EMzLhURhUOvxHC0aLhR3HcP2ibZk83cHW3y/gX0Hl0xsPj3j3t5gAx32gsweJ2nVY2DpSZ+4g9mS8VlLveGljQqvs9Dq573nSOB6LpchDMTwoBNvDK94JMS3ew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:39:28PM -0500, Johannes Weiner wrote:
> From: Chris Mason <mason@kernel.org>
> 
> memcg_destroy_list_lru() tears down lru->xa by erasing its entries,
> and relies on the XArray to free each node once its last entry is
> gone. That is not how an XArray is torn down. A node can exist
> without entries, and nothing frees that one; it also keeps the count
> of its parent up, so the parent and everything above it stay
> allocated as well. The API has xa_destroy() for this: free the
> entries, then call it to free the nodes.
> 
> Empty nodes come from a store that gave up partway. xas_create()
> builds the path to a new index one level at a time, and links each
> node into the tree before it allocates the next. If that allocation
> fails, the linked node stays. This is by design: once xas_nomem()
> has refilled the cache, the retry descends into the node and
> completes the path, and later stores reuse it too. But if the retry
> cannot allocate either, the store returns -ENOMEM and the node stays
> empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
> page cache allocates a node under memory pressure.
> 
> The leak is small, a few nodes per list_lru, and shows at umount.
> 
> Fix it by calling xa_destroy() once the entries are freed.
> 
> Fixes: bbca91cca9a9 ("mm: list_lru: replace linear array with xarray")
> Cc: Dave Chinner <david@fromorbit.com>
> Cc: Kairui Song <kasong@tencent.com>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Qi Zheng <qi.zheng@linux.dev>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon


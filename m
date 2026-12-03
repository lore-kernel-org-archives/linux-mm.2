Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3F2D606A339
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XHbe0hKq
Received: by kanga.kvack.org (Postfix)
	id 25E9E6B05B5; Thu,  3 Dec 2026 06:13:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 236136B05B6; Thu,  3 Dec 2026 06:13:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 14CC86B05B7; Thu,  3 Dec 2026 06:13:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E968F6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:13:58 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8236A1C0F87
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:13:58 +0000 (UTC)
X-FDA: 85502412156.26.E1BEC57
Received: from mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4B4BBC0003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:13:56 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XHbe0hKq;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.102 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796296436;
	b=H3ta34MiVY+0VrXYnp0UIE3vXpJ0m6bZnNwBBQTZZbXIqBVy13gGKDGwuoobATU5L8MYoJ
	AWHI42Ctxhq9dODUGhPVGxbvrqSEyNaeq7mE4rZ3lYgLq54y7erH7EacnPgddnkTvXesJ4
	bNZB16xd98Sn9s6zmFuqHIFrV+v0//I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796296436;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T0pTszg9cQCQ6HBtSu6QtN/qiFdANbTWtds4Cqhj8SY=;
	b=k7f2SThBLy7BONfXlJWUKfqxorVLKa+B/9RSSaOiCh80PMLEgTDONtKACidJvjZdoyl4pg
	CGAzlVCDHAZgPGEyDmCzzjIjoZRlHZZGYP6pnBnf5KVGfoIbGuvsXYv7XlbdTsiPh1AHLx
	PPzq6LUXgKxjmkGCGVI0CIe7v9qgxbU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XHbe0hKq;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.102 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=T0pTszg9cQCQ6HBtSu6QtN/qiFdANbTWtds4Cqhj8SY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796296434; v=1; x=1796901234;
 b=XHbe0hKqJ/z2hxrJIT6XL6NdITu6ohAYHPiPbNyBV5x7Y7qnXEQyl/EYpB3utIbsvA6+xMvx
 EXgqvwLn/pd42vaa4S4/+E4nIIfwHRk7/qUsn2uv18pDyqgWtuVgy4qKZT2acFzWx5/Oei4cQQR
 m611eRTdXLH/YapxcwCVFvAk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1a19c0dc4923c78c;
	Thu, 03 Dec 2026 11:13:54 +0000
X-Mizu-Trace-ID: 1a19c0dc4923c78c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH net v2] tcp: avoid table_perturb overflow on single node
 hosts
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
Date: Thu, 3 Dec 2026 19:13:34 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Eric Dumazet <edumazet@kernel.org>,
 Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 netdev@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5973F1BE-2789-412E-A333-920F7B1C7515@linux.dev>
References: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
To: me@amir.fyi
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 4B4BBC0003
X-Rspam-User:
X-Stat-Signature: tutx1aa89zhwxmkbwthqza858dng9fgm
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796296436-629165
X-HE-Meta: U2FsdGVkX1/d2KqcKBTeQFbLXp5Y+ZE49mXff7M1oofQ8D+E2UV0Mc96BaDIEg9L+HqmWOLCfPO1lP8teIhq7R3/NEEex46TOtY+idJqNmxlkUc45SMAmmTCNHOidrwuupfPSGLp3N4OwGgL6uvrIEobUrOsY7K30xZdsQBkOMFHogEn4SiS8WI954MquCnmgVmszRNSYuY2r5lnopyL6NMN35keqX/QF3zFx3jJlvFUoX7v10j0sex6zi0VAQSjNkvq6WEzeE1w6jvLua7mcW2mwP1EfJscyrrZaJG34XB9ZWhkiGnq9Tiv/BJYoBi2iX4sz+r5Edc//2rzw9A2z5ZoYSmg5+ozhrnHNGc5txkIyCbZ7bTmixgXz9Scw9k8GT6ioS+u349FvRRD1s9v/K577OCK9lnuglTtB0gWhq7idN4ttnbRjGF2ZwVB9alnhCP2CfbmYDU+zP5QpXMZR3LwdTnzlWgCt8w7hkkBAtndSq1eqdd2OQR9tH9E9dhVgRQk1sKTMf1qTVE/y/Stcyp7hgvH2XbVGCZkhyt/RcaHdThGeVOym40uWhQi2MY+uBXL30ODjDo5W/+OMxN0JgGUequHRoI68zly9KgJ87a3bOTV/QBLzDmRK70idqzTFjCEon0Lac9q5iqs6OFHYTQwsPVsjwwDDZZoGQiMjOqxxA1NmhoyNafjryXAiuYvQejKDJolIN59rOC8mmBTqVyFV0kyfq06atfRbt5LHPLc2ycqM9R58KJeUX+cLMbMSMtXtz+OY0uZcfbTiTgyyn48ztaKaCsEf8c/3/I/r+g3SlOl+kWyErHTXvyHPGcSi2Ric4B/1C3Q8EwH1d8lnrZ6iPwmOBI+bl/lOsIjUDNeQ3FmAj6Zl5y6blzgk8TmVlZA9H213lrG7CWz+4oRV6HSu3jno/fmp4SEGS/Hl6s1JsQ9cIjeBVXtNyBibontjsQiaWWa00AxAb5DFqU
 QrycoJus
 hp87eZApM0D1HGUWni9k+lu3P/UDfhpzgCzPCuGIsaM3T4Sof28m3xawmyiVgVRwrKGeVcy3PEp8aEPFThP+TsXRGNf0/VhuuiL5bkWqw+kyxB8Ut0GOzRlSkBLoBRp777IQQd6O7CEw1AYeYK1JC3NqWseEo3HLML0kCXBWrZJPBi1l7HqDcAZg7hUc1vSmhJKjZTY2CuT5JE2fRzSw6K3g+henGGE4GDqj8tHBh+xFZGgPLyQIqL8raPCVCLja+KL5ONobRr/8Z430krEl8Qve/bW9KSnu1ddSStYu0YJ2uWpd8iyKf0X/adLa3s+8/D8dL+AH1HeB4rSI3Sp48uQSiELLrQznRwO76PIUQuQSv2OVPOR08uoDaYt1Fo042UvSM4wivmIOQvtGwJ4dnZUTYnsB7DFXGsmhKmtwG+rLIgP5mMEjN9b3oqT3nNmC8HE5NSCAurGuIBnukx1QYrncnUAt1ekyLaFFTkBU8xGfmnnfqBKp3U8uYOsq+tgPU7OFmZ61m87VU6fb8EZx3QYMr0M+SbNWiyB9ST1oB2etLFqYlHqFmvHLYYpEX+hkQnuQFjLovoIgcNiU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 03:35, Amir Hosseini via B4 Relay =
<devnull+me.amir.fyi@kernel.org> wrote:
>=20
> From: Amir Hosseini <me@amir.fyi>
>=20
> Since commit e67b72b90b7e ("tcp: use alloc_large_system_hash() to
> allocate table_perturb"), table_perturb comes from
> alloc_large_system_hash(). On 64-bit hosts with more than one node =
with
> memory, hashdist is set and the table comes from vmalloc_huge().
> Everywhere else it needs one contiguous 256KB block.
>=20
> When that block isn't there, for example after many HugeTLB pages were
> reserved at boot, alloc_large_system_hash() retries with smaller sizes
> and ignores low_limit. The caller is never told. __inet_hash_connect()
> still uses all INET_TABLE_PERTURB_SIZE entries, so the first connect()
> writes past the end of the table.
>=20
> I hit this on a single node QEMU guest with KASAN, using =
fail_page_alloc
> to fail just this allocation. The table was halved to 32768 entries =
and
> the kernel crashed on the first connect().
>=20
> Switch to kvmalloc_array(). If a contiguous block is free, the table
> comes from the linear map. If not, kvmalloc_array() falls back to
> vmalloc(). Either way the table keeps its full size.
>=20
> kvmalloc_array() was also proposed in 2022, but
> alloc_large_system_hash() was picked because it spread the table =
across
> NUMA nodes. That changed with commit a06157804399 ("mm/vmalloc: =
request
> large order pages from buddy allocator"). Now vmalloc() takes the =
whole
> table as one block from one node when it can, and only spreads the
> pages when there is no such block. That is the same case where
> kvmalloc_array() falls back to vmalloc(), so NUMA hosts lose nothing.
>=20
> Fixes: e67b72b90b7e ("tcp: use alloc_large_system_hash() to allocate =
table_perturb")
> Cc: stable@vger.kernel.org
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Link: https://lore.kernel.org/all/aw7fxwCeHX5jFYW1@kernel.org/
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Amir Hosseini <me@amir.fyi>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.



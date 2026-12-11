Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6EDD606A330
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 05:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=od1LoaDX
Received: by kanga.kvack.org (Postfix)
	id 9A2B26B05B2; Fri, 11 Dec 2026 00:15:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92CAE6B05B3; Fri, 11 Dec 2026 00:15:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F49C6B05B4; Fri, 11 Dec 2026 00:15:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 568176B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:15:07 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CC20340929
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:15:06 +0000 (UTC)
X-FDA: 85530538212.23.FEC5EF7
Received: from mta1.migadu.com (out-249.mta1.migadu.com [95.215.58.249])
	by imf01.hostedemail.com (Postfix) with ESMTP id 35E0140005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:15:02 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=od1LoaDX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.249 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796966105;
	b=r1O1WnIEPP1h9bsBgjBIxxXZo5h+bAJehH0M+Gm/lSfFpEoKG777JmKnab/Q0WGnBrRk3d
	ug0wzUC+024Ahlf09sKPz/TNwa/G0SloEdEtKFMno2Hg8AFwU6aMXPNjIITqB1STHsjZBk
	WSlqjqmcDZolUpTm1rhIfTVHYK7ZRQM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796966105;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xCEPS7LojV4k+K2Ndg86QhZeY89zUGGhCU+cXCce68o=;
	b=8F61qpKUO2BVrAiA9U0zUzMvDlzV1bX3v0J8YPoaeogkpKd+gEAGG5+Ay0z1Utws5yL7/p
	RKD2rMDJbjFfXETFUw//nxP2wIYZiZkbQYBPvVJh500nlSRGYhvm5h5waVtvJq1O84Iy1B
	gPpp4/GiztqWr2S/i4j+QyshoTdrauM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=od1LoaDX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.249 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=r4kuq8VXuyjz00NY/ZbVTMwOphKsOpus81o6OPKqAsg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796966101; v=1; x=1797570901;
 b=od1LoaDX8Udjs5uAbeLRqHgCYdxHLaduBGvXaHrX2jbdAR2kE2P+Kvecy7hDi+5ysO8hElSb
 Rw30Wln+LSTAEkkTpTZV9np8llYd02U0wW4Esc0zOUUYuYCcS+CCHi0fKgsQIdY+zhyAPv+Wmfz
 t8ZB3LzgNSR0m0Q9PXv3ZSJA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 559eb2c11c453d7a;
	Fri, 11 Dec 2026 05:15:01 +0000
X-Mizu-Trace-ID: 559eb2c11c453d7a
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210150743.613959-1-vernon2gm@gmail.com>
Date: Fri, 11 Dec 2026 13:14:47 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 David Hildenbrand <david@kernel.org>,
 akpm@linux-foundation.org,
 osalvador@suse.de,
 manfred@colorfullife.com,
 dave@stgolabs.net,
 nao.horiguchi@gmail.com,
 Johannes Weiner <hannes@cmpxchg.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B1F09D22-DFA9-4932-A4E5-442014120D8B@linux.dev>
References: <20261210150743.613959-1-vernon2gm@gmail.com>
To: Vernon Yang <vernon2gm@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: 6go15ny9xxw9jz58t18u7585krm8cb7h
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 35E0140005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796966102-982086
X-HE-Meta: U2FsdGVkX18BfJFR1lx7saouNvh+dohuGzgldvwWZwnLMbkt8KQKM7foE7SxW7LqC6B1e+lyNp6ZNs1/tId2zx/DBkVIzC27s7mfbr/txGEBI7TCEzi0bhVz07/BH/APM5iETzs6VPEnFNiSZ25w1LBJoNKNycjMRWE4hVPS0UAqOhEkfMp8IJUbZ2ssguNR5dvZPtlysdbQmpoxWLN/bdNPG84aZFNQ5AxsXy/UK1ap9fIqdYLiAPBISbWzHBAc4YlOJ2ekbp9xSjJYos87cjzyxGX9NRwCfv2lzGOW12r92O9sSSTH0bxg9ghztEA4U+5ASy4CVKjD2A9EftTS/xqsPKQoASDDvCYGdCMuJCLm/ebrmIZ274Zig/U0alhg8wU6hNpauRr6D9YLPcEE6tWqEFADmcUSSIaD+KIt9HOfSwjiaawYOqIr9Tu1a6eVBvpvCFCuIjx6KCUbZthhkMkKkBImxj6cqoeM8zzjPcW612YGzgkxX/6mQNHFSTOdn4L1qohCJLHDQCTZJ+KP5Ct2MJ1hjRU2f0LZGBWuWNA+rRlUMjFSXxGdzaaEsZ+Pf24t7TykECBt4W3nnQDc44UnuV29ZKS5tEnu6wMbFPhfT2B2OBaJoM0bQl1ufRkjXDZsMKmI7xm+3sRmp6xCH8wsVs+f94jXpJyCxqDN2u9escN1ZmWGdff8t0tXG7l72xLLH2gFhbll26IqXBpxINOw759n4fDwx8OcDcyzGw5LVb7Eptd3s1rwXrX3msJYxygbezd4rCL7wn5M2N15Md54jOGHsq6Iz7MpeWO2om3XlQ08cC+43f9tJmcMvKfosRxFl6h3XIfUQn3CpFnxtPfm0b53+BzVD2L3bcWq+mabdrbxoDxPOqmgayZc0imLJVxphldEYMhfWA0ho45zwtMWgGoA+RbvxqHeh/Zpbsu/mTLoE5YRSUlqgeEKlNgOK1nhXcuTueaISHDbS2A
 vW1FWykB
 S24729sdGvi3j3AbkSLD27sNFVZUy6mnvcEPqHADd4Pznf97nxcc3ljqTIEfkleKNjpQV/UVhxid1UIQLAPvA0JtSKC4pMDm2CWXNvjDyTWf3BWPm+H8f3837tyPG3RslFcOJfElk+ms79tgtsBXwAY74NPalpjXVAqL8RJuJgDPIvSfXSta+eqBexVSJg0d6+ZmJCgFcOLKFtV1yhrmkCkG8eORM/7lBoP4BsOXg6bUPvZPFKOMqlgklRnKM9YYGWXFlPf/7DmhjAjnmo4HFSAu2ENQMhw5M0wBfOuBwU0guCxSCe8bDPUJuUkRYmxIH5CvALuhvbSdIWhUzj/7niLuKYavN8rerN66MBeGAUd+arQNKAGpR+eQlD4waJ5Z0RKX9Qm3gDZQykeNGYWN7IFr/bsiYXO91dJLxNdTgvCC1LDWC0GX/M4lzdC49oXGiIQ2tJRU+7kynA/jEi6fmwgpmLyYdB3pncgDD/UwZUQTLSyYmGbadyBJcaq4zBOG5PtTF9zeNhOk1Ysxhrx/qz+esyr2shrdkZAbm3qM2U9JFcI3qeKcpiH/0Zt0kqtZsVizocktDLRCQHo6UQtjlkApfojEmYviE/bQ9Hd5MQRPz9wiNfzcULn5HlKqS6kq4QiOXi8mLKwLQTvnITXN/hZNrBqCCUiOZzON4c64DJFIeBYJkYNG6dIdwTWOtkiIBJz2EvnsWOp11w4Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 23:07, Vernon Yang <vernon2gm@gmail.com> wrote:
>=20
> From: Vernon Yang <yanglincheng@kylinos.cn>
>=20
> Two missing size overflow checks on the SHM_HUGETLB path in newseg()
> allow shmget() to create invalid shared memory segments:
>=20
> 1. hugesize =3D ALIGN(size, huge_page_size(hs)) can wrap to 0 when
>   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
>   This creates an unattachable segment backed by a 0-byte inode with
>   no reserved hugepages while charging ns->shm_tot.
>=20
> 2. hugesize is passed to hugetlb_file_setup() and assigned to signed
>   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
>   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
>   succeeds and leaves an inode with a negative i_size.
>=20
> So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE =
in
> newseg(), returning -EINVAL for both.
>=20
> Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size =
request")
> Closes: =
https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
> Cc: stable@vger.kernel.org
> Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
> ---
> Changes in v2:
> - Move the MAX_LFS_FILESIZE check from hugetlb_file_setup() into =
newseg()
>  so oversized MAP_ANONYMOUS | MAP_HUGETLB mmap() calls preserve their
>  existing error codes (e.g., -ENOMEM instead of -EINVAL on 64-bit).
> - Cast hugesize to u64 before comparing against MAX_LFS_FILESIZE to =
avoid
>  a -Wtautological-constant-out-of-range-compare warning on 32-bit W=3D1
>  builds.
> - =
https://lore.kernel.org/all/20261208130536.291507-1-vernon2gm@gmail.com/
>=20
> ipc/shm.c | 4 ++++
> 1 file changed, 4 insertions(+)
>=20
> diff --git a/ipc/shm.c b/ipc/shm.c
> index 83ac223352ba..2e31ce05715a 100644
> --- a/ipc/shm.c
> +++ b/ipc/shm.c
> @@ -748,6 +748,10 @@ static int newseg(struct ipc_namespace *ns, =
struct ipc_params *params)
> 			goto no_file;
> 		}
> 		hugesize =3D ALIGN(size, huge_page_size(hs));
> +		if (hugesize < size || (u64)hugesize > MAX_LFS_FILESIZE) =
{

The first part of the check is quite unintuitive. My recommendation is =
to add a short
comment to explain it.

Thanks.

> +			error =3D -EINVAL;
> +			goto no_file;
> +		}
>=20
> 		/* hugetlb_file_setup applies strict accounting */
> 		if (has_no_reserve)
> --
> 2.56.0
>=20



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1704C606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J3lSZomt
Received: by kanga.kvack.org (Postfix)
	id 262516B05B1; Tue, 15 Dec 2026 06:52:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23A1B6B05B3; Tue, 15 Dec 2026 06:52:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 14FCC6B05B5; Tue, 15 Dec 2026 06:52:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EB4896B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:52:52 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E0546A827C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:52:50 +0000 (UTC)
X-FDA: 85546055700.13.752EF7A
Received: from mta1.migadu.com (out-203.mta1.migadu.com [95.215.58.203])
	by imf20.hostedemail.com (Postfix) with ESMTP id 48FCE1C000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:52:47 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=J3lSZomt;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.203 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797335569;
	b=HgBWNOL1fX7qIqwhJqVfPDkm1xdDEOAKCGDWy0/UK8Bg7XYpzK+X21dj1XLYRpMxeiN1g1
	/Q0tJmZx/5CWQtDsABXqxqkUR3+kDYmS1FMGUgPEvLCCnPN1PdPGdP6ENpFDr8ztqVxvnR
	n31wT3mIlz6VaPgQeXKCg7ELH53E9UM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797335569;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KTjS3TVJqgnSWA2UDBrrv5krjlS98OhFVoFyLK03TAM=;
	b=EBngIqZU3RpVFOBuLFVnIGuhu3gv+BMbytuuM4LTPZQ6nr3lci0caTMC4/CfV5IbDqT+aw
	oays6fY00u19To8e3A/FoML9tfk/cGZXL2Vy/OKbizcUYbBP0ZVxKfF9HSme3FVCVJzc+1
	Z0iymohS1KHEKLbkvnhqMt9BHectPKk=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=J3lSZomt;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.203 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=BGH6/OL71AcpnkBJHvnpfqnOWURSrmvd+NSkoBmiMsg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797335564; v=1; x=1797940364;
 b=J3lSZomt49LamIiqom/qSMGvPKU8Hk+6c6DsUdNkDEajGTk6bzCqrzeyoX2wkLFLMf2FiKtk
 WY3j5NJskReXQXB0d18ye28XPYQcUAV4S/Z8nH9actrvUoVoCz3ITEQOGHFk+DaPf0084IFVeAU
 uTxZ+Jlf3V/gc2Yzlbg5ASiw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f504dd08898d9a76;
	Tue, 15 Dec 2026 11:52:44 +0000
X-Mizu-Trace-ID: f504dd08898d9a76
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 4/4] mm/shrinker: charge the XArray nodes of the
 per-memcg shrinker units
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-4-3681ba9901b2@virtuozzo.com>
Date: Tue, 15 Dec 2026 19:52:29 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Chinner <david@fromorbit.com>,
 Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <754D5402-C1B0-49CD-B654-FB4E3547EF0E@linux.dev>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-4-3681ba9901b2@virtuozzo.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 48FCE1C000F
X-Stat-Signature: 1esr743n3su7ix6g4376uc5oy4ga9abj
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797335567-962265
X-HE-Meta: U2FsdGVkX1/1q4wL3QzHy2sByDYBH0Z6Ojp9Aa4nGtNFcSpcVIRoXrtGCMr6YGcDdxmN1HZLF9TxPMRctd79w2YtlaalUf6fS3plOQC9jQkplbo4+ddZrSLXmtUJuYl3SReHDY7vegLs2bQeR3SB+16/4Fpt5Es2OiGnn5cj6IA5DlQ2pLAovJbYIsC/QZdcmM50G5WOfXMeY8rXiwYbKhGNgCpETffqgP8zkb2iat150qYmY4y5dn7A9SK/vi7LNFZSchYnPcf88o0OItwinSR1Ku2W9DENoMumv6W1lIZb5b5dhWPtFjK/XxLiSo9CsaKZXkX3nAmPxzPBcXBYyQ8FTmcn++7OfkRLZ+6UgzcfZ+eqXZN8OId5w0P/Ywom6IUWJHeZ/v0QFwQGLMV5yWVuNGb5fnLr8BfXqapDI8yz22zCYP6LSIPb+S+XBYAab8QFLZieIez4TW8SsWbtHD/0Tu3xCF6cX4gjHkXD4xsFZ9GTa73GYtFGEcTVknuTB/7X8QvGrSOKQ6ggLi9GL8nwfkH+v7xjle8Q7r6bzDD/NNxXcR0cpiWNRuhSCryPQ8b1Q8QCxSQh88bc50NUy6drwEVMMt4gaovKFW001u+4B1ua2NUi9MI/vE8VaKWGC9QE6LxJWkuwlynvd3FP8JWpE8BvJJVQUNz1e+u3xMDC1ks4LZ5vFHTIvtV/3kNtgN++3ZmzsaD4RMiyjkl4CqiA0zbBNMXFkrkRg+qx35JXpTVhyu/y6/hRY7iPfn3zqL9iNnKFu/RPoM1KyYjHZyJ/pg9nM0FHIERQnLxVWvyN2w5QaLAPzleFIy5bcv4KAqvHDoNulfAkyh418BvYC8M3qAUdtaQXbYwCN9mbvAvQrk1mnBhDfpPkTHAQkY3/a7ZTUFxy1VFdWnwuOrYmRiabp/RvWNNqKd2LqwOF0u8VGBumZJ1phogJDwE9WKrdtC2ysf+eHQz6d49w6R9
 jAFHWB5t
 KTjvmEeYfBujvpg0/AxStSelJ0N2G/5qBso2/w0zVfwvRT9zbB676zgQeBTBXDm9xMv/51MjLE/cHU9n5rdGWw/TtuRCy5teQ9NNNPt/cD83OJjjda/+uuc+b2nB582FeI5V9UNOucwcTVT/uPgtP7SdqL2QyIkPjhoPe0l+7Hwuu34kCqZlyl4O7nfAuBeMR47WRWFkIKxPux1ilVmNG6ovV1XYIg5aD5GwD2Cgn/czhx+2VBqVGkEotKznmvC0JlW+S/0Qlx5ezksPTyLPY9bEURoniKAwHQnL3Zkn8ju/wNqHcTzzAoSdLWXeSRTCpuVSSDLD2ejssGLfypGk9dUrPlwx+xZDDGH1e5PtU0F4rfz2pNaIXqlSt98xXrFTNE2qGsXcIOjjRQNC4WDXdZ7uyq++1GnyCrBDvDtXMk07/VlIUu6vRfUdXknRhRPzLA5apZw2nLS3pfTtAfkG+ee84IJ9j54PXt6IhdXLCWJIH6U6ran+VsIFuEz/gzxdV6ICnE6OUAZdk+dI37FwQFTqjmrQPFFROciAFJBJVT6711+9mogi3qetF8Wt3A7yEQfNBcwyKu1e2wTJSfhj4+bVeQxtJRv719uZ2hJUPCVqqbxtuIxiPmalXh/aMqNc6GgmE7Jamclw7ceDLodMapg3ycrDfLOm2r7SU3TmF+j4Fdfo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 22:55, Konstantin Khorenko =
<khorenko@virtuozzo.com> wrote:
>=20
> The per-memcg shrinker units are charged, but most XArray nodes that
> hold them are not. shrinker_units has no XA_FLAGS_ACCOUNT, so a node
> allocated under the XArray lock gets no __GFP_ACCOUNT, and it lives
> as long as the memcg.
>=20
> Set XA_FLAGS_ACCOUNT for non-root memcgs, as "mm: list_lru: charge
> per-memcg lists and XArray nodes" [1] does for lru->xa.
>=20
> The root memcg stays uncharged: whatever task allocates a shrinker
> installs the root's units, and would pay for the root's nodes.
>=20
> Link: =
https://patch.msgid.link/20261204173929.2355221-2-hannes@cmpxchg.org [1]
> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
> ---
> mm/memcontrol.c | 9 ++++++---
> 1 file changed, 6 insertions(+), 3 deletions(-)
>=20
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index e3bb4dfb304fa..1fbc7a746576f 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4240,7 +4240,8 @@ static void free_mem_cgroup_per_node_info(struct =
mem_cgroup_per_node *pn)
> 	kfree(pn);
> }
>=20
> -static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, =
int node)
> +static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, =
int node,
> +					   bool root)
> {
> 	struct mem_cgroup_per_node *pn;
>=20
> @@ -4262,7 +4263,9 @@ static bool =
alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node)
> 	INIT_LIST_HEAD(&pn->objcg_list);
>=20
> 	lruvec_init(&pn->lruvec);
> -	xa_init_flags(&pn->shrinker_units, XA_FLAGS_LOCK_IRQ);
> +	/* Any task allocating a shrinker installs root's units: no =
charge. */
> +	xa_init_flags(&pn->shrinker_units, root ? XA_FLAGS_LOCK_IRQ :
> +		      XA_FLAGS_LOCK_IRQ | XA_FLAGS_ACCOUNT);

I'd like to rewrite it to:

gfp_t xa_flags =3D XA_FLAGS_LOCK_IRQ;

/*
 * The root memcg's units are installed by whichever task allocates
 * a shrinker.  Charging its XArray nodes would charge that task's
 * memcg for memory that lives as long as the root memcg.
 */
if (!root)
        xa_flags |=3D XA_FLAGS_ACCOUNT;
xa_init_flags(&pn->shrinker_units, xa_flags);

It's clear to me.

Thanks,
Muchun

> 	pn->memcg =3D memcg;
>=20
> 	memcg->nodeinfo[node] =3D pn;
> @@ -4340,7 +4343,7 @@ static struct mem_cgroup =
*mem_cgroup_alloc(struct mem_cgroup *parent)
> 	}
>=20
> 	for_each_node(node)
> -		if (!alloc_mem_cgroup_per_node_info(memcg, node))
> +		if (!alloc_mem_cgroup_per_node_info(memcg, node, =
!parent))
> 			goto fail;
>=20
> 	if (memcg_wb_domain_init(memcg, GFP_KERNEL))
>=20
> --=20
> 2.43.0
>=20



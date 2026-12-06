Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1E73606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jL+Mq1B4
Received: by kanga.kvack.org (Postfix)
	id C94146B05B7; Sun,  6 Dec 2026 03:19:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C44D66B05B8; Sun,  6 Dec 2026 03:19:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5A526B05B9; Sun,  6 Dec 2026 03:19:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 429276B05B7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:19:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C3C53803FF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:19:39 +0000 (UTC)
X-FDA: 85512859278.22.148315E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 190A320004
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:19:37 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jL+Mq1B4;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796545178;
	b=W/+BP3DYvkJP09Z3vAVoIJMISjNvPSvMU3xNcgcW2skESHniIkRcEZJxh9YVwXhQmBE/vC
	oFEPYKEoXvfiJ39u2st2npGBEAd2wLnQWGDd6fh6H/Q4g/1LA/JWsJdW8dVV/rasDmPstf
	lfE+yGD8OTkmdMyJE7zeR8MuxSnRm5Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796545178;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fQlgII+RJ2cDVapcRJKu6Zy+pDj/VlsDfTUkZkushuE=;
	b=jeeGcDYKBUXzvSNLSUvvCn5OM4DqZKR7F022hP4/kx3FfBNWyVWWjLxmNb7oq8rl/PTurX
	CeOdh3WUODyV4EyP9GT08/WVzuydgnQXVY5fmWVF7aVakLfUj4ozN2baSbM1uKC1/V3AL1
	psPZefYdg5mEdnACRxc5/oFZ3ctqdFw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jL+Mq1B4;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0376E44311;
	Sun,  6 Dec 2026 08:19:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21B761F0093B;
	Sun,  6 Dec 2026 08:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796545176;
	bh=fQlgII+RJ2cDVapcRJKu6Zy+pDj/VlsDfTUkZkushuE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jL+Mq1B4JmkWpIpd9iRCuGsubjNpiygfdci8z8NF1iIh567cqSdB3K7uNTsCFeTyY
	 dpE56AJCxnH867si1HMwNN+3+l4LdEoequ0Ri/qViZYYORoGP4TKaXQaDD/oj1Gh7r
	 ZQgjxo9wcQcXc8mK/vKZiBn1OBLrnIFqXinzKXqojnENKRljBni+vu+DtNRjCLhUnt
	 nk1pP+ax9XV7yTJgq1rlMRusj9EsQiPQGHJDiQ62Jd6HYM0d6pi8uJrQNL66QyqDd1
	 1iql5afIvQUw8qKVKtKpn/CGCyfMmIXwiORJWVRhoCNqg2bXJeDjfVkoiX9Cqcuj6l
	 Nqe2mZM7YSM4w==
Message-ID: <sashiko-outbox-252269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 3/3] net: multicast: account device records
 created by sockets to memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yingjie Wang" <x-professor@outlook.com>
Cc: "David Ahern" <dsahern@kernel.org>, "Ido Schimmel" <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Simon Horman" <horms@kernel.org>, "Binbin
 Deng" <18983559317@163.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>,
 =?utf-8?b?bGludXgtbW1Aa3ZhY2sub3Jn?= <linux-mm@kvack.org>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261205081925.2230129-1-x-professor@outlook.com>
References: <20261205081856.2229881-1-x-professor@outlook.com>
 <20261205081925.2230129-1-x-professor@outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:19:35 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 190A320004
X-Rspamd-Server: rspam03
X-Stat-Signature: 7rem78x3rhfru6rk68hbibcgmqd4cgdc
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	TVD_PH_BODY_ACCOUNTS_PRE autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796545177-326814
X-HE-Meta: U2FsdGVkX1/0Ht2pmoG1g+BE/r9J4rW7Jo4g8VSv4tCT3F6Lp28y/UZuVQ578PPcR62HR+vzw2J254BATfR00uGr8YNG0AIaPMpIsXAevoDHpdY4+D6ePPt4d6F9P7Cn3NrjaXVg+6oEcl1eHTFjxEa7SuqVwVzfCy/R5oOCbj4J/nnL02nwxKGHCmXk9QE8y2lDDSH+w8og/p2LKYdKyljPI3lgGHdCW7rlBNu61bstc8y2svY/155tyfMCorjXSL4JgRiRBpJ6OIG8p7pBBBJmo3r4gsHjSAJLTmfX45ldyKeOKdRcZnQyVzPUstVGkBy/AaaAngTysZXuSVFN+him0gKvPWQzBtiFAucelIO+H0NVkRjIwdQCFEJeN2VahcQOwxnmAmM13HC9GJdz0OBG5HN1yzgLlz0g+5CqTfBicy4t0FkWOH/JHkiy5lkGxRXLQi70WU0xdyxqL0F6W/AynACBJgsqtbfgRlAce+nR4qnyCJ1ado1tdBa4wzp1OO1s9AflsTVIuU2E8/2tNydWcSO7HoL7dxjp4qcL9G+A+Xh+7lhA+8nlJji2/C2lrx0n8bnYo4ktgUzUqMdzP/M38dKA34qc7ymKvEYODhDjedATsvLwtU5K1YnWIFaCBaQAw4oWA2nigGf2vI1k/xGP/vDTzCp5rSdN+V2e0RQEjLyAwuAniZbf2aOOPpFxEIzhezi55BD+V77kH9E+iU2BoEgK9dTmk8xeny0ufleGH3FiXwhOcfB7XiD+6E0q3ccRgT1tjvdJ7TzDbrCnEXWNO8WZF05IfKnYMf3j5a7yIskqc1p1o/Eg4nzCSfIZVUi/YYhYxpfQXndJ7SWohaA/cKgx0/5UYEVKcTZouk63Ja6HZastJLAQBHDcY7Gx3QWP9xsIimu91bp0RZm74YhEUNTyJ8fxpF5I3YB8RbxEO+AAtgdMoapmEj4SaAZux+BQodOMn66O8YFSdff
 Spthdaw/
 BpFFf5/AH6hwVy8NIZxyIvKVWgJdRBzZ9a1uEJTG457czLhVAlVttdo/MYrZ8/1yea1Sn/9bmmAZ00CG/oFzBPTrFGt4P1Q0x2Tr6smMOHhyj+YZD69PBr8mkhlbCJUrmoQ98jSbhO/67ZwcSmkqRajNUvQkLqbou2LHA3Gu87Adm1ayN4q7IrpYU+7mhuKZCZWBMahuamB3Tnh8xEjImvs2PMXVYhkqmY6x8UYGp4xXcBcVByUb9ZFqURZ0AXH3ve6lrVOxqb+iy/QhVV37xSEH0dC48a0m2DDuCf0Qcy/9r6yQ0F2UArqP7icpMrqsjuSeRkbQkqLmhacMLVEjuyue9DN/paU28uj/U6HKC+/wCg6XBv7wflCYdXRJ5rvny97m80JQYctwhyj65e53C5oEtrOhqu4/1Z+8ve7Tzzea+OvfHD3Pp0CprjNUc8GqME3PUr/k1+YW5sFjHZVCxC+YtK12xXLxuq1L/wYa2mbYjkIWW0rZpH7zgRl1w11MqUvT6WNBPYFBwNrcLmZJgTyH0g2yw28X/fT1igsDDH0XphrBG8m7eMIyGTc+LjNhZHTxt9OSdTlf0H1+MO4u1wPJFBZ0MFyas/vRnuDxWtS837YKBVfaPX8JtaToAUawwTVDP0jL4owOT6pPIbZ3TMjaRfNxz17sQnc+BzSBDQiZCOd9La7t2M4evakcKM8909nQShduLiv7E9RbjulFENeuwz3SzrthKmWS0Tw6AJvbQGZ83bZ1i5DT8+3Vk/9pOazI4KHFDurcXGMDrNZUtoKqiYXGtOJdm1J0rGxPmhnt6U65jn51zFL7mLRgxwMLyfIe68Lx1B3QcTXkaEql1WH3nfFzQr5rune61orBaFPUYZRGyARtVtK+hyMx4X39R42oYz8EYVgS72yI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net: igmp: GFP_ATOMIC | __GFP_ACCOUNT force-charges past
  memory.max
- [High] net: multicast: GFP_KERNEL_ACCOUNT tombstones trigger memcg OOM
  on close/exit
- [Medium] net: multicast: sf_setstate() charges memcg on non-socket
  group joins
- [Medium] net: multicast: blocking memcg charge loops stall rtnl_lock
  and mc_lock
--

commit 5c15b2b8f2430c6138cc500d32bf6bfa76cf5b05
Author: Yingjie Wang <x-professor@outlook.com>

net: multicast: account device records created by sockets to memcg

This commit charges IPv4 and IPv6 multicast device group records, source
entries, and deleted-record tombstones created by socket operations to the
caller's memory cgroup, and makes ____ip_mc_inc_group() return an error so
IPv4 socket joins fail with -ENOBUFS on allocation failure.

> diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
> index 1ed7192e7cd6f..eb48c940397a3 100644
> --- a/net/ipv4/igmp.c
> +++ b/net/ipv4/igmp.c
[ ... ]
> @@ -2062,7 +2061,9 @@ static int ip_mc_del1_src(struct ip_mc_list *pmc, i=
nt sfmode,
>  #ifdef CONFIG_IP_MULTICAST
>  		if (psf->sf_oldin &&
>  		    !IGMP_V1_SEEN(in_dev) && !IGMP_V2_SEEN(in_dev)) {
> -			struct ip_sf_list *dpsf =3D kmalloc_obj(*dpsf, GFP_ATOMIC);
> +			struct ip_sf_list *dpsf;
> +
> +			dpsf =3D kmalloc_obj(*dpsf, GFP_ATOMIC | __GFP_ACCOUNT);
> =20
>  			if (dpsf) {
>  				*dpsf =3D *psf;

[Severity: High]
Can GFP_ATOMIC | __GFP_ACCOUNT here (and in ip_mc_add1_src() and
sf_setstate()) allow an unprivileged task to force-charge unbounded
struct ip_sf_list records past memory.max?

Because GFP_ATOMIC includes __GFP_HIGH, try_charge_memcg() skips reclaim
and OOM and unconditionally force-charges past memory.max without failing.
In ip_mc_source(), once psl is allocated on the first IP_BLOCK_SOURCE,
alternating IP_UNBLOCK_SOURCE and IP_BLOCK_SOURCE for distinct sources
reuses psl in place with zero blocking GFP_KERNEL_ACCOUNT allocations.

Each IP_UNBLOCK_SOURCE appends a force-charged dpsf to pmc->tomb and
postpones in_dev->mr_ifc_timer via igmp_ifc_start_timer(), preventing
pmc->tomb from draining while the loop runs.  This defeats memory.max
isolation and contradicts the commit message claim that unchargeable
deleted records are not created.

Using GFP_NOWAIT | __GFP_ACCOUNT (without __GFP_HIGH) for the optional
tombstones in ip_mc_del1_src() and sf_setstate(), and either
GFP_NOWAIT | __GFP_ACCOUNT or preallocation outside pmc->lock for
ip_mc_add1_src(), would let try_charge_memcg() fail at memory.max.

[ ... ]

> @@ -2923,7 +2929,9 @@ void ip_mc_drop_socket(struct sock *sk)
>  		in_dev =3D inetdev_by_index(net, iml->multi.imr_ifindex);
>  		(void) ip_mc_leave_src(sk, iml, in_dev);
>  		if (in_dev)
> -			ip_mc_dec_group(in_dev, iml->multi.imr_multiaddr.s_addr);
> +			__ip_mc_dec_group(in_dev,
> +					  iml->multi.imr_multiaddr.s_addr,
> +					  GFP_KERNEL_ACCOUNT);
>  		/* decrease mem now to avoid the memleak warning */
>  		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);
>  		kfree_rcu(iml, rcu);

[Severity: High]
Will passing plain GFP_KERNEL_ACCOUNT for optional deleted-group tombstones
on socket teardown trigger spurious memcg OOM kills of sibling processes
and O(N) reclaim storms under rtnl_lock()?

The same applies to ip_mc_leave_group() and IPv6 __ipv6_sock_mc_drop(),
ip6_mc_del1_src(), and sf_setstate().  Old membership and group records
are freed via kfree_rcu(), so their slab charges stay accounted while
synchronous tombstone allocations push the cgroup over memory.max.

In do_exit(), exit_mm() clears current->mm before exit_files() closes
sockets, while current->objcg remains set until cgroup_task_exit().
Because task_will_free_mem(current) returns false without current->mm,
try_charge_memcg() calls mem_cgroup_oom() and kills a surviving sibling.

Since these callers ignore NULL and continue iterating, every remaining
group or source repeats direct reclaim and OOM while holding rtnl_lock()
or idev->mc_lock.  Using GFP_NOWAIT | __GFP_ACCOUNT (or adding
__GFP_NORETRY) for best-effort tombstones avoids OOM kills on teardown.

> diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
> index a9f2e474fad05..be648c768ecb5 100644
> --- a/net/ipv6/mcast.c
> +++ b/net/ipv6/mcast.c
[ ... ]
> @@ -275,7 +276,8 @@ static void __ipv6_sock_mc_drop(struct sock *sk, stru=
ct ipv6_mc_socklist *mc_lst
>  		ip6_mc_leave_src(sk, mc_lst, idev);
> =20
>  		if (idev) {
> -			__ipv6_dev_mc_dec(idev, &mc_lst->addr);
> +			__ipv6_dev_mc_dec(idev, &mc_lst->addr,
> +					  GFP_KERNEL_ACCOUNT);
>  			in6_dev_put(idev);
>  		}

[Severity: Medium]
Could blocking GFP_KERNEL_ACCOUNT charges in teardown loops stall
idev->mc_lock and global rtnl_lock() for seconds when a cgroup exceeds
memory.high?

Once a single syscall accumulates more than MEMCG_CHARGE_BATCH (64 pages)
in current->memcg_nr_pages_over_high, try_charge_memcg() synchronously
calls __mem_cgroup_handle_over_high() on blocking allocations, reclaiming
and sleeping up to 2 seconds while holding the caller's lock.

Under default sysctls, closing one IPv6 socket with ~2,000 joined groups
loops through __ipv6_sock_mc_drop() -> mld_add_delrec() and sleeps under
idev->mc_lock, blocking rtnl_lock() holders in ipv6_mc_down() or
ipv6_mc_destroy_dev().

The same happens directly under global rtnl_lock() in ip_mc_drop_socket()
(for example via close_range() across sockets) and ip_mc_leave_group().
Using GFP_NOWAIT | __GFP_ACCOUNT for these best-effort tombstones defers
memory.high throttling to return to userspace after locks are released.

[ ... ]

> @@ -2566,7 +2573,7 @@ static int sf_setstate(struct ifmcaddr6 *pmc)
>  				    &psf->sf_addr))
>  					break;
>  			if (!dpsf) {
> -				dpsf =3D kmalloc_obj(*dpsf);
> +				dpsf =3D kmalloc_obj(*dpsf, GFP_KERNEL_ACCOUNT);
>  				if (!dpsf)
>  					continue;
>  				*dpsf =3D *psf;

[Severity: Medium]
Does hardcoding GFP_KERNEL_ACCOUNT in sf_setstate() (and
GFP_ATOMIC | __GFP_ACCOUNT in IPv4 sf_setstate()) charge non-socket
multicast joins to the caller's memcg?

When a non-socket caller such as addrconf or ndisc calls
ipv6_dev_mc_inc() -> __ipv6_dev_mc_inc() for a group that already has
socket MCAST_EXCLUDE source filters, __ipv6_dev_mc_inc() calls
ip6_mc_add_src() without forwarding gfp, which reaches sf_setstate().

The same happens in IPv4 via ____ip_mc_inc_group() -> ip_mc_add_src() ->
sf_setstate().  This can trigger memcg reclaim, OOM, or forced charges in
an unrelated task's cgroup, contradicting the stated policy that
non-socket joins remain uncharged.

Forwarding the caller's gfp (or whether __GFP_ACCOUNT is set) from
__ipv6_dev_mc_inc() and ____ip_mc_inc_group() through ip6_mc_add_src() and
ip_mc_add_src() into sf_setstate() would keep non-socket joins uncharged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205081856.2229=
881-1-x-professor@outlook.com?part=3D3


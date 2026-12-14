Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1013B606A699
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeXgn66o
Received: by kanga.kvack.org (Postfix)
	id 21DAC6B05B1; Mon, 14 Dec 2026 09:45:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CE846B05B2; Mon, 14 Dec 2026 09:45:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E4AF6B05B3; Mon, 14 Dec 2026 09:45:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 99DFF6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:45:50 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 25E3A40AAA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:45:50 +0000 (UTC)
X-FDA: 85542862860.23.55F2D1E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5CD5A20014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:45:48 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SeXgn66o;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797259548;
	b=zjTSN8i6mzwBra5cJbaypnh3+DEsaPS4WLKGNr0xdgJ67m53vcp8y3XIjEXIS0kr2mlnRk
	94HGl8HSuaDpOYsUnf2QPRYVI7dHHpHpAWofifCjoZvn34GAYKDrULQhvU2i308jOpJuVi
	Ni4OFU580i/U6n3P/DwnU3Frg7Mretc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797259548;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DqTMmfKUNRDnstfBU0jEkD5DRRlz8q0jKpYGf0ENvwM=;
	b=P2B4E/GoLPRDw41nzB4TVnDt1QWr6ml6RTbi0KZDA3YbtodsvFEIXr51l1MgbKOxTnWSEX
	Al1SuJwHbHcgx8wa6fhZ+vRLcRJj0GXe6KXhDAVOJ+HFV4yAGon9I0tPjMIvFThK5yP5b1
	zoyu7/uv7DVxNXibJcBH2Qxb4Xm1LU8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SeXgn66o;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D1A23621E8;
	Mon, 14 Dec 2026 14:45:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56141F01563;
	Mon, 14 Dec 2026 14:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259547;
	bh=DqTMmfKUNRDnstfBU0jEkD5DRRlz8q0jKpYGf0ENvwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SeXgn66oyjCT0w5t23tSO7h8vZxDmtJFwoBYyu038CZqPyVBEdM0TnLIlo8EVuJ2I
	 C/dhowkuLGLQ54R8R2yL1h8uZrmPpbED/fOxajQkcmfKIyvb+Abp0s4avdtQiA8jY4
	 PQd7cw7UJQj+Gv3bV1nYKtXgK5fYSm4UaNPP5ygSVD9l7ZGhevgqHoh02TMiWV6pJS
	 OX5TyFUeXmdwwidEGg0jsnM9OJdrwt7ivYyRUQGiNYojPYsjSDRyhWiCn0iu5UbDhF
	 wNcz96ql9hyz6KIeD8LjpBbMxBLP8mJHT7zIrCXdUZl8dzHtyE6IlcVl470vqdZQXd
	 BV9xvu5Fw43Cg==
Message-ID: <sashiko-outbox-268748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 3/3] net: multicast: account device records
 created by sockets to memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yingjie Wang" <x-professor@outlook.com>
Cc: "David Ahern" <dsahern@kernel.org>, "Ido Schimmel" <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Simon Horman" <horms@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, =?utf-8?b?bGludXgtbW1Aa3ZhY2sub3Jn?= <linux-mm@kvack.org>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261213144523.2577371-4-x-professor@outlook.com>
References: <20261213144523.2577371-1-x-professor@outlook.com>
 <20261213144523.2577371-4-x-professor@outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:45:46 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5CD5A20014
X-Stat-Signature: ymfxdnyuqfwxkzt6g49t4cfhwmywx8hq
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	TVD_PH_BODY_ACCOUNTS_PRE autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797259548-363947
X-HE-Meta: U2FsdGVkX1/L+yBxvEgymz+jFhr2+PgrV5VMIf37lYW89H6Y6EMeVB0br5MeRSMM31GlqdY5AnD3/pmUIlhh22eLsnPf/VbmNFSVk5yZ4qQ4MM40I3rX7wUdxNVIg6GMi/KK1W4w74kvPKEKXp07g0aLeyvn+Np+2IIUAIjNwdQati0w+Zhh99NZ86Hycn+ECFV2DZMLcpKD/z6iW6eaWma2P/PHMmtmzpfJnD1/qe+TCcw4WSpHPn+8pCwekgZbn4hctG72Dj/tjShQ/UetwbvBZl4tA3uesxRP/Tw8e6c/k5NnAyE8otuzBXWAegw/zR2qFly6M9Ww0ajam3FKNsPZqYczdardSfQ0YBlJcGgyyeWxcJSD54SYgNxlOrFlOUxXh9I8vh+dvcNc/1HxFcD7cCYU8oWqtlTuxl6AJHT/8dxNaOmhlm/vd0FDKCZ9ZRsDldrpoZCclqC9P8dtLmi8Wa0fI3r1QvrcSjeflSBDLMLN5jfyrBiF07H2DBWk7lcQRnIgGBBfqOW4yYfkADSHDZz1MNbNfbmk3QenpjII4xneb2kDU7dYmiOhoQSJjqx+UdAyYd6ZVgHqjhxOQ6iZ7a2N0RQKNYUGNQqLMtHnluQmEMmsc/Wu/5lJedXHRJRBrnZ9gEm+V+SLa2s6fWXsia8XHz9JiRPilqY4i01OUNBa/78TSJ08+CgMAkgI88cjOGcj/gHsunNqXQViU8y0qH2GS0i0iXSeSHnwNm6/0FXk5rmA4HLimAYjXrvbSXkrkJGHNhQFPD8nUbDC6g/vsKUYQMed3H6NQHKN5pzqRqRYnsEHXOvFUQb62GN3Oe8pgHo0Lm8peLT8zPfV1kGwPdIQTYU9Zrw/pwQpmPzYN+jIWmd+A94a7c7zDvX0NPdwkz8N0j8Zd70gCDjemdgT23eATn6mBCtoYhlpwRgypC1dj+M9z/9sr2Mc7UqtNqWOGLr2kQhku5fuwsA
 4OGuxcrL
 gb71AP44Z4W7e4fIneZRLNw42/DyO0NQdKi4U9wD5EmzD8WVMzh95B+St6Xd0RpPTPP31zAM1cnoqZeY3ktetC3xhWIpDUodYRaW0Et0sXTWxrP3gf8iYDvMnfMzdMKDcBi6NZNJoIcbV7T7xZXtrfzv8IkcRqz8z3TfZDPzhnecP0EwI1GYhXE8oxPK5hLufJqgmUux+XpN8l09vuR0b6u5s/0d930Zl3nOE7MOrQ+E319rpCePH8w+ML0MnSrtKW2w8UgVeRCNwUgVJlBeoMwcdbN1Wilh2P3ye20mry7V6azQEZGmxBkROH9bJBHkF2PWWml/4eSIBUv22R8cfzP6fIOfQ2yWYVgA/Ys3jXyGqHP/XswwEJRlVjuU/cwdbjSujiR/+RuWNMFpFejMkigoj013dPWYqq0BzW6kM1Rksd35U64vu7kl7mtASmJY1Monc4kSioNkzGrHVbDTVeyMs2CTPIJfih2+Y3APZKrMROz5A/1myZe0UfGtbTysEr0tvcIEPtEqzWAMds4Wd5x8Pj7vxJv2bsm35PVajHxZ49a3qTENHgjSO5aaC7EWKZqMeOIw3YYc2oe06X8YwPEilWQkNXf2Q1T4RWJYNtUYThGO7Y/pqRoG7sPvQrYAU+yYYsDvAbrPBQXfcW7jr4K9HKcvqiiVBvapoph+lGRGa//4K1FaPO1+q2pTfwZA2zRg1Pp+syLjYimCjSWYkRhI+ESkhtc9ZBj4gYZ/R+MaOIhngmnS8VoGLDTDdBzEriDjtn7H3AHzqludOLet4iLufEJY7wX6Vgphsdmw+xAS6D02urjFWN+s6hlGJv8ml5Sva6Fi7cgLLR0qMxMvrMpHzRC3RnuJ5JVaC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net: multicast: device-down tombstones bypass memcg in
  ip/ipv6_mc_down()
- [High] net: igmp: blocking memcg pre-allocation loop in
  ip_mc_add_src() under RTNL
- [Medium] ipv6: mcast: GFP_KERNEL_ACCOUNT loop under mc_lock in
  ip6_mc_msfilter()
--

commit ef309eeee6606b81cf89a79c8d9f56fc450dc184
Author: Yingjie Wang <x-professor@outlook.com>

net: multicast: account device records created by sockets to memcg

This commit charges socket-created IPv4 and IPv6 multicast device group
records, source entries, and deleted-record tombstones to the caller's
memcg using GFP_KERNEL_ACCOUNT and GFP_NOWAIT | __GFP_ACCOUNT.  It also
preallocates IPv4 source entries outside pmc->lock and propagates group
allocation failures from ____ip_mc_inc_group().

> diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
> index 27ba0cdcc3424..20ac35e8b3fbe 100644
> --- a/net/ipv4/igmp.c
> +++ b/net/ipv4/igmp.c

[ ... ]

> @@ -2265,14 +2268,25 @@ static int sf_setstate(struct ip_mc_list *pmc)
>   * Add multicast source filter list to the interface list
>   */
>  static int ip_mc_add_src(struct in_device *in_dev, __be32 *pmca, int sfm=
ode,
> -			 int sfcount, __be32 *psfsrc, int delta)
> +			 int sfcount, __be32 *psfsrc, int delta, gfp_t gfp)
>  {
> +	struct ip_sf_list *new, *spare =3D NULL;
>  	struct ip_mc_list *pmc;
>  	int	isexclude;
>  	int	i, err;
> =20
>  	if (!in_dev)
>  		return -ENODEV;
> +	/* new source entries are linked in under pmc->lock */
> +	for (i =3D 0; i < sfcount; i++) {
> +		new =3D kzalloc_obj(*new, gfp);
> +		if (!new) {
> +			err =3D -ENOBUFS;
> +			goto out_free;
> +		}
> +		RCU_INIT_POINTER(new->sf_next, spare);
> +		spare =3D new;
> +	}

[Severity: High]
Can this GFP_KERNEL_ACCOUNT loop stall host-wide rtnl_lock() in memcg
reclaim and throttling?

ip_mc_msfilter() calls ip_mc_add_src() with GFP_KERNEL_ACCOUNT while
do_ip_setsockopt() holds rtnl_lock().  In a user and network namespace, an
unprivileged user can raise per-netns net.ipv4.igmp_max_msf and
net.core.optmem_max, then pass a large source list to
setsockopt(IP_MSFILTER) from a cgroup over memory.high.  Once charges cross
MEMCG_CHARGE_BATCH (64 pages), try_charge_memcg() synchronously runs direct
reclaim and schedule_timeout_killable() for up to 2 * HZ per batch while
holding rtnl_lock(), freezing network management across the host for seconds
to minutes per call.

Because this loop also allocates all sfcount entries before checking whether
pmc exists or whether the sources are already in pmc->sources (and
ip_mc_msfilter() calls ip_mc_add_src() before ip_mc_del_src()), repeated
filter updates on existing sources allocate, charge, and immediately free
sfcount entries under rtnl_lock().  That lets an attacker repeat the stall
with zero net memory growth and can trigger spurious -ENOBUFS or OOM kills
near memory.max when no new device entries are needed.

[ ... ]

> diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
> index a9f2e474fad05..0dcc4501df177 100644
> --- a/net/ipv6/mcast.c
> +++ b/net/ipv6/mcast.c

[ ... ]

> @@ -574,7 +576,8 @@ int ip6_mc_msfilter(struct sock *sk, struct group_fil=
ter *gsf,
>  		}
> =20
>  		err =3D ip6_mc_add_src(idev, group, gsf->gf_fmode,
> -				     newpsl->sl_count, newpsl->sl_addr, 0);
> +				     newpsl->sl_count, newpsl->sl_addr, 0,
> +				     GFP_KERNEL_ACCOUNT);

[Severity: Medium]
Should ip6_mc_msfilter() avoid blocking GFP_KERNEL_ACCOUNT allocations in
ip6_mc_add_src() while holding idev->mc_lock?

ip6_mc_msfilter() holds idev->mc_lock across ip6_mc_add_src() ->
ip6_mc_add1_src(), which allocates a struct ip6_sf_list with gfp for each
missing source.  If net.ipv6.mld_max_msf and net.core.optmem_max are raised
above defaults, a task in a cgroup over memory.high calling
setsockopt(MCAST_MSFILTER) with thousands of distinct new sources crosses
MEMCG_CHARGE_BATCH and sleeps in try_charge_memcg() ->
__mem_cgroup_handle_over_high() for up to 2 * HZ per batch while holding
idev->mc_lock.  Any concurrent rtnl_lock() holder calling ipv6_mc_down() or
ipv6_mc_destroy_dev() on that interface then blocks on idev->mc_lock,
stalling host-wide rtnl_lock().

Preallocating newpsl and the needed ip6_sf_list entries before taking
idev->mc_lock would avoid sleeping in memcg throttling under the mutex.

[ ... ]

> @@ -2811,7 +2822,7 @@ void ipv6_mc_unmap(struct inet6_dev *idev)
> =20
>  	mutex_lock(&idev->mc_lock);
>  	for_each_mc_mclock(idev, i)
> -		igmp6_group_dropped(i);
> +		igmp6_group_dropped(i, GFP_KERNEL);
>  	mutex_unlock(&idev->mc_lock);
>  }
> =20
> @@ -2828,7 +2839,7 @@ void ipv6_mc_down(struct inet6_dev *idev)
>  	mutex_lock(&idev->mc_lock);
>  	/* Withdraw multicast list */
>  	for_each_mc_mclock(idev, i)
> -		igmp6_group_dropped(i);
> +		igmp6_group_dropped(i, GFP_KERNEL);
>  	mutex_unlock(&idev->mc_lock);

[Severity: High]
Does passing uncharged GFP_KERNEL here allow an unprivileged user to pin
unbounded tombstone records outside memory.max?

In a user and network namespace, an unprivileged user can bring an interface
up, join multicast groups within memory.max, and bring the interface down.
ipv6_mc_down() calls igmp6_group_dropped(i, GFP_KERNEL) -> mld_add_delrec(),
allocating an uncharged struct ifmcaddr6 tombstone for each group in
idev->mc_tomb, and then stops mc_ifc_work without clearing mc_tomb.  Closing
the socket frees the charged records, and toggling the interface up and down
again before the second report firing leaves the orphaned tombstones pinned
in mc_tomb with zero cgroup charge until device destruction.

ip_mc_down() -> igmp_group_dropped() -> __igmp_group_dropped(im, GFP_KERNEL)
in net/ipv4/igmp.c has the same uncharged path for in_dev->mc_tomb, as do
ipv6_mc_unmap() and ip_mc_unmap().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213144523.2577=
371-1-x-professor@outlook.com?part=3D3


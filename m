Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23A55606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 12:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MURMqVwA
Received: by kanga.kvack.org (Postfix)
	id 7F19D6B05B6; Wed, 16 Dec 2026 07:48:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A27C6B05B7; Wed, 16 Dec 2026 07:48:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61C316B05B8; Wed, 16 Dec 2026 07:48:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 253626B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:48:02 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A5FCC804DB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:48:01 +0000 (UTC)
X-FDA: 85549823562.24.B9CA8C9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id ED788A000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:47:59 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MURMqVwA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797425280;
	b=iMxQubNgZfjPE2780YGjshufbLO7fK85tzV8uHPh5i0xsT9YFOKsuQgcd/Mwiv2n9Q+vve
	g54OUa2inCi3kPUW/msFt5FR1ZQKhQBhIbUu3KvT3V1lDKEmFp8Lmu11E/kmg6Wau4SlZI
	hT2UC6XcYvS6UI1/fjDBYw+BRXbsCZs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797425280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TwosmGoBLKBzFtKJumRpYjUMpbCofjch8sTE/jO2Gzc=;
	b=0E3MVldTU4BHrppZHiwCULCT5htamAtHMfLHWXyQzdXhSOtbfIJc4vohIVMq4rGuQcWk7b
	OdJgm74MNK0nhe63OqmdhfVJdXtroHBKtSXL1SxWtbfO+Bxj/C+DJOsox3GB1inxP4ZyNJ
	x6olE27fo2HsZs0TQTeZiNXBd+4DajA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MURMqVwA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 87A9E61177;
	Wed, 16 Dec 2026 12:47:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492371F01566;
	Wed, 16 Dec 2026 12:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425279;
	bh=TwosmGoBLKBzFtKJumRpYjUMpbCofjch8sTE/jO2Gzc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MURMqVwAWn4wsOBzeGIBPJEhG/pbMhC359YuxGxKxUwsCwt2fLGTfnRmXjfSGA8wv
	 DZBzuEpYMGjRImhSZyVVt5yqXjhrA6m3VfJHaufXKU06DveBTW3t7cGWSpd2WGIonr
	 DT7CJ7TMGKB+IXYMN5rjrKdFTLOHHWx38gclk4yggeRK30ROCHBrywl5maDCiUqxU0
	 96+uu/E9/Khf9YaZFqLdAXzRpmsBsfB1Eq+4ToGtr67bRxRQNmyMxauREVOdlNwFAk
	 EAoKbZ5an6voiwVuUJdpthAUw5yhbJlCEeqCYYHY+J6bADQBa8NmK/5fsTbomY9G2x
	 oX9q3BTSIrCYQ==
Subject: Re: [PATCH net-next v3 3/3] net: multicast: account device records
 created by sockets to memcg
From: netdev-bot+sashiko@kernel.org
To: x-professor@outlook.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, hannes@cmpxchg.org, mhocko@kernel.org,
 roman.gushchin@linux.dev, shakeel.butt@linux.dev, muchun.song@linux.dev,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 12:47:57 +0000
Message-ID: <179742527785.3136.18180087019779336233@kernel.org>
In-Reply-To: <20261213144523.2577371-4-x-professor@outlook.com>
References: <20261213144523.2577371-4-x-professor@outlook.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: q83h5t8683pqhc33skm8qnrw6dk58kpk
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	TVD_PH_BODY_ACCOUNTS_PRE autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: ED788A000E
X-HE-Tag: 1797425279-31227
X-HE-Meta: U2FsdGVkX197yYajs+MF7+kVI3Zw/vqoi06vc2QU32fBkVj02aGnzF+Sd4ZgrbLIPWw0oRg4uFDD1UPoJfGguFuSz6EQIHcznuAVNIl13n5yWnsNDO3qTFtm3aZHjY62stuZ8/Ukj7MZp0KdFGnHZBz4Z74JhdaP6KnHDzgYaSZspAOZzYe7oemcI3ALpQb93gUjx+r5KelTFdJ6nHbEg3o1qOjihTv17aN1OWhiPIGZa1MFjacR9v8yewbgUeh/9MqIQmSdzFb54Bhk5s+Rb520Z6KlZNcI0hzlE78MpuHKYz5w3xAdEj1QTsqmVrOfrKCfaKNI88VieY94AWlJR0BHf5oX7nE9IUUVcZukDkBPbeSWIw73ULcOT4R6Qr+9rvQdmGzsL4ktnes7OJVQ5iA5whC7tcSI5Evsoj7qZsO3XhLpxLKwmKgv8cLMYleRMhBEBsHBTCE6cpTKsiRqt/wpwKhxoblkd9azPg1bttKmUcQjcqVdyRWfbIPz/MQf8Uuk+wHYU3Qp2z69kGzKhVE5uhSRr2+O0YJuaA9kcGP9ybuXGnMEKNybDhf4yTrQPTcUQgUOB1TR33WWTDgjtY31gfra9isyYyEsrrHT6PzCa22BWZW+FTAx9/8h1k/HTHyZ2G5iR0UK+BGTXyq6WZ1aT/dG7MDfjNrIFJ82JGnoe9dvgA8gtecErGkyT0N20fEOqjp5evP/uBjBOWiEXFt2HsqgaUcQwOYpo3sjTVGD3ILabggcZQ74L+3CGm24L6ROwTsTcaAhSjWpxR5CkuSlCqOy9umrvv5Yj6VxHCW1Pv/oCzosVyZyODv85scc+YKCtxfIBp9+MBKueVgWQB1eI76oZJ4hZrtYs4DecnUZmOVbhPGmw5wEwG0oWPSKgsRpAtYvDgBRbMVCKhe7pTGoj1zCYnzm5B9DX+wRuiUWk5YsnYE23Hhh7Mhzyt13ExhN6SNcYNPQeIWWzz9
 oV5Ndj+s
 exUgVO4A9hwoMeM8xcYaliA8j1ny1NDwUw2EIxLBmlPQBtmEC/GP3kqqkOS+O/Rl0oO4HaONgrZSt7beMYIsn/yKV7PtD7yJrES9tGas+dbsedbZKXarLP07rU36imZRBzGnqWIMOHy+ZD3t/oJH2GHjEYgzb74TCH96y0aUAhi/3G0Edgr+Qw0v0BvWiY5ubie+9BH56/bLi5tTcTg3F3mju/SGN2x3xoFh0evf/HpndxEFA1BxhuZo6SlW4+mLKclhTs0a+Sn+apl7UZgR8j8XaGq9Cvonyvs4hfa7VfUqVWLN4xJqbn1Vs+2hP/BB37DrWJ+GWQ6r8hmGdDXvHyUDJf3Fs+kdUOKRQw/g4ea2Occtz6Z1nA5xq9tLHydLz4TsBDvfijXXxpnb0Zyto81SNvUJasCsiz1CCDIt/3dkGRqnssqLp2RTXGKZWX+oD8sJVBOx780SjHypxKjQnDRHY4sYIXfjGH3wlwL3lSsCAp0xF74Vs6xXV/BG08Csy474r70oAbhNjYBjsoMvo04lDyXpPeanO8v6gIj3LKtHGMGiA78+vCOmHm8Tgc3FX3RPNIONfzYyIOIPV/LKp1vEtZYAJC6vTP6WzKhgYPnhVeT4RyHyJd4HxWM9gbCVT8hT+WDVJtgkyJDNNQWUf1iawbaifwj/jTDbH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: igmp: blocking memcg pre-allocation loop in ip_mc_add_src()
  under RTNL
- [High] net: multicast: device-down tombstones bypass memcg in
  ip/ipv6_mc_down()
- [Medium] Deleted group and source records are now allocated with
  GFP_NOWAIT | __GFP_ACCOUNT on every socket-driven leave, close and…
- [Low] In net/ipv6/mcast.c ip6_mc_add_src(), sf_setstate() now gets `gfp
  & __GFP_ACCOUNT ?

--

net: multicast: account device records created by sockets to memcg

This patch charges the IPv4 and IPv6 multicast group records, source
entries and deleted (tomb) records that socket operations create to the
memory cgroup. Group and source records use GFP_KERNEL_ACCOUNT. Deleted
group and source records from socket operations use
GFP_NOWAIT | __GFP_ACCOUNT and are skipped if the allocation fails.

> diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
> index 27ba0cdcc3424..20ac35e8b3fbe 100644
> --- a/net/ipv4/igmp.c
> +++ b/net/ipv4/igmp.c

[ ... ]

> @@ -2477,7 +2503,8 @@ int ip_mc_leave_group(struct sock *sk, struct ip_mreqn *imr)
>  		*imlp = iml->next_rcu;
>  
>  		if (in_dev)
> -			ip_mc_dec_group(in_dev, group);
> +			__ip_mc_dec_group(in_dev, group,
> +					  GFP_NOWAIT | __GFP_ACCOUNT);
>  
>  		/* decrease mem now to avoid the memleak warning */
>  		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);

[Severity: Medium]
Could leave reports now be lost much more often than before?

ip_mc_leave_group() and ip_mc_drop_socket() used to call
ip_mc_dec_group(), which passes GFP_KERNEL. With that flag the tomb
record in igmpv3_add_delrec() practically never failed.

GFP_NOWAIT | __GFP_ACCOUNT cannot reclaim. Once the cgroup is at
memory.max and the per-cpu stock is used up, try_charge_memcg() fails
the charge, even when the usage is reclaimable page cache:

mm/memcontrol.c:try_charge_memcg() {
    ...
	if (!gfpflags_allow_blocking(gfp_mask))
		goto nomem;
    ...
nomem:
    ...
	if (!(gfp_mask & (__GFP_NOFAIL | __GFP_HIGH))) {
		ret = -ENOMEM;
    ...
}

For IPv4 the call chain is:

ip_mc_leave_group() / ip_mc_drop_socket()
  __ip_mc_dec_group(..., GFP_NOWAIT | __GFP_ACCOUNT)
    __igmp_group_dropped()
      igmpv3_add_delrec()    <- returns early when the allocation fails

For IPv6 it is:

__ipv6_sock_mc_drop()
  __ipv6_dev_mc_dec(..., GFP_NOWAIT | __GFP_ACCOUNT)
    igmp6_group_dropped()
      igmp6_leave_group()
        mld_add_delrec()     <- returns early when the allocation fails

igmpv3_send_cr() builds TO_IN/BLOCK records only from in_dev->mc_tomb.
So no leave report is sent, and the upstream router or snooping switch
keeps forwarding the group until its membership interval expires (about
260 seconds by default).

The test notes below the commit message say that closing a socket with
8,000 memberships in a cgroup kept at memory.max by page cache left
4,271 IPv4 and 2,847 IPv6 groups without a deleted record. That looks
like a common steady state for containers, not a corner case.

The same downgrade also affects ordinary source filter changes, not only
leave and close. ip_mc_del_src() and ip6_mc_del_src() hardcode
sf_setstate(pmc, GFP_NOWAIT | __GFP_ACCOUNT). ip_mc_del1_src() and
ip6_mc_del1_src() allocate dpsf the same way. These paths are reached
from IP_DROP_SOURCE_MEMBERSHIP / IP_UNBLOCK_SOURCE through
ip_mc_source(), and from ip_mc_msfilter() / ip6_mc_msfilter() when the
old list is removed.

When dpsf cannot be allocated in ip_mc_del1_src(), rv stays 0, so
changerec can stay 0 and no report is scheduled at all.

Before this patch, IPv4 ip_mc_del1_src() and sf_setstate() used
GFP_ATOMIC, which includes __GFP_HIGH. IPv6 ip6_mc_del1_src() and
mld_add_delrec() used GFP_KERNEL, so tasks that are not in a limited
memcg also lose direct reclaim there now.

The commit message says:

  "That also happens while the cgroup is at memory.max with reclaimable
  page cache, mostly when a socket with many memberships is closed."

Its rationale covers leave and close under RTNL or mc_lock, and
do_exit(). It does not cover the setsockopt source filter paths or the
kernel users that call the leave functions (VXLAN, TIPC, address
auto-join).

Could these records be kept reliable while still being charged, for
example with a bounded fallback, or by leaving the tomb records
uncharged?

[ ... ]

> diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
> index a9f2e474fad05..0dcc4501df177 100644
> --- a/net/ipv6/mcast.c
> +++ b/net/ipv6/mcast.c

[ ... ]

> @@ -2609,7 +2619,7 @@ static int ip6_mc_add_src(struct inet6_dev *idev, const struct in6_addr *pmca,
>  			   pmc->mca_sfcount[sfmode] + 1);
>  	err = 0;
>  	for (i = 0; i < sfcount; i++) {
> -		err = ip6_mc_add1_src(pmc, sfmode, &psfsrc[i]);
> +		err = ip6_mc_add1_src(pmc, sfmode, &psfsrc[i], gfp);
>  		if (err)
>  			break;
>  	}
> @@ -2636,7 +2646,8 @@ static int ip6_mc_add_src(struct inet6_dev *idev, const struct in6_addr *pmca,
>  		for_each_psf_mclock(pmc, psf)
>  			psf->sf_crcount = 0;
>  		mld_ifc_event(idev);
> -	} else if (sf_setstate(pmc)) {
> +	} else if (sf_setstate(pmc, gfp & __GFP_ACCOUNT ?
> +			       GFP_NOWAIT | __GFP_ACCOUNT : GFP_KERNEL)) {
>  		mld_ifc_event(idev);
>  	}
>  	return err;

[Severity: High]
Does this loop do more allocation under RTNL than it needs to?

Every caller of ip_mc_add_src() holds RTNL: ip_mc_msfilter() and
ip_mc_source() under do_ip_setsockopt(), and ____ip_mc_inc_group() on
the join path. The loop now allocates sfcount ip_sf_list entries with
the caller's GFP_KERNEL_ACCOUNT before pmc is looked up, and before it
is known how many of the sources are already on pmc->sources.

For IP_MSFILTER and MCAST_MSFILTER, sfcount is newpsl->sl_count, which
is only bounded by net.ipv4.igmp_max_msf and net.core.optmem_max. Both
can be raised from inside an unprivileged user and network namespace.
ip_mc_msfilter() calls ip_mc_add_src() with the whole new list before
ip_mc_del_src() removes the old one. So when a filter is replaced by a
list that overlaps the current one, most of the preallocated entries
are never linked in and are freed again at out_free. The same happens
when pmc is not found and -ESRCH is returned, which ip_mc_source()
treats as non-fatal.

Each 4-byte source address costs a 64-byte slab object charged to the
memcg. When the cgroup is above memory.high and the task's
memcg_nr_pages_over_high exceeds MEMCG_CHARGE_BATCH, a blocking charge
handles the overage inline:

mm/memcontrol.c:try_charge_memcg() {
    ...
	if (current->memcg_nr_pages_over_high > MEMCG_CHARGE_BATCH &&
	    !(current->flags & PF_MEMALLOC) &&
	    gfpflags_allow_blocking(gfp_mask))
		__mem_cgroup_handle_over_high(gfp_mask);
    ...
}

That runs reclaim_high() and can sleep in schedule_timeout_killable()
for up to MEMCG_MAX_HIGH_DELAY_JIFFIES (2 seconds), here with RTNL
held. With a raised igmp_max_msf, one setsockopt(IP_MSFILTER) charges
megabytes of ip_sf_list entries and can go through this path several
times. It can be repeated with the same source list without any net
memory growth. RTNL is global, so link, address and route changes in
every namespace, including init_net, stall in the meantime.

Before this patch, ip_mc_add1_src() only allocated an entry for a
missing source, with uncharged GFP_ATOMIC, so it never entered memcg
reclaim or throttling. The commit message moves the leave and close
paths to GFP_NOWAIT to avoid reclaim and throttling under RTNL, and the
add side seems to bring the same problem back in a larger form.

Near memory.max the unconditional preallocation can also fail with
-ENOBUFS, reclaim, or invoke the memcg OOM killer for a filter update
that needs no new entry at all.

Could the preallocation be limited to the sources that are actually
missing? For example, the missing sources could be counted under
pmc->lock, the shortfall allocated after dropping the lock, and the
loop retried if the list changed.

[Severity: Low]
Is GFP_NOWAIT needed for these records on the add side?

ip6_mc_add_src() runs under idev->mc_lock, which is a mutex. The
setsockopt paths that reach it do not hold RTNL:

  - __ipv6_dev_mc_inc(), when joining an existing group
  - ip6_mc_source(), for MCAST_JOIN_SOURCE_GROUP and MCAST_BLOCK_SOURCE
  - ip6_mc_msfilter()

A few lines above, ip6_mc_add1_src() gets the caller's full
GFP_KERNEL_ACCOUNT, so it can sleep and reclaim.

Before this patch, sf_setstate() used kmalloc_obj(*dpsf), which is
GFP_KERNEL. Now, if the charge fails at memory.max, sf_setstate() does
this:

	dpsf = kmalloc_obj(*dpsf, gfp);
	if (!dpsf)
		continue;

The MLDv2 state change record for a source whose state just changed is
then never created. For example, a new any-source join on an EXCLUDE
mode group that un-blocks a source would not send ALLOW_NEW_SOURCES.
The router keeps its stale state until the next general query.

The commit message's do_exit() and leave/close rationale does not seem
to apply to a setsockopt add. Also, "no source addition failed" in the
test notes seems to cover ip6_mc_add1_src() but not these records.

Could the add paths pass gfp to sf_setstate() unchanged?

[ ... ]

> @@ -2811,7 +2822,7 @@ void ipv6_mc_unmap(struct inet6_dev *idev)
>  
>  	mutex_lock(&idev->mc_lock);
>  	for_each_mc_mclock(idev, i)
> -		igmp6_group_dropped(i);
> +		igmp6_group_dropped(i, GFP_KERNEL);
>  	mutex_unlock(&idev->mc_lock);
>  }
>  

[Severity: High]
Are deleted group records of socket-joined groups still created
uncharged when the device goes down?

ipv6_mc_down() and ipv6_mc_unmap() pass GFP_KERNEL here, so
igmp6_group_dropped() reaches mld_add_delrec() with GFP_KERNEL. It
allocates an uncharged ifmcaddr6 on idev->mc_tomb for every group on
idev->mc_list, including the groups that sockets joined and that
mca_alloc() now charges. IPv4 behaves the same way: ip_mc_down() and
ip_mc_unmap() call igmp_group_dropped(), which hardcodes
__igmp_group_dropped(im, GFP_KERNEL), so igmpv3_add_delrec() puts an
uncharged ip_mc_list on in_dev->mc_tomb.

After that, ip_mc_down() clears mr_ifc_count and deletes mr_ifc_timer,
and ipv6_mc_down() calls mld_ifc_stop_work(), but neither frees the
tomb list. ip_mc_up() and ipv6_mc_up() only remove tombs that match a
group still on mc_list. Inside an unprivileged user and network
namespace, a task can:

  bring a dummy device up
  join N groups from a socket       <- charged group records
  bring the device down             <- N uncharged tombs
  close the socket                  <- charged records are freed
  bring the device up and down again before the ifc timer or work has
  counted the tombs' crcount down to zero

The uncharged tombs then stay on mc_tomb until the device is destroyed,
while the cgroup's usage drops back to almost nothing. Repeating this,
or using more devices, grows slab outside memory.max. That is the
kind of growth this patch sets out to charge.

These tombs were uncharged before this patch as well, and the commit
message says that link events keep their current flags. But these
records are copies of groups that sockets created and that are now
charged. Is this gap intended? Should these tombs be charged like the
group they copy, or should the down path release them once no report
can be sent for them anymore?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213144523.2577371-1-x-professor%40outlook.com


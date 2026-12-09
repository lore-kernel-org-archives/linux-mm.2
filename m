Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41657606A680
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQC761yc
Received: by kanga.kvack.org (Postfix)
	id 19E4F6B05B6; Wed,  9 Dec 2026 03:48:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1768D6B05B7; Wed,  9 Dec 2026 03:48:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 064036B05B8; Wed,  9 Dec 2026 03:48:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 83BC66B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:48:20 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 161F8402BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:48:20 +0000 (UTC)
X-FDA: 85523817960.28.9DD3370
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 50E2E160006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:48:18 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TQC761yc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796806098;
	b=WcH/tTn4MCr0uG0GUuoU1xDwzLoVSuLzqSc/+PzdVlgpgFM/3Pq2F2OcP2lGk91AEUKJ9n
	vDcffmluc18Jgxivo1jRbzkwARjRh64AOsi35TcgAsqpz4KJ9Qnm+bTxvqXBfnO3stq2qd
	H/2tNdbav4Z/ZVV0ylMzNk1uxX6JTts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796806098;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gy40uAtzJU1Iz7Ekhq4yvpCG9Gtyo5dVDr7pU0Al6rw=;
	b=xaW4BnLMTFzthIZryvRfRJPXuEuPXM+6d4GzaiDCMb1QfbSu+jfV/A267kX6USvvF0+zLv
	T1RDClG/mc9JWrvy5s3PU6wLOnORlWI0k34Funvw5j9MNJQvsAGY9dNEwH66YNLakWznvS
	4H0Q5haMy94pMox9ikYGPJg4FrbO3o4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TQC761yc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50AEC45335;
	Wed,  9 Dec 2026 08:48:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3C41F00936;
	Wed,  9 Dec 2026 08:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806097;
	bh=Gy40uAtzJU1Iz7Ekhq4yvpCG9Gtyo5dVDr7pU0Al6rw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TQC761ycS2DAEpYAsaN/yxELYHvHcZcSyn8XSBasGsYh8qN1Tw8NMutNb0LCT9Ff5
	 OVsQt44kcdflDA45ei1NAs4ZmHxW3HuVHVvIWyYOmyFYoU40WuGVIYQSYXp5E8QGr5
	 pAkpwfK842RDY2yYapPbfyEkrB4CgkdEguYjfJ/EkiakYeXgz0hH+Qx0/OC8570qse
	 E8BqOe4qIELv5ylRAXGA2ZZW7om3trqQCZU6Ok2a5OCPmtvpmGLyIUAnGG0zPB2udY
	 BMmxuaenQ3wPeDHMEKsLGekt9qLNMvn5LHnelgMpFOHdCv0CNvYHgpYqwyzlSrVJYI
	 wI7d4t04BJZUg==
Subject: Re: [PATCH net-next v2 3/3] net: multicast: account device records
 created by sockets to memcg
From: netdev-bot+sashiko@kernel.org
To: x-professor@outlook.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, 18983559317@163.com, hannes@cmpxchg.org,
 mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
 muchun.song@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 08:48:15 +0000
Message-ID: <179680609564.3148.8420190863626750271@kernel.org>
In-Reply-To: <20261205081925.2230129-1-x-professor@outlook.com>
References: <20261205081925.2230129-1-x-professor@outlook.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 50E2E160006
X-Stat-Signature: cr46rmghwjpaza4ut95pqxifuc1yhcro
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	TVD_PH_BODY_ACCOUNTS_PRE autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796806098-684043
X-HE-Meta: U2FsdGVkX181Og96TcsexAioV6MUyWhJKNeW+brAhTKqfYTkR+AR1POkBqsz6hdKx0IsV/T2vMvHz3g0cXYAF2N7bHOMOsjPGYfwo5r5NrVjj4SbpPXFqBxTKwn1fQ7I/V7zjtX14jqTLFBaxuQY06LbgHs4lNWeHHtDOXwjkR17YYaWF7LytEgnQfHyjlSHSlIQpjQNJGppooRQftTVfxZ2bVWS9ZbMqMfBHsd6sL+oPboqHUGp8bQRt+r0VK8CrZdja9ck2EUT9y2paIZ51eBPqUIcQsc0qUrn16qXNxZzCRevL4rnHikZDXjP5hXDFf6VdiEGWj1bErofIcm33NVG1j8Yglzt0bI7F82DDLgAEJfl3pRgVqDAumaDFpSH6S7NUUWxtpXt4Rstr+nuO0ueBtFzxngI3zotoYgv1+dAl71cMXmp+SE+tYfvxwsE/jZLaV+E/bybtsqaV11qS01O5oofuMqen3pftNqDr2XQBPrmNpQl8oqExMx4iwatZP24NCYbkJyyeFHlpOZpcxwEYRVrs80GitRNGpUyYHFtZo2dn249aBLGRdvN5yaN6BeBHO3H2N8iosAp9gofgYU3J9BZuNgl3fA+73lp6WjD4C/gI2lff09PKD1GWwNHnnhQr3QenVpOLEtzLurm/Lg5ntyqgiaFtwRHIAO9KReuha/kCuElzttKI+hLh3sgUxM0V93BGly0FkLEzms7f4Mc6kMUsSqvxIiNbYZ8ZTylNOutltixbXkekYOA9jO8rswMTyivXwmMph6pMx3d0U4gFVEos5aR2dtpT5t7d4iHU4HpcZp0dWBFeNvFxkCI9wKozfGqskNV5mbmBzyCs8whbRNPPLh62YPeKZ90u9keirErYiH43lDPr/t1965tohFf/1mMZkeMJr2Xvm190LeuWtYsHsBSP8EgpkiLfbHicevtlw3Jcou8e0mHGgWqgmU7lzjaDc4iskAGn9b
 kNOfzYij
 Ptvtm0OvgJncnWfzT7taMe7Wt8Pfd2WWpI+Rn/dwt2rYdnxPdnfMKZId8RlSolRhAvbqUAQPKtAUxm1yZ41RoJiTcUGkxe6oCkP7Fpf3DEsphKLUfNsgyTW/XUIppok6xEeHMf8C2VSZtgP0M9jfKhaFmB4HeI+oO9j8JrS3scufocWvQI9mPSWYF4dAR62l9dd/vkTiaZj5fDnTQigOnKAelDsOCSYuIpN5qLL1Ya2luh41PFXBXKevPa81KFpQB6hCdLAY/bvu6WF7VuunkIuQmyym+m4TQ9vPi2lgt9xd+XwD/jVgRipp5kxsrrEAbGpuzhEJs6n8/1fECU3jRbfm0+YMmDMlrlle624jcGOA7l77d72PRWGl8Lqua7/iqsGuh5Dy8dkm1Dbr5KFhhsSj197IvuIC0osy4ZPI0HTjzFyIXLRVgUcNhwAryTWC0vCVjwlf+B54QvVpYKfiZ4BlsCBYyhP/sucxpt1j2KItireBZqGpbe/7rIWgLARV6PnyePX5dv/Kn5Vv/5rKYPvNE9HRC3J/ePiZX16BGqlf28ssl8u4emDdLPB2VRw/nGyCU04BW8CBD/BvKjHnj3cNqbk4YUaOSe/fEJKsV5dVBB+vNSKk0k+lPegvuaohy9QchJr8iEPp+AHYIy714hhOSKcN/+dR1mZi2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] IPv4 source-filter entries (ip_mc_add1_src()) and deleted-
  source records (ip_mc_del1_src(), sf_setstate()) are now allocated…
- [Low] The commit message says that on IPv6 "address configuration,
  ndisc, the bridge and link events keep GFP_KERNEL", and it describes…
- [Low] Socket leave and close now allocate the IGMPv3/MLDv2 deleted-
  group records, and the IPv6 deleted-source records, with…

--

net: multicast: account device records created by sockets to memcg

This patch charges IPv4 and IPv6 multicast device records to the memory
cgroup when socket operations create them. That covers group records,
source entries, and deleted group and source records.
____ip_mc_inc_group() now returns an error, so an IPv4 join fails with
ENOBUFS when the group record cannot be allocated. The IPv6 helpers now
take gfp flags from their callers.

> diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
> index 1ed7192e7cd6f..eb48c940397a3 100644
> --- a/net/ipv4/igmp.c
> +++ b/net/ipv4/igmp.c

[ ... ]

> @@ -2162,7 +2163,7 @@ static int ip_mc_add1_src(struct ip_mc_list *pmc, int sfmode,
>  		psf_prev = psf;
>  	}
>  	if (!psf) {
> -		psf = kzalloc_obj(*psf, GFP_ATOMIC);
> +		psf = kzalloc_obj(*psf, GFP_ATOMIC | __GFP_ACCOUNT);

[Severity: Medium]
GFP_ATOMIC includes __GFP_HIGH. Because of that, try_charge_memcg() never
fails this charge at the limit. It jumps to force: instead:

mm/memcontrol.c:try_charge_memcg() {
    ...
	if (!(gfp_mask & (__GFP_NOFAIL | __GFP_HIGH))) {
		ret = -ENOMEM;
		goto out;
	}
force:
    ...
	page_counter_charge(&memcg->memory, nr_pages);
    ...
}

On this path, the only allocation that is checked against the limit is the
socket filter list. It comes from sock_kmalloc(..., GFP_KERNEL_ACCOUNT) in
ip_mc_msfilter() or ip_mc_source() and costs about 4 bytes per source.
Each source then forces a charge for one struct ip_sf_list from kmalloc-64
plus the objcg pointer, about 72 bytes:

ip_mc_msfilter()
  sock_kmalloc(struct_size(newpsl, sl_addr, numsrc), GFP_KERNEL_ACCOUNT)
  ip_mc_add_src()
    spin_lock_bh(&pmc->lock)
    ip_mc_add1_src()  (once per source)
      kzalloc_obj(*psf, GFP_ATOMIC | __GFP_ACCOUNT)

In a user and network namespace, the owner can raise
net.ipv4.igmp_max_msf and optmem_max. A single IP_MSFILTER call can then
push memory.current above memory.max by a multiple of the remaining
headroom. The excess stays while the socket is held.

The commit message says the forced charges can leave memory.current above
memory.max "for a while". Since this overshoot isn't bounded by a
constant, does the bypass stay open for IPv4 source filters, only at a
smaller scale?

ip_mc_add_src() already rolls back when ip_mc_add1_src() returns -ENOBUFS.
Would GFP_NOWAIT | __GFP_ACCOUNT here, which has no __GFP_HIGH, enforce the
limit? Preallocating with GFP_KERNEL_ACCOUNT outside pmc->lock is another
option. The same question applies to the dpsf allocations in
ip_mc_del1_src() and sf_setstate().

>  		if (!psf)
>  			return -ENOBUFS;
>  		psf->sf_inaddr = *psfsrc;

[ ... ]

> @@ -2392,13 +2394,17 @@ static int __ip_mc_join_group(struct sock *sk, struct ip_mreqn *imr,
>  	if (!iml)
>  		goto done;
>  
> +	err = ____ip_mc_inc_group(in_dev, addr, mode, GFP_KERNEL_ACCOUNT);
> +	if (err) {
> +		sock_kfree_s(sk, iml, sizeof(*iml));
> +		goto done;
> +	}
> +

[Severity: Low]
Kernel-internal callers of ip_mc_join_group() reach this path too, not only
user sockets. Is the commit message accurate when it says "address
configuration, ndisc, the bridge and link events keep GFP_KERNEL"?

With this change, IFA_F_MCAUTOJOIN address configuration on IPv4 goes
through here:

inet_rtm_newaddr()
  ip_mc_autojoin_config()
    ip_mc_join_group()
      __ip_mc_join_group()
        ____ip_mc_inc_group(..., GFP_KERNEL_ACCOUNT)

On IPv6 it goes:

ipv6_mc_config()
  ipv6_sock_mc_join()
    __ipv6_sock_mc_join()
      __ipv6_dev_mc_inc(..., GFP_KERNEL_ACCOUNT)

Other in-kernel users are:

- vxlan_igmp_join() and vxlan_igmp_leave()
- join_mcast_group() in net/netfilter/ipvs/ip_vs_sync.c
- enable_mcast() in net/tipc/udp_media.c

Their group records and deleted records are now charged to the task that
configures the address, device, sync daemon or bearer.

On IPv4 these callers can also get the new -ENOBUFS from
____ip_mc_inc_group(). Before, the allocation failure was ignored and the
join returned 0. Under a memcg limit, these can now fail:

- inet_rtm_newaddr() with IFA_F_MCAUTOJOIN ("ipv4: Multicast auto join
  failed")
- vxlan_open()
- starting the IPVS sync thread
- enabling a TIPC bearer

The behaviour itself seems reasonable. Could the commit message mention
these callers and the new failure mode?

>  	memcpy(&iml->multi, imr, sizeof(*imr));
>  	iml->next_rcu = inet->mc_list;
>  	iml->sflist = NULL;
>  	iml->sfmode = mode;
>  	rcu_assign_pointer(inet->mc_list, iml);
> -	____ip_mc_inc_group(in_dev, addr, mode, GFP_KERNEL);
> -	err = 0;
>  done:
>  	return err;
>  }
> @@ -2477,7 +2483,7 @@ int ip_mc_leave_group(struct sock *sk, struct ip_mreqn *imr)
>  		*imlp = iml->next_rcu;
>  
>  		if (in_dev)
> -			ip_mc_dec_group(in_dev, group);
> +			__ip_mc_dec_group(in_dev, group, GFP_KERNEL_ACCOUNT);
>  
>  		/* decrease mem now to avoid the memleak warning */
>  		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);
> @@ -2923,7 +2929,9 @@ void ip_mc_drop_socket(struct sock *sk)
>  		in_dev = inetdev_by_index(net, iml->multi.imr_ifindex);
>  		(void) ip_mc_leave_src(sk, iml, in_dev);
>  		if (in_dev)
> -			ip_mc_dec_group(in_dev, iml->multi.imr_multiaddr.s_addr);
> +			__ip_mc_dec_group(in_dev,
> +					  iml->multi.imr_multiaddr.s_addr,
> +					  GFP_KERNEL_ACCOUNT);

[Severity: Low]
Can this charge fail when a socket is closed at task exit, so that the
IGMPv3 leave report is never sent?

GFP_KERNEL_ACCOUNT has neither __GFP_HIGH nor __GFP_NOFAIL. Once a dying
task has passed OOM, try_charge_memcg() returns -ENOMEM for it:

	if (passed_oom && task_is_dying())
		goto nomem;

task_is_dying() covers PF_EXITING and fatal_signal_pending(). An OOM
victim with MMF_OOM_SKIP also fails the charge. In either case:

ip_mc_drop_socket()
  __ip_mc_dec_group(..., GFP_KERNEL_ACCOUNT)
    __igmp_group_dropped()
      igmpv3_add_delrec()
        pmc = kzalloc_obj(*pmc, gfp);
        if (!pmc)
            return;

IPv6 behaves the same way in two places:

- __ipv6_sock_mc_drop()->__ipv6_dev_mc_dec()->igmp6_group_dropped()->
  igmp6_leave_group()->mld_add_delrec()
- ip6_mc_leave_src()->ip6_mc_del1_src() and sf_setstate(), for the
  source tomb records

Without the deleted record, no state change report is queued. Routers and
snooping switches then keep forwarding the group until the membership
timeout.

Two cases would hit this. One is sockets closed in task_work during
do_exit() of a task whose memcg is held at its limit by unreclaimable
memory. The other is an IP_DROP_MEMBERSHIP caller that is picked as the
OOM victim.

Before this patch these were small, uncharged GFP_KERNEL allocations that
in practice did not fail. The commit message says a deleted record that
cannot be charged is not created "as already happens when its allocation
fails". Isn't that path much easier to reach on the leave and close path
now? Is this trade-off intended there, and could the commit message say
so more directly?

>  		/* decrease mem now to avoid the memleak warning */
>  		atomic_sub(sizeof(*iml), &sk->sk_omem_alloc);
>  		kfree_rcu(iml, rcu);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205081856.2229881-1-x-professor%40outlook.com


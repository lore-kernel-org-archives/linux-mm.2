Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4353606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 12:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgmoDx4m
Received: by kanga.kvack.org (Postfix)
	id 24B856B05B4; Wed, 16 Dec 2026 07:48:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D6556B05B5; Wed, 16 Dec 2026 07:48:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 112D56B05B6; Wed, 16 Dec 2026 07:48:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DFA126B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:48:00 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 743421A06C4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:48:00 +0000 (UTC)
X-FDA: 85549823520.24.0A71284
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id C6226C0002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:47:58 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UgmoDx4m;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797425278;
	b=kdjAYa9eTuATXA7B/yerN5bpbzjNQgGJOlGXglXo3Kadm+xZsKZEDg/SPs57KHQhZNY3R2
	Hd/1BmYXWcVUr9AlNw17nt34z2vVS1A82G1c/sl+w+/KahmLp480Bn637h0rqcv1oUWz8d
	98/2fF7DfNkDgLbi6dQ1DNfZ4HslUEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797425278;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z+TkDMbg0TO/LSK25JZCMJ7evWjc7XHwMXWuQV1nP0A=;
	b=AN118khpkkAGt44ZCaE2L3+djCtt1T1Xv6trpdMv7dz6IeafFm5zXGweqLbnPxU129EuMO
	EEsyiMpM48pFGFkbY9L/feAua0Z/ubVtdeeJZrRkMlro9NYOOgvoAhFi9+37PbOEt1M4Bh
	e6bT+dMyZJ/qSGwOuzhvu9BCJaRCha8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UgmoDx4m;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC08760CB6;
	Wed, 16 Dec 2026 12:47:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EBAA1F00936;
	Wed, 16 Dec 2026 12:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425277;
	bh=Z+TkDMbg0TO/LSK25JZCMJ7evWjc7XHwMXWuQV1nP0A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UgmoDx4mwZkVIaKx0iN9uPF1bVb7LZsb45idmpfpiiVIsDfB9JYmoWSvsPS0dj3md
	 3xpd4C5kgkpGko66Cm8XQsOPBTLZIX0UcPK315oygZmnfWYUVqwDtsx0ihkrLycNu/
	 qBSJ+MgoFwMKixCZkHxPYXn5UmFB2zTBePimE8UVYvn/DQnH9Hko+7InnddRI9oPxn
	 CTQyyRWCCBTQsUCUG9X29CWBRtupVw6oCTe5DUPHwNIcg9XOF67If77UO7QSFwgDPT
	 7BYrd0CbRnRU8CCG7axo7Ea8Loa4a9Oybik2cmSpx6oI5rkZLsfo3PoWSlbih4zKwC
	 8Jl/GlFa83oIQ==
Subject: Re: [PATCH net-next v3 1/3] net: multicast: keep source filter state
 when adding a source fails
From: netdev-bot+sashiko@kernel.org
To: x-professor@outlook.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, hannes@cmpxchg.org, mhocko@kernel.org,
 roman.gushchin@linux.dev, shakeel.butt@linux.dev, muchun.song@linux.dev,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 12:47:56 +0000
Message-ID: <179742527614.3136.10201175267494311712@kernel.org>
In-Reply-To: <20261213144523.2577371-2-x-professor@outlook.com>
References: <20261213144523.2577371-2-x-professor@outlook.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: awtjqdb18ey6rm99bbn5j9ze6zkxyooy
X-Rspamd-Queue-Id: C6226C0002
X-HE-Tag: 1797425278-162631
X-HE-Meta: U2FsdGVkX1+xr9MQ7dbAnH+48BkIe0MyA08nkL5o/B1sSn9uPJa/q8JGxjKYjcgrFU5oj1Ypx6knmvALCs/IC/cUDf2Y6bFwAQ9Fq2g47p2IvV72wEYE7NUFfkcK9oVq2AHO1T019P7oU96elUETVlVn/mgcyxQZV0jQzbMtgZzZRYknZqMSiYmzF+9RGlT63vs4w83FWq0zavG9NRU6S9cr5PjOZHNJNFEylr9cZi++G49yI4/3bmPL2KFvCJFdKEzj7LoX7wm4y0CvH4UtlVm/WhmsoNdL2JKHaPFM4MT9IvNWohITk2Mc2+Y0Dc6ibu+9v/HnAVS2ZngnuzZDh0Vr7XYSx+hvWxvY156BKikAhTy03qI/RwN92CdaLjpT+Gtsb1HvlF2eLZOLVXOdi1MvCVy/wdJ1hujKjjqJGPTh/NTPWU3lQ5rCkBoMaHCMfUeIjlEbhGWkP8OP+gU96LWVHKs3ljtYZkme7+aaNW4aBWS6TCNZulnnFUTTPYoQVh16yznupNRUBhqthiqQ6guIvIDvU254+dGH5xz7K9qb0uYqPOdiSeuSngWoe/OfpbM4KjSjS+qRWNSWyVP/CoWwS/G7EJDOc0DkaEMQnuXJYXszC+yxvej1feFzPOKEiLznzI3OIZKqQt77nxdOmcJCwf9PKbgpnuhGtSsOPOLKB4Y7AvAbNLrUD5hoXwweX0RJ0eLwS4kwgRPkNm7PUqSonSKVOIYkFkOdzMnvku97X8WAjwtr0D4SDDjnIK+JKqDf0w81cQlScO7pOMwjbIC/QMR6L2ynD1eJV3mQ5UBFJfIoDTDeXyEPBUAZ6HtR1v4edZXpY3xbcgwRY2tpb1HAp3GjyBXBpSEwpWOB/taSq6CivKP/RDW6ifRHeXMT0BonVmg7btvstu7O3jhZu17fooNvQKWTnQ0HyAdna4DQhpcQhrIdJuDTd7Pjquw/5BNjgLvsiPG11tLfg8a
 35m5orOs
 g882OtJg699VaSb3Dw41OezRBLSFM8ehGpVi2xibFdpBQ0HH1X124HfQv77uVvYnnnP2Ikk/sAsMsN9DBtEbtISFgLen1QQrAMxP0qftypLxtt759O8h/VHblTtuoByEUpqiA/rkmsGzQkNN3NYH+TVUn8LmautrtfiqwwS21ZUS32iL2rwtgeHrutCb+KpyCXDW5+uCNTa4vbptCPaMKNHF2NqqsUg1G1vpbAGxyPyi1BIKh2oj0JxPyZgfvxR7A1ytFnZsbFA89R8DYAy4b+Y5fQBGP9d8hE+aICKqAVck7usCPLdyO+Mchl+wKSaiAkAeseIZOpIUjMkoQvVfswkusboJ5q6TobQznrzhFLwBrtsLWk7CmGGD4zRAntgzBhCuY5DDOz4sswjohkitFAsY3tMDANUBZ2qjsu/ZlSiG22WsDbGuclAxXrcNlbhFNL7W++hW0ySU1akFO/zwJY3kTv+U7oMfPzLJKqrvDFAsrnp6H5uZmrQh/tAOor0zC8UcqqQK+7V23Qx8zx4O58YH4ZS7BVqueOglwQi3/B33Rrw/8kc0PnE/oI62E7I/PcfpPw8hdFkw3BH9RngsV2stsAE10uzMbSegqftJ2idYIg+B2XMa7dLIQzBkPoqU/lI+pk4CHfiiZ3ENGXAHEDsbKj/jZhUZVfprJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch fixes a user-visible bug but has no Fixes: tag and no
  Cc: stable.
- [Low] The patch makes -ESRCH from ip_mc_add_src() an expected, non-
  fatal result.

--

net: multicast: keep source filter state when adding a source fails

This patch changes ip_mc_source() and ip6_mc_source() to allocate the
socket source list before changing any state. The mode switch for an empty
filter now happens in the same ip_mc_add_src()/ip6_mc_add_src() call that
adds the first source, and device update errors are returned except for
-ESRCH. If the source cannot be added, the setsockopt() callers also drop
a membership they created in the same call.

> Signed-off-by: Yingjie Wang <x-professor@outlook.com>

[Severity: Low]
Should this have a Fixes: tag and Cc: stable?

The commit message describes a reproducible loss of multicast reception
after a failed MCAST_JOIN_SOURCE_GROUP:

    in a QEMU guest it received 4 of 4 datagrams before the call and 0
    of 4 after it.

The mode switch done before sock_kmalloc() and the ignored return value of
ip_mc_add_src()/ip6_mc_add_src() both go back to the original
implementation. The patch does not depend on the memcg accounting patches
that follow it, so it looks like a backport candidate. The tag block has
only Signed-off-by.

> diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
> index 1af7d6dc5271f..3c414524d53ac 100644
> --- a/net/ipv4/igmp.c
> +++ b/net/ipv4/igmp.c

[ ... ]

> @@ -2629,9 +2621,22 @@ int ip_mc_source(int add, int omode, struct sock *sk, struct
>  	}
>  	newpsl->sl_addr[i - 1] = mreqs->imr_sourceaddr;
>  
> -	/* update the interface list */
> -	ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,
> -		&mreqs->imr_sourceaddr, 1);
> +	/* update the interface list; an empty filter takes the new mode
> +	 * together with its first source
> +	 */
> +	err = ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,
> +			    &mreqs->imr_sourceaddr, pmc->sfmode == omode);
> +	/* -ESRCH: no device entry for the group, update the socket only */
> +	if (err && err != -ESRCH) {

[Severity: Low]
This isn't a bug, but the callees that return -ESRCH still describe that
return as a bug.

In net/ipv4/igmp.c, both ip_mc_add_src() and ip_mc_del_src() have:

    if (!pmc) {
        /* MCA not found?? bug */
        rcu_read_unlock();
        return -ESRCH;
    }

ip_mc_source() now treats -ESRCH from ip_mc_add_src() as an expected case
(the MTU cycle described in the commit message). The new mode switch code
can also reach the same path through ip_mc_del_src().

Could those comments be updated to match the new contract? A later change
that trusts the callee comment and adds a WARN or changes the return code
would break this -ESRCH exception.

ip6_mc_add_src() and ip6_mc_del_src() in net/ipv6/mcast.c don't document
this contract at all, while ip6_mc_source() now relies on it the same way.

> +		sock_kfree_s(sk, newpsl,
> +			     struct_size(newpsl, sl_addr, newpsl->sl_max));
> +		goto done;
> +	}
> +	if (pmc->sfmode != omode) {
> +		ip_mc_del_src(in_dev, &mreqs->imr_multiaddr, pmc->sfmode, 0,
> +			      NULL, 0);
> +		pmc->sfmode = omode;
> +	}

[ ... ]

> diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
> index 03138d1d850d2..da456f006f859 100644
> --- a/net/ipv6/mcast.c
> +++ b/net/ipv6/mcast.c

[ ... ]

> @@ -485,8 +478,21 @@ int ip6_mc_source(int add, int omode, struct sock *sk,
>  	}
>  	newpsl->sl_addr[i - 1] = *source;
>  
> -	/* update the interface list */
> -	ip6_mc_add_src(idev, group, omode, 1, source, 1);
> +	/* update the interface list; an empty filter takes the new mode
> +	 * together with its first source
> +	 */
> +	err = ip6_mc_add_src(idev, group, omode, 1, source,
> +			     pmc->sfmode == omode);
> +	/* -ESRCH: no device entry for the group, update the socket only */
> +	if (err && err != -ESRCH) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213144523.2577371-1-x-professor%40outlook.com


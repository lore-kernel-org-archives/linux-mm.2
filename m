Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C607B606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAFWTWKx
Received: by kanga.kvack.org (Postfix)
	id E96806B05B5; Wed,  9 Dec 2026 03:48:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E46E16B05B6; Wed,  9 Dec 2026 03:48:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D5D636B05B7; Wed,  9 Dec 2026 03:48:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6AC696B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:48:18 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 10491A0356
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:48:18 +0000 (UTC)
X-FDA: 85523817876.13.B8CAF9B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6CD331C0010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:48:16 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HAFWTWKx;
	spf=pass (imf21.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796806096;
	b=5oNa3rvoM7sODsp6JLnNcsbL/kkub+h2Gvs92NHqfLyRlNmCQi7CZLU5fQQoKU5caeLgfn
	ykTIqh2mGMxLAu4e8r9cJLmM09tbH22LChzh7gmPQsxPeTv+MRJUGyzv6/OJP1ff8+7oM4
	TTM+8CE3qno6qvQFnBKhiiW+rOMSC5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796806096;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nm/axZ43SBs7+Be2SnR8xP66WNMSuRrkqFGlwoahWNQ=;
	b=lkMHzEWNEiT0xG9iC5n87BKUM7J2tpoNzOIgAUpm+n/Alnt1LuUr80z021hta0jqKJOoOf
	oJD/NjNose+yBfHTsCiKPqH3DSHr5n7YVKErYaznNk6/QF5lOOg0D7cQFOTfGw9ehK27R8
	bwv/aVPKt910ZkOoy8L9you/VGEe3BU=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HAFWTWKx;
	spf=pass (imf21.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB4A561267;
	Wed,  9 Dec 2026 08:48:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E881F00A04;
	Wed,  9 Dec 2026 08:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806095;
	bh=Nm/axZ43SBs7+Be2SnR8xP66WNMSuRrkqFGlwoahWNQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HAFWTWKx+BxFS0kXVdg+4BIzF/UrAwDpnLeSkukimW09pDQLw54IXzLIXSD8qY7Pp
	 azjEyEK7TK16mui/wM5ELjlZeB8JDTfpqi1MZp4X9nu3uMY4X4TNhd8oBQGUsUoVTm
	 Lng9cWbjOIIC1auTb9GfaHeKnuNCNVtWn5g2lOmO4rROQOxWVXmPypBZmz5b9jft7N
	 pjCCEjDMudWKt2ccv89nu4lN7hACklWubw2ekPvrHdXhA9IknsRBSkX6IeUEb+846h
	 7SjbtRVu0oyE+XFawCSmr2Qw1+Xkf7I66qW81AGqbyuJLTbv+fpdiLKoliVrGwqBQI
	 Xqkyxs7yKW9Zw==
Subject: Re: [PATCH net-next v2 1/3] net: multicast: keep source filter state
 when adding a source fails
From: netdev-bot+sashiko@kernel.org
To: x-professor@outlook.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, 18983559317@163.com, hannes@cmpxchg.org,
 mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
 muchun.song@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 08:48:14 +0000
Message-ID: <179680609401.3148.10932054759232148245@kernel.org>
In-Reply-To: <20261205081907.2229988-1-x-professor@outlook.com>
References: <20261205081907.2229988-1-x-professor@outlook.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: 9b454qes13tto439y9t6prex7d9ptfwf
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6CD331C0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796806096-380489
X-HE-Meta: U2FsdGVkX1+1Hm0OycPoBXVVuUgMaQYukHHmKytrUwLJRGQDd/oNZmvNQuPp/ABMZNlcYsYYQ/1V0qLl+vyBrpM6J749eY/R68D3+/NRTmWXXSLPftxwgfkGVCPLtXGCf8aSCOsQnbFXDz/wV22Fp+Vi0jRXVkZxWzRWOqKXEMbcQcsYtqxIUunHGzvsBmrOBFl5x3Tkuwl8pmxjm7gwmhdnjzCFNpZbEn1zBipIKCTAr3IWAFQLYjUJ//zEiJmJ9KFNFZJJrqwmvkJjH6hAoMXWCe3VetbVjAudP4daJkefsdRLcMwB2ZgpAF2c4QfvF8SG5Q/sGxXNxDZzN5hAlFewCPyUXkNKfEB70+KHHsBmHR5VkgLkT5AAUhKqC5Nayx3eQQHQxj91rhKqaJWgfzmcQ2DBb640YD4cLB8cnV4CcUVPPJSHP+H6uDzBNrm2d6QAyQN/LSm/WVzk964BH2i2xcwQTbrOvFrCPEhcDOtHD7/uelsDTy8oCu4bkhi0439zp4NbnL+ULq3OT0aOf8DYvZuDW/L7S5sC6BMCmeK/BnbnxHyUZYrc4QMjG4aQhEWgmj3jvky7BQ84dNqUcs/GG/U2mUWKUj9z/5GBCjMMugFbWqWNg9r7kaZP7THWeNmqS5nUG14xZh4sO+W5zuEUjbburbe0+EGH7/Sx2GL+ZCUfC5aEuqC3cu5VbQs1eat/t1Bziehoq6X6FC5azHb2vM11Voi3DY8dmcxE5rm/vJLqoFI7SGq3eKJneVWxIDUH5ySfZsXvPdwcPws5DxvVLrh/Az/DcIm9aEY4l+vtUs4oVjoQrYitSH1VJebkCnsOtzDGMB2NK187rbRflYWcW9BUEaw2QJAOje8UV4r4wk57uwNU16cOFaTvvNrordKMWY1fUR2DFS8ZHp/jPUdK1uuRpChEqZ4TxBmOAhnbqCOR2uFRUJo1HnLNQYnF/su1ONaGlmb4DAyh3ul
 67TMACS0
 y03Qckrs4GtPdiPp+yzKuY8dWyJNvik/DkgFmJSyBPoSfkn7/jBk/o3Aumwie8UHXjbw4TEGEZkWC2FoI18P2UYhxANx22EtIYaCxtzdaikDZp0gpTRc1w0W0yFbbxGWfPOwgLkqqry565v22J+ZOVoV8EBve6erDclqvo+iLOrXLS3rQZRjhAddSZ8fMbh0EjhcpZKax3mpvmiB77Q17ZpR5c4SNxCcp7yrCN29Vf4ij/NjPOtSAaMaSCQmHCcFmkeBmpuemg/lcHKtdOTKfZ5PNcjy6sGCoNgQiUnV7isutPavdjdHs+B/bvBNBtSZCbiIKrCeu/QpXBt1TUcK/pRvw9RE4I/AaG2AAWiS+k5S5k+Xje7mqgB/AohAS74/M2s1CNFb9VHMoggRFiJTyok++z38A93C/or2YUQIdyY/IJc2DH4sisvCDS1ZF03MzTwrhAaJPE5l82Razt432MIhQylv2UhhI2z2AkRcKvrCGaFqIVCRQKDuyV0rAZHf6dQnXnhRSsrGxZs2tOSmD47cbzhpV0BvQxJeC4iWmaVQTBsJApmlBg70T/7ZRx3guKs4Bg9nootlkkXDUFQ4vV8OFBqlMpFZrncs4x2OXWW0K1cOnVx3dHCmvgqguFUifrfqzwhhedHr6r30gDNZsoG3KTjJUHKaXdrB1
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

- [Low] The commit fixes a bug that users can see but has no Fixes: tag
  (and no stable Cc).

Pre-existing issues:
- [High] When gsr_interface is 0, ip6_mc_source() (net/ipv6/mcast.c) can
  work on two different devices.

--

net: multicast: keep source filter state when adding a source fails

This commit reorders ip_mc_source() and ip6_mc_source() so that the
socket source list is allocated before any state changes. The new filter
mode reference is taken in the same ip_mc_add_src()/ip6_mc_add_src() call
that adds the first source, and device update errors other than -ESRCH
are now returned. The setsockopt() callers also drop a membership they
just created if adding the source fails.

> The device side of this was found with slab fault injection while
> testing the next patches.
>
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>

[Severity: Low]
Should this have a Fixes: tag? The user-visible bug is that an
any-source membership can be left in INCLUDE {} and stop receiving the
group.

It comes from the empty-filter mode switch in ip_mc_source(), which runs
before sock_kmalloc():

	} else if (pmc->sfmode != omode) {
		/* allow mode switches for empty-set filters */
		ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 0, NULL, 0);
		ip_mc_del_src(in_dev, &mreqs->imr_multiaddr, pmc->sfmode, 0,
			NULL, 0);
		pmc->sfmode = omode;

That code goes back to the initial git import. The IPv6 copy in
ip6_mc_source() is just as old. A tag like this would let stable and the
backport tooling pick the fix up:

  Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

The following patches in the series make these allocations memcg
charged, so these failures will become more likely.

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
> +		sock_kfree_s(sk, newpsl,
> +			     struct_size(newpsl, sl_addr, newpsl->sl_max));
> +		goto done;
> +	}
> +	if (pmc->sfmode != omode) {
> +		ip6_mc_del_src(idev, group, pmc->sfmode, 0, NULL, 0);
> +		pmc->sfmode = omode;
> +	}

[Severity: High]
This isn't a bug introduced by this patch, but when gsr_interface is 0,
is idev guaranteed to be the device that holds pmc?

In ip6_mc_source(), idev comes from a route lookup on the group:

	idev = ip6_mc_find_idev(net, group, pgsr->gsr_interface);

That goes through ip6_mc_find_idev()->ip6_mc_find_dev()->rt6_lookup()
when ifindex is 0. The membership loop, however, skips the ifindex check
in that case:

	for_each_pmc_socklock(inet6, sk, pmc) {
		if (pgsr->gsr_interface && pmc->ifindex != pgsr->gsr_interface)
			continue;
		if (ipv6_addr_equal(&pmc->addr, group))
			break;
	}

So pmc can be the socket's membership on device A while idev is device B.

If B has no entry for the group, ip6_mc_add_src() returns -ESRCH. The new
code accepts that, but it still switches pmc->sfmode and installs newpsl.
Device A keeps this socket's old EXCLUDE reference and never gets the
source.

On leave, __ipv6_sock_mc_drop()->ip6_mc_leave_src() runs against A with
the new mode:

	err = ip6_mc_del_src(idev, &iml->addr, iml->sfmode,
			     psl->sl_count, psl->sl_addr, 0);

Wouldn't that either return -EINVAL from the !pmc->mca_sfcount[sfmode]
check and leak A's EXCLUDE count, or decrement another socket's INCLUDE
count on A?

If another socket already created an entry for the group on B, then both
ip6_mc_add_src() and ip6_mc_del_src() succeed on B.

For example, take an any-source membership on A and call
MCAST_JOIN_SOURCE_GROUP with gsr_interface 0. The join returns
-EADDRINUSE, so drop_group stays false, and then this runs:

	ip6_mc_add_src(B, group, MCAST_INCLUDE, 1, source, 0);
	ip6_mc_del_src(B, group, MCAST_EXCLUDE, 0, NULL, 0);

That removes the other socket's EXCLUDE reference and moves B to
INCLUDE {S}. MCAST_BLOCK_SOURCE with gsr_interface 0 likewise adds an
EXCLUDE count for S on B.

ipv6_chk_mcast_addr() uses these device-level counts to decide local
delivery:

	rv = READ_ONCE(psf->sf_count[MCAST_INCLUDE]) ||
		READ_ONCE(psf->sf_count[MCAST_EXCLUDE]) !=
		READ_ONCE(mc->mca_sfcount[MCAST_EXCLUDE]);

Could an unprivileged socket use this to make another user's socket on B
stop receiving the group, or the source S? The later leave goes to A, so
nothing seems to undo the changes on B.

IPv4 doesn't appear to be affected. ip_mc_find_dev() writes the resolved
ifindex back into imr, and ip_mc_source() matches pmc against it.

The commit message describes the -ESRCH case like this:

  "Return an error from the device update except -ESRCH, which means that
  the device has no entry for the group.  That happens for example when an
  IPv6 request with gsr_interface 0 resolves to a different device than
  the membership's, and such calls have always succeeded."

In that case the membership's own device does have an entry. Is it
intended that pmc->sfmode is switched on this path without moving the
reference on the membership's device?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205081856.2229881-1-x-professor%40outlook.com


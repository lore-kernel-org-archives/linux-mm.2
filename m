Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AD1F606A334
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 21:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=exY55awi
Received: by kanga.kvack.org (Postfix)
	id 65F426B00EF; Sat, 19 Dec 2026 16:06:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60FDB6B05B0; Sat, 19 Dec 2026 16:06:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FEDB6B05B1; Sat, 19 Dec 2026 16:06:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2B3BC6B00EF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:06:41 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 84D441C49C0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:06:40 +0000 (UTC)
X-FDA: 85561966560.23.03CB5AF
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by imf02.hostedemail.com (Postfix) with ESMTP id CA9F180003
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:06:38 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=exY55awi;
	spf=pass (imf02.hostedemail.com: domain of 33fEmawcKCLwyknngodiqqing.eqonkpwz-oomxcem.qti@flex--willemb.bounces.google.com designates 209.85.222.200 as permitted sender) smtp.mailfrom=33fEmawcKCLwyknngodiqqing.eqonkpwz-oomxcem.qti@flex--willemb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797714398;
	b=edZmHvH2MEgna+fXHShsE7GcjxXUWOsCNrSROwTwkFOByn/+ix2Luz2Hl6mdTEXbcGDr+4
	kSyuCtryY9uSKxhyXWSIoYpKaCX7AedkUQdoYJZqfimlYGRO5Yo05pGxqu2N8aabHCYDGY
	/reZGOPH9dWO3H8pL+70kZaNHBITaG0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797714398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rqzwwu7+nRIFZbqJoCGjBisd11QAkehcNhUfezffYuk=;
	b=Nf4Sp/8lqNmM756DNPou2ktGjnmTjS3Xlr8y8590Wkox/TtF5XD6oJCXMC/SNYjl5LeXsN
	opbS4n3KtNCBrbBK2L5sfn4r1p1xWueFUSvpXHaC6eezIknK8TI+HDtVl6x3CEy6xO7ngx
	nH9Af4GVzfNYfLfBw566Qp+8sy2VI34=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=exY55awi;
	spf=pass (imf02.hostedemail.com: domain of 33fEmawcKCLwyknngodiqqing.eqonkpwz-oomxcem.qti@flex--willemb.bounces.google.com designates 209.85.222.200 as permitted sender) smtp.mailfrom=33fEmawcKCLwyknngodiqqing.eqonkpwz-oomxcem.qti@flex--willemb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so930154585a.1
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797714398; x=1798319198; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rqzwwu7+nRIFZbqJoCGjBisd11QAkehcNhUfezffYuk=;
        b=exY55awiqTZJ77CYNNuQmDqHVkl+A2nIeEyPrc1jyKDINVaWNu6fW9xWTBcm/IVG0f
         XGxhKTngjOqIt6DPbJ12Dj3sX7p+JnpJi6LPPJDWy3VzHUVeiCVBwUOGO06TNynB/vI+
         KYHvOEhjh1Dy3Bpn0mGHAXf8O9XOuy9+xCtJTgt0SpGc0e/0IoLej00WMM7QsV6UcFl+
         hwLGG0BZPEvwq2u0+2Ur6Xg4XhZ6Rnl70oUjBodI+VrP5llvd124eGvDTK4aW9lv7lZ9
         7NiSB0M8s092hSLlNbp1+GHeVSS4EGZxB8M1DLUIO93Y2X/rsNibJ6AzZTbHckwFMXiw
         n//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797714398; x=1798319198;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqzwwu7+nRIFZbqJoCGjBisd11QAkehcNhUfezffYuk=;
        b=CbdgfRjC2oR7Bjumbq5Yt9WYkiaB7e7aTb0KHkafByRpA3Vp4bX/vuOOoFZi+bL4eY
         IHlrM5JidEvKD3g0Aniy0opZMqBpCI+uaRJqfvTc9215JVxwUYxXrF6n22hNjW70GF8G
         VI3SckGcFXOcqhXfZBOEu4Irf0GmLv147p1Hb50OzoaIRM2aN0mpfRkFMYtoc2GulPTA
         9QJ0F3lXeq7KvuY5yXZvWlJGMz0m580yfE+XgldZfQZuAuEDLC4IzOrL3eBtw6d2sOgX
         qb00TFPPxdNT1NpR6aTTWoseh8b7668n0joUjv2v941nGvHQ06AbfFMExAdStP1or64G
         sGIQ==
X-Forwarded-Encrypted: i=1; AL+hErGxXQoG+uhHu4BhcxIn+ueNlh1OCfL6iFYkJZCikFFTqhSZDGVP856xcmYnTqazaidLkI3nh2nQgg==@kvack.org
X-Gm-Message-State: AB4q+uFGZD4I1zdXauGlfuqlgOVVh6WMvTxIkWGltfffnN17WYQo+Sa9
	+/E5mho8MTTfWyS9MOYj/fN+A51GOQOCVn96PRJfUKumum/HjuGTqU1qmFTS+Rg7TMRFVpIEVYZ
	dBNbRkKkx4A==
X-Received: from qknsq22.prod.google.com ([2002:a05:620a:4ad6:b0:952:3d23:56d4])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4081:b0:94c:a8dc:78b9
 with SMTP id af79cd13be357-9520c323416mr409694085a.74.1797714397793; Sat, 19
 Dec 2026 13:06:37 -0800 (PST)
Date: Sat, 19 Dec 2026 16:06:37 -0500
In-Reply-To: <20261205081856.2229881-1-x-professor@outlook.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205081856.2229881-1-x-professor@outlook.com>
Message-ID: <willemb.ed32736a645@google.com>
Subject: Re: [PATCH net-next v2 0/3] net: multicast: account memberships and
 device records to memcg
From: Willem de Bruijn <willemb@google.com>
To: Yingjie Wang <x-professor@outlook.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Binbin Deng <18983559317@163.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, "cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, 
	"linux-mm@kvack.org" <linux-mm@kvack.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CA9F180003
X-Rspam-User:
X-Stat-Signature: acejobqfc3j4pfsegzsoecisy1z1ra3n
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	TVD_PH_BODY_ACCOUNTS_PRE,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797714398-708012
X-HE-Meta: U2FsdGVkX1/SX3z6hpSpAEZuNAlmxNExowvOVHVwciDwf/ymPyxm4vQTvdsyPK2ieZWbOQuc8xOeOscfeKfsyklrHwvqWycFl66SPh0+baPgmPD5Q7w/Av+4VkFbX5O+/znN1aedKB7HkALphqTIYX5rwQsNHVkdax+RkpYCrZqfopdaqUjeBrzJRlkSuoUiqm37EFvpER2qnoXh0owLQuV7rRpXfz36lLKrpn7umvjF03vClRq6gvtPdXrIvFj90lO+wefOecPCVFDRIkpnEaoWN9BaKxdv+OrcJg3uwgfzbPM9Sf4qy5oifZsJKlILcizANWMgOhbJzLBy/B13731VSJycVMEI2pQLfZc1m5df+Hmy0S46HYILZ/MRI0hSylZwuI+nF7HdKye44juLrIghHjYrK0BZHE44c1LSSM5+uO34JIIjJfHzmgobOsey3+8I83uyIM8/8aErCc88txw3Joeucz1zMG33R2dewRtO7zKUbJ/TcUqwDOFaj2FnoeKKiG36Ylx8Qbh3MQ3KTmbgQZGZ+xf1Z2yzv2f4cLkh8p1Injr3s+tYqwQwqKumqE+4eDB6KbeBBhBPqCcGvLARvwwhM3VAd1meMg1wfkPJ3d2oYAwYpHrgRqTrxaDAuq107x6MgxU/QxEnwLFAjHOnrKGBrKCYakh49vuJusohzKAMn/ozUECrwWubaUpdSXbGPm8MMFPGtHNxN9Gbxm/5ahNhUo5a27HqAOBaJEdMFGpDdQCkhFpHzjZhqQPfMEXOoDOTfoMm4zzUZv7Pf0vF1NyUQ1nHDVJekioJUAz+3zN7si8TaLBfPOJtqy0oVT0m4rbE6P3FFqlm/rFIU+0HEtOnBEF0y5X7HJ3ha3sKe8CdpfquUbglr/DE0BWfDMHyOp0LT0elDUQvU96MJPAa4asZnQA5VomcdRlQbHLJWEiv16K1nWAHElgkl2LKE7YjkzfhnYeuju7f4iY
 g97Pt+iW
 RwU804jKxoE72MkR+8tIf+S9J123bzTzqDXLubsTQ4xcpsoy88dw+4jiPU3KpnKuBy5pJjJGdLv/FTt6ze1KQ5Z4WbjGyzG+R+6iAJbo7orceai0+BxtYMNYqdel6MQbnXLhoG0QWi1SI0wyoc/DQ0KBqniIm/Wcam/tkGFxYYA9FxH8oQLzqYhZrfJ8Fbx0U9sL/s/BXhBDXf0eH7NiE1fWBUmVBFB3tYuIMHHFdvJT1qiv1UlpqKni3LoHvAg6H0WnY2sOkAsQo7/umjJ6CY/yAv84NGhFTh+HJQqZCFAUa9XnYtGJlkoQcYm8NlGzxz5Bzak6No/LyRzMlvSzlT3YeEhdIk1+kESEY7fHFuCXVP4p77aYcSt2kNagF0/2agiovbZD8NeFL3kKTUkXCvdsElfFW85lyfvwObq/+Hnlaj22ck/5cJxyqcCKNtH/nuRYw86S9ByhCrxpKZg1kJdbHHHYfqAmIF4G2leRwHeEwJhlJTil0U2xCIENsJQE9/6cVFe9HoSzPhWrPABoJcQ8ang8zI2ikq/hYkgo4jaonTgpTbczKJqFrOko3Zmgk5gJ0dyD7aHfxVUqm8MfRqNPrwv6Qnv/azCJx4O/K5FJTsZ5Rrq2TeqeHBOtgG7YSPLvFOwqMsqPTMBZZjW6KjkYKm009q64inwVx/x63/1Wd7ZSvL9WfbAoUylceLPbBeNJpSqn4zH+lfcc/qYAvFlmUNsE+0XhMWqAYY4RDNcbZmlzQHX2H0VCIRU2EJaPZzPA+g4mh4Lg1WZsj8d/dYGHOd2miFUfMvs0UxJnZB1U6767PXmZp53zOmLivYQHwn+3WBT5rXlTg3kCMKzu1TRhPIag7F3mEsxFj9EHOCiVYMkFxkD+ywD9ryyNpOoMgOC+6GElaXPzomOz9OWjN0IAPsDVQ3PNuNs/lXenXtDEGuczqAuxfFsa4xA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Yingjie Wang wrote:
> Multicast memberships, their source filters and the device records
> they create are not charged to memory cgroups, so a task can keep a
> lot of kernel memory outside its memory.max limit.  In a QEMU guest,
> an unprivileged user with default sysctls joined 58,500 IPv6 groups
> from 25 sockets on one interface; slab grew by about 40 MiB while the
> user's cgroup was charged less than 2 MiB.
> 
> Patch 1 makes adding a source to a socket filter fail without changing
> state.  The allocation of the source list can already fail today, when
> the socket's optmem_max budget is used up, and then leaves the filter
> in INCLUDE mode with no sources.  Patches 2 and 3 charge the socket
> and the device allocations.  What a join still leaves uncharged is the
> link-layer address entry and the two copies of it that the rx mode
> work keeps; on the dummy device used here, that is about as much again
> as what is now charged.
> 
> Changes in v2:
> - Rebased on net-next and sent there, without Fixes and stable tags.
>   The EADDRNOTAVAIL fix from v1 patch 1 is already in net-next as
>   commit 2f14be6c9b9e ("ipv4/ipv6: preserve multicast filters after a
>   failed source leave").
> - Patch 1: allocate the source list first and update the device in one
>   call, instead of switching the mode up front and rolling it back;
>   keep ignoring -ESRCH (Sashiko).
> - Patch 2: drop the IPV6_2292PKTOPTIONS change.  The copies made for
>   TCP children in softirq context would stay uncharged (Sashiko), so
>   that needs a different fix.
> - Patch 3: also charge IPv4 group records and deleted group records,
>   and pass the gfp flags to mld_add_delrec(), so that address
>   configuration and link events stay uncharged (Sashiko).
> v1: https://lore.kernel.org/r/cover.1795102467.git.x-professor@outlook.com
> 
> Patch 1 overlaps with the pending "igmp: use copy-on-write RCU updates
> in ip_mc_source()" [1]; I can rebase on it if it goes in first.
> 
> Tested in x86_64 QEMU guests on net-next d5cf954cebe4, with and without
> this series:
>  - W=1 builds of the kernel, of the affected objects after each patch,
>    and with allmodconfig, i386 and CONFIG_IP_MULTICAST=n;
>  - the optmem_max case from patch 1, as uid 1000: 4/4 -> 0/4 group
>    datagrams on the base, 4/4 -> 4/4 with the series;
>  - slab fault injection on the source list and source entry
>    allocations: the base reports success with the source missing from
>    the device filter, the series returns ENOBUFS and keeps the filter
>    and the membership;
>  - MCAST_BLOCK_SOURCE with gsr_interface 0 while the route for the
>    group uses a different device, normal IPv4 and IPv6 source join/leave
>    sequences, and leaving a source that was never added behave the
>    same on both kernels; so do the IGMPv3 and MLDv2 records sent when
>    an any-source membership becomes INCLUDE {S};
>  - with memory.max at 16 MiB: the IPv6 joins above, IPv4 joins and IPv4
>    source filters in a user and network namespace, and IPv4 and IPv6
>    join/leave loops with a 10 minute report interval ran without a
>    memory.max event on the base, and were stopped by the memcg OOM
>    killer with the series.  The join/leave loops kept up to about 14
>    (IPv4) and 17 (IPv6) MiB of deleted group records at a time; with
>    IGMPv2 or MLDv1, which keep no such records, the same loops stayed
>    below 3 MiB;
>  - 200,000 join/leave cycles in a non-root memory cgroup, in IGMPv2 and
>    MLDv1 mode to leave out deleted records, were not slower with the
>    series (five runs each; a coarse timing that includes namespace
>    setup).
> No warnings, BUG reports or splats in the guest consoles.  Kernel
> selftests were not run.
> 
> [1] https://lore.kernel.org/r/20261119125112.540125-1-18983559317@163.com
> 
> Yingjie Wang (3):
>   net: multicast: keep source filter state when adding a source fails
>   net: multicast: account socket memberships and source lists to memcg
>   net: multicast: account device records created by sockets to memcg
> 
>  include/net/addrconf.h   |   3 +-
>  net/ipv4/igmp.c          | 120 +++++++++++++++++++++++----------------
>  net/ipv4/ip_sockglue.c   |  33 ++++++-----
>  net/ipv6/addrconf.c      |   2 +-
>  net/ipv6/ipv6_sockglue.c |  11 +++-
>  net/ipv6/mcast.c         |  97 ++++++++++++++++++-------------
>  6 files changed, 159 insertions(+), 107 deletions(-)
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
> -- 
> 2.43.0
> 

The high sashiko findings on 3/3 look legitimate

- blocking GFP_KERNEL_ACCOUNT pre-allocation loop under RTNL in
  ip_mc_add_src() before checking existing sources, and
- uncharged device-down tombstones in ip/ipv6_mc_down() bypassing
  memcg, the issue this series aims to close

On the medium finding, then v2 reply and v3 commit message explain the
GFP_NOWAIT tradeoff for do_exit() and leave/close, but patch 3/3 also
downgrades setsockopt source-filter paths and kernel callers
(VXLAN/TIPC/auto-join) and drops over half of leave reports under
reclaimable page cache at memory.max.

Please respond to these or address them in v4

pw-bot: cr





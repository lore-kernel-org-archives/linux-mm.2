Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24327606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=R7Yw5YWt
Received: by kanga.kvack.org (Postfix)
	id 48E676B081D; Thu, 10 Dec 2026 16:16:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44C7F6B0846; Thu, 10 Dec 2026 16:16:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32E0A6B0848; Thu, 10 Dec 2026 16:16:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AC1A36B081D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:16:43 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 38D5B140824
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:16:43 +0000 (UTC)
X-FDA: 85529332686.23.5C560EF
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf17.hostedemail.com (Postfix) with ESMTP id 5D05240018
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:16:41 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=R7Yw5YWt;
	spf=pass (imf17.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796937401;
	b=R7J1VxNidhLNyoqDWdyGnRhlknERnq95LTvtElL0F7Ma4wlhVxwPoBDGxObnAx/m42x9yv
	in5Xbg+BmCbHKaLVCCAzkjlhJD42bjdRvRbVIP4V30ZPa6G8aPL8Al7fZ2m5YiWsDKwoy8
	UOvIkQcasO1HYP4evaeYbLb7ItI+IJs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796937401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rPqqSsMcn1G+LXyIv4zNMnTrRcUSxfKjnmXz3jbpfcc=;
	b=VILVsRlxHZrzAI5njxAnBRbP0p9yq2E7x8C71gQbFase1MyU5SrroExhnFucRBVpLZTjB7
	a9rTTrQ0AeUKpBCyVsD7cUubviMhR0DMU4f9W8J+hthW0esc1XA4BNA7y0vrGIEQTd5TsX
	byJntV+ZnOalGJET8phtCkEadsJWtb0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=R7Yw5YWt;
	spf=pass (imf17.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:From:Reply-To;
	bh=rPqqSsMcn1G+LXyIv4zNMnTrRcUSxfKjnmXz3jbpfcc=; t=1796937400; x=2112297400; 
	b=R7Yw5YWt683VmePhycX789kyNru5nEYHKMPe2Mre6paBm+vk1kNuI8Ly0AP5dFiza0chPkC5Vd+
	nmPZkbJfX95HI25BKlDYGJNzc/nwX4dlFrDpP4CZw6nioLlYB1u3NS6IsStv8oNwXe75TmXYCNj2s
	XcQ+bN7GTWMPoY/1/roq8USFC0aW83gS8JuIYyLH75duszRapVcFJjER3uqkX6hGkTujYO/+4VCwo
	dbsFhWycizstr2wnNMUOvU/MCP05V4ahuFU8MpW0J++wA+gv3lWrd1KwlMqsyd6X6oxRtj8UMLjxd
	0dOWHyWG5D8o8T/DQ6crAXQB8U64ncSwQurA==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=quatroqueijos.cascardo.eti.br)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xblVC-00000004bHt-3HZM;
	Thu, 10 Dec 2026 22:16:35 +0100
Date: Thu, 10 Dec 2026 18:16:28 -0300
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Chuanhua Han <hanchuanhua@oppo.com>, linux-mm@kvack.org,
	kernel-dev@igalia.com
Subject: Re: [PATCH 2/2] mm: swap: try lower orders at
 __swap_cache_alloc_folio
Message-ID: <axsWrJLJPF-GBnLZ@quatroqueijos.cascardo.eti.br>
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
 <20261209-mthp_orders_below_swapfile_cluster-v1-2-09af9127b2fd@igalia.com>
 <CAGsJ_4zZhqgy8wWsGaXRmVKiMEO+SZJDvSo5uNVdvgsN8ZUfSw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4zZhqgy8wWsGaXRmVKiMEO+SZJDvSo5uNVdvgsN8ZUfSw@mail.gmail.com>
X-Stat-Signature: kuiewmrjibh6notu81rumjojhx9be5np
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5D05240018
X-Rspamd-Server: rspam01
X-HE-Tag: 1796937401-659722
X-HE-Meta: U2FsdGVkX1/Ar+SkV0pl0NBeIuW+2rgg9EjO5YajMnpzoPizFUPfPvw2qQbnCY66NCNXdNsfhvjeJuk4dgoc8eh6lfMXQZewuhB5Wv3vRTMMNbrp+YSfedj6WY6607y5lV6cg2G+JMFw5Sw9YH3NRyXPFXGS+jqqlI0vcsT1sdxzCQvPSUr/gWSnaDS4B7N0G17k1eHXQ6jhUTm0JFiK55Xrb6pJR2DaB2AyVDZ0fwdivJ7aOyM7/5xG/Q2GI+Bhilb9ELADs35Ov9dj9SkStLo591yCmG0G26wn4XgiW6hC8WCGdIaoNWZNj0/A2j+08RgAIt5uuFhjpp6Q96p3JvLoAGmoEdshlwGYEHO2ypqcNCOAl9ITkb2boGKE56tBoA3cvhOC81wXXWh+rs+LhrzzZSeLE1RSGx+HzrVyvp3pYGdPB/idh+WavDnEdV5sIjzizirAKC0yx75utIFaqBekkUsASQnfwepEbSdI9RMS6quY686p3B2+kyX+oCHpHOEIN6E2kaJBgUsS1hR42NBQb0Ce+r/Dzpn/0+eekkmfqdcsLRc6fhie0x/jywljmuFkywET39Vf0jc64u8jg5GfTqd8+cmwu868e26JCxjd5UALWjLY62iGkqdwV2Acj9qojuDuD+Q2ioOdVW8gIPqi18IvEq4zl4HbDSTELKLRHGoa2qqjqz1HKOsXkujcmBbldfrCBTfjuBp5TPeTYvBhhImTwPFHsiQqlksG0/1VDD7X50qzJLdlC/xt9l0HS2sjXl91Ya6/nkyAC9o8xAiZyw2DzJadFxMsOMmf9Y6jJSeNwoIwqsS27REWmPuE1n3uDYIauAFyVRcIwYbVyYHBDTqqXjUA157T+vpX2rU+nNx6li60kNq61B+y5yGQ4IjB3oA3peqhnBh96zN6KDWI6wGf3GPFhVkCGYFyy3H/iqNGT+rLPoP8fkxLfwON3ruKaSwGVa8fZi2bklL
 gfTEATFY
 j1lhjh4lJTByQoh8XW/yjHQBqoO0dt2G6JcAW6GTWQ/zKbyetZdyQiQiTMz5VDXXGqRfNZLjSG1jI15TyXfPNAPwM5jeajuD+zCEhQrxMw9I+YK81swEc9AH/H9G7i2bkGR0hkN7zQufRsJhrXXwM0Uz9H6lQWsoonAD2N1ntOyNQinI+SURzpEMiCnz5qxmW72lcr5oZExAvMs156F4W6wTrdxilEPfBxolM0jsbPj1RLQMwqkdmmPLYpR7DtD2XgC8HHqhO6zxgiq+tg5iHQkP5wVZbw8N/lbS9cIDV9BT/mBjOQ5hMIWp0rexCCE9K2XP8vzHsyuYlBWb830oUsc10ZPDA7VafYCCMpfhFmLyxAtrcfvGHmFkkGiKZv9h3hcGGOcfTdXfU9WEYMsH/TYS2ge7xEjIxS+iDFeYBjQOvksR9FzF/ROivXxgeS2Y7uWDcYAAPENivuK1xM60etLpdiQ5eFb9D2hBRr4edZ+A4QKEj9QqSqoYT4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:23:20AM +0800, Barry Song wrote:
> On Thu, Dec 10, 2026 at 3:37 AM Thadeu Lima de Souza Cascardo
> <cascardo@igalia.com> wrote:
> >
> > If a folio allocation on swap_cache with order higher than
> > SWAPFILE_CLUSTER is attempted, it will WARN and return EINVAL, which
> > might lead to potential other issues.
> >
> > Keep the warning to catch any such requests, but attempt lower orders
> > before returning EINVAL. With that, we still see the WARNING, but the
> > folio allocation might succeed.
> >
> > [   51.828467] ------------[ cut here ]------------
> > [   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
> > [   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0x88/0x5c0, CPU#0: swap/49
> > [   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #239 PREEMPTLAZY
> > [   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > [   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
> > [   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00 00 000
> > [   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
> > [   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
> > [   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010206
> > [   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
> > [   51.832762] Call Trace:
> > [   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
> > [   51.832762]  swapin_sync+0x5b/0xc0
> > [   51.832762]  do_swap_page+0x223/0x12f0
> > [   51.832762]  ? madvise_do_behavior+0x190/0x4f0
> > [   51.832762]  ? folio_add_lru_vma+0x2d/0x70
> > [   51.832762]  handle_mm_fault+0x790/0x16c0
> > [   51.832762]  exc_page_fault+0x35d/0x7b0
> > [   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
> > [   51.832762]  ? __common_interrupt+0x44/0xd0
> > [   51.832762]  ? doublefault_shim+0x160/0x160
> > [   51.832762]  handle_exception+0x12f/0x12f
> > [   51.832762] EIP: 0x4f2278
> > [   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe ff ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45 f4 997
> > [   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
> > [   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
> > [   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010286
> > [   51.836781]  ? doublefault_shim+0x160/0x160
> > [   51.836781] ---[ end trace 0000000000000000 ]---
> >
> > Fixes: e1e6750df3b4 ("mm, swap: add support for stable large allocation in swap cache directly")
> > Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> > ---
> >  mm/swap_state.c | 8 ++++++--
> >  1 file changed, 6 insertions(+), 2 deletions(-)
> >
> > diff --git a/mm/swap_state.c b/mm/swap_state.c
> > index 886b58bea86b..af87707d3cc4 100644
> > --- a/mm/swap_state.c
> > +++ b/mm/swap_state.c
> > @@ -548,8 +548,12 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
> >         order = highest_order(orders);
> >
> >         /* orders must be non-zero, and must not exceed cluster size. */
> > -       if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER))
> > -               return ERR_PTR(-EINVAL);
> > +       if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER)) {
> > +               orders = orders & SWAPFILE_CLUSTER_ORDERS_MASK;
> 
> No, we should prevent the warning from being triggered in the first
> place. I mean, we should never call __swap_cache_alloc_folio() with
> an order greater than SWAPFILE_CLUSTER_ORDERS.
> 
> Is THP_SWAP enabled or disabled in this case?
> 

THP_SWAP was disabled in this case. The first patch does prevent the
warning from being hit, so the root cause is fixed.

However, since this might happen due to some other bug (hence the warning),
I think we should fall back to lower order folios if those are in the mask,
instead of returning a failure that might cause userspace to livelock or
crash.

Regards.
Cascardo.

> > +               if (!orders)
> > +                       return ERR_PTR(-EINVAL);
> > +               order = highest_order(orders);
> > +       }
> >
> >         do {
> >                 ret = __swap_cache_alloc(ci, targ_entry, gfp, order,
> >
> 
> Thanks,
> Barry


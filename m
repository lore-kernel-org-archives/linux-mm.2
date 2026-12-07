Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6D89606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9uo5yWZ
Received: by kanga.kvack.org (Postfix)
	id BCD1F6B05C2; Mon,  7 Dec 2026 16:11:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8E196B05C6; Mon,  7 Dec 2026 16:11:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACB076B05C9; Mon,  7 Dec 2026 16:11:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 836A96B05C2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:11:30 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E56BF40ABE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:11:28 +0000 (UTC)
X-FDA: 85518433056.27.F10F0DC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 3C4A24000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:11:27 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z9uo5yWZ;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677887;
	b=DDcmcgjXF/sR4RqVoDnkeoXQPMgzvlsaOfQKO4dWV9RSr/lZzuf7KrB0uIuLQRBiDgsvYV
	MCdZFahRqC8FmQihN+ZP46UknWt1UNlQ1HJd66ostb4k/GTridLJMF9huFn6Q+ZvqHhFgH
	vONghjOB8j1Qu9DH/IPDm+zci/beiv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677887;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fkMYii+GHrdudcGP95R2HN5noVQ2vFmgP8FxFYQaYdY=;
	b=GEhQ5U/kDJ3YfnOv/GZdkTKKRJB4JLIurtaje7xF2FLzvDV5W3Mc2JlsoE/kVoh4tcWzWJ
	lb7beKe2mS2e+WFOCiDJX5iL3YRYQkiKncPAWAJAZy0hJSZOHZci6HxiqH3S6LTHTZbNDO
	Id0vErZT1Y51ftY2LmUiScztVsZN1Pg=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z9uo5yWZ;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 583BC42DDD;
	Mon,  7 Dec 2026 21:11:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E721F00936;
	Mon,  7 Dec 2026 21:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677886;
	bh=fkMYii+GHrdudcGP95R2HN5noVQ2vFmgP8FxFYQaYdY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z9uo5yWZ9TC5QzTGpvkrzeKX5CMxbvPaGrFqd8zvjdfbhSmp2LK3UO8bNdpxxZsw4
	 XLdyNb4rgZosLpyjOLW55gSRDAtstp1wHiyFXLOko5SaAHcjNEnXj519x+t/mDmvFu
	 oD/MtU1ZL7DjYFtppvHyCcF8HXucfRekGtW+l8AYXLh6apMdpepsCO1UtPu9ZAzMPu
	 lk9DXwwCFytzuD5z7VkoPGHEgDL+LqY2coMtI7BbnYq7QYNMQ1/cLRByF89FUxsVat
	 SPSD0koBGIcu6AUL8O2UZ6GjWBtQ6BQcXTivuUu/bReSRwgkbBVBI9jxGXIC2NBmyF
	 EGWs0QoiX+7HQ==
Date: Mon, 7 Dec 2026 21:11:24 +0000
From: Harry Yoo <harry@kernel.org>
To: Kairui Song <ryncsn@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axcgSmxKgeameAKn@thinkstation>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <sashiko-outbox-253315@kernel.org>
 <axa7lGfnhydarCcg@thinkstation>
 <axbohjAHXabKe0Hi@KASONG-MC4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axbohjAHXabKe0Hi@KASONG-MC4>
X-Stat-Signature: wmd3gpuwx8zowqjy5poa667yhmshbirh
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3C4A24000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796677887-448724
X-HE-Meta: U2FsdGVkX18JBLtQSWN/5grkpB2BF2+pG64M9Zc539HlvUua4PPemFnna0d6WliDNI38RX4rinEkaL0UDEUZvZOKxiG6nxWOLKvWyW6UY++nNeZsGxXwI4HsyTSFFyPur+R89AIn+mBE3Eq3ONiVpKJJ5bI/EbXsNtRdxVD3MBhlK0ffaXxtpi0+tLnX2LZ01zzASCsIrM7jHB2gF9vErncs32JKP/D3gnZn132kXAv5kbPmPxDXt3lekIb9EYnz7LmCEaYKsdGSWqNtcKX41fvZV2mqvjzTNOtgLwU+iCHVbsp/6NCoH/9tjP7GnBfiWgoRA0dEXDVBTcN5LCvPSl0D7MY1EZFo+SEM4OaUV37bUWj1ZiQk5wTZEt6yf+Gk+8Z5TuOnEgyQIZFyIGCM8PYao3ehkJiSErvujKcQvtegBbIPpCnCbXIfV6htdIjuxRvqRN6GYBVNxD+5Mnjxum5rjmKAI8T5yzDW7Dz+hoc6dQSQ359zPlTBxOVZ+qPnHIN6xTzDfdevp3VAQehRMMcJhtzNwF+M6TAzic3OKFU8BAg9j4+Z5DPoSIC/K/z1sh+vFQbrkCGv4D+LL+y5CRz+JjfqSWDPt/WsXishSLvDcFujthBKr5OB2JArbNO36c+YfXFh87/Tr93Dw9FBkosCfDhqu+EQYsPn0Knl3iL/OS6miDqp+8OiJ6C5cUYvmXyJYxtXGOMLRoudM0q2pf7JUVyHDjhQjRb9LIwsu0b2AuFRjXWZGkDnpSkmPLpfERSgN5RfdAl95Ynx4bCC+C0iewEdak8d0fNC6hVmjRx4QoQNo3SKOhv1ErPDNTUpz9N08X4bZSrcI3YGWRkf5fzXUWhlxfOsDkPGLwcuPKRqd4oyDJOp94vPoVaxG7dg7N+PAPrSo3nJy/7H5e4eMuwx97WuRQFuNVliCRwnLtdyo8gFrkDI8USgvvy/BAkumUJfh30KHSv0DYRCo61
 WwbvNfiJ
 DbHvydiTIk/8/7dXlKcWM6+O8TeW6o1GoLu8sNzIkTu0g26hliSONE+LXRBvO/YRuNB+04Y+qr23eaU4l4F2XCQ2cT1GU6Ps3lvvyaA9+neYHosnvn6zdmLx34MapjJ8YKYGdnnQJJPD6uZrFy6bTChMyiq/CKm2p13b7qjJjyuzy0V2ti6EFxFe2IgJ0V3wuViLC/hP+AVanYJ7R43xRMmFz9EgcgPqslNfAap0mK/8c60+KqMrLVy9oxZMbkbJTkVZoytn1Z+2mCX7tcmZCtmFyFAvNiukZDqATr2x4VMdxohdg3NJAua3arSYPl5uzC24VLvO70vjgh0P8xKEwx3ojbkokBw7Eais1i2c+YvbVrsyHpjYhsiz5UGQeSCETVOw5XiVFg04ry7WGJLX/h6CfhrPGZNTWOI2ROpboeQGUE4bIwgi6CZaHCY21Wi94kNtHm4kFVHPEYNnHyU+l6zo8kO0Rh1OXy63fn2JJJFVsvl1VzhwgbXgeNK3CFgOurjT5h6i4BNOS+RI9+FDnspkEHg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:02:54AM +0800, Kairui Song wrote:
> On Mon, Dec 07, 2026 at 02:39:45PM +0800, Harry Yoo wrote:
> > > [Severity: Medium]
> > > Can for_each_managed_zone_pgdat() skip an offlined zone that still has
> > > non-zero deltas in child_lrugen->nr_pages[]?
> > > 
> > > offline_pages() drops zone->managed_pages to zero via
> > > adjust_managed_page_count() without serializing against cgroup_mutex or
> > > lru_lock, so managed_zone(zone) can become false before reparenting runs:
> > > 
> > > CPU0                                  CPU1
> > > walk_update_folio(F in zone Z)
> > >   folio gen: old_gen -> new_gen
> > > child C marked CSS_DYING
> > > reset_batch_size()
> > >   applies -nr/+nr to parent P
> > > MGLRU disabled -> drain_evictable()
> > >   lru_gen_del_folio(F)
> > >     child[new_gen][Z] -= nr
> > >                                       offline_pages(zone Z)
> > >                                         adjust_managed_page_count()
> > >                                           zone->managed_pages = 0
> > > mem_cgroup_css_offline(C)
> > >   lru_gen_reparent_size(C, P, nid)
> > >     for_each_managed_zone_pgdat()
> > >       skips zone Z                    <-- stale +nr/-nr left on C and P
> > > mem_cgroup_css_free(C)
> > >   lru_gen_exit_memcg()                <-- VM_WARN_ON_ONCE()
> > > 
> > > lru_gen_reparent_memcg() shares the same for_each_managed_zone_pgdat()
> > > filter when MGLRU stays enabled and offline_pages() migrates F out of Z.
> > > Because lru_gen_exit_memcg() checks nr_pages[] across all MAX_NR_ZONES,
> > > skipping Z leaves parent P's stats permanently skewed and still fires the
> > > VM_WARN_ON_ONCE() on child teardown.
> > > 
> > > Iterating 0 .. MAX_NR_ZONES - 1 unconditionally (as reset_batch_size() and
> > > lru_gen_exit_memcg() do), paired with an if (!nr_pages) continue guard in
> > > __lru_gen_reparent_size(), would handle offlined zones without touching
> > > unpopulated ones.
> > 
> > Uh, this is far more unlikely to hit in the real world IMHO :P
> > But fair enough. Will adjust in v2.
> > 
> > Planning to post v2 ASAP (realistically on Tue. or Wed. this week)

Just sent v2.
Hopefully Sashiko will be happy with it ;-)

> Nice. This will be a conflict with the FG series though, only due to
> code shuffle, and to resolve it just need to change the WRITE_ONCE
> into atomic.  Should be easy to solve. I can send an updated version
> of FG by then to cover a few trivial other nits too (I think we are
> completely fine without them though).

Sorry to force you to rebase in a late stage :/
But yeah resolving it should be straightforward.

Thanks!

-- 
Cheers,
Harry / Hyeonggon


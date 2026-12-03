Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F416D606A333
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZSr2ifI
Received: by kanga.kvack.org (Postfix)
	id 1B8F16B05B1; Thu,  3 Dec 2026 15:26:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 168F16B05B2; Thu,  3 Dec 2026 15:26:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0586B6B05B4; Thu,  3 Dec 2026 15:26:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D59D46B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:26:39 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 691DF1C1F11
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:26:39 +0000 (UTC)
X-FDA: 85503804918.18.0642F5D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id C57D0A000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:26:37 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FZSr2ifI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796329597;
	b=Ujo8TVfq62LbGtUnh46/WGwtyz5d++sB1nWseuYGfuBwzSUz1H+sz5EnvaYNSWsdY8cwye
	IEK8X+ypwaE1+aW/6wcIUJBCsZpzXKWl/M3YmKRsEnPXPzZ2QaC/iQzTU/+IktTQyLQqbk
	egKAvRYadIbVZgpGePHT5AaOseVaSh4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796329597;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v866FzI8lmxRHA+x9mcCVIXyVVP3W2be/Crsvc3XB3A=;
	b=Fqmnu+ApnjhuuAU+Us+SYmP9UX7fJGM95EocNP27HAe/p8TOXNaXywRgcZdtIJbnE3gIE5
	rf1Cn5EySyLkTIAegDgOGwAj5PGHI1SQiAUAUd4m0/KpABY9go70Qhfu7VtCBR8WFd+h02
	Bc3rdfvDa8mu8s+RMrV4Pe54p4ZgF9g=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FZSr2ifI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5343460112;
	Thu,  3 Dec 2026 20:26:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD03E1F000CE;
	Thu,  3 Dec 2026 20:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329597;
	bh=v866FzI8lmxRHA+x9mcCVIXyVVP3W2be/Crsvc3XB3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FZSr2ifIppEL1CSY59dL/qWkDUqfYm+wELrJDwBp0374aLvgic187eor9qPJlzmy9
	 Fr1TPQB+899ggFReuxg9tIv64D5SQZYooomiOcejchGUuc/1H5drL6l17qqvRRb6To
	 i0WpK4cPV+mPVP56tSmo5WB54EQ2rhzSG37lhV1o/Rkn+AAzYUrHCceGVfZup8iqrM
	 hcXJVuoraSypK0gCqGhNR9dgdmz/Zb9Q8Kr7oUmda3qQDsmfLHF8Pkjo4lON1+9Sha
	 y7g4v3M50spK6pHVBfSXkde7BRn6HWVUorGHlEMTG7NtrNMWqJ2pQWQHv+vls6Rzks
	 acDjdXSirmcjg==
Message-ID: <sashiko-outbox-248630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/19] mm/mglru: move add/del LRU size accounting out
 of lru_gen_update_size()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhengzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, "Aveline
 Noir" <jm5905938@gmail.com>, damon@lists.linux.dev, "Ridong Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261204-mglru-fg-v8-9-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-9-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:26:34 +0000
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: C57D0A000C
X-Stat-Signature: cikduh38nb5kqkfjhj1yyihu3fnhj5q7
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796329597-816058
X-HE-Meta: U2FsdGVkX195smuXCDO4IBOPFdDYEGIt6TL703ZyfCcnQgbi5jGCXUaJ5npo1iSnyszgHQKanIqQ/ElDtbPSQmwwCQsKWQBL5FlLL1/uwvfEI+bk+JpmFsaxJhJ6wA62BzkVO4YxmzbHaRTctAdU6qw7KPESB/M3N3RxbjBKA5JWKH8vFQ2q/ot8Yu/u9kN+1wEAUJIj1L1pAnZ93/YY0Ho9kAlMV6gSYz7/eYctYK04VnoIXwAvihDwhy5tt3DBbELRYjvMe1SXP9YIgXZkvHrCKFv45zhel4K6jbWI+6HO4lRiIIuQI803YiBUdRWSaNj172RlyB6+1SVlCz3DpQZaTqoCj6Z5ldmQUEDYgdLT+PAihuhU+s8wWtcs/epmCCk2y0vkJd/j9p28RYZidGpJS+HSD6wvGWc2eMNu5wekou2YF1eRPYXl8eU7ODwMfc0nzAfSQ6oYH6HVvZEMmPr/KiYu3ElQftZMmbmo2JePY5iSPwhBGUexJv/lk8SVmfc1KK9KfSH4//zBsoUW/Kih23xvWGuwFabMclC59CYULD8u0iId5ZXcm4DecH0yzvdzkbYBbYabDBg6N+SEtLuRTJtZCdXxELc8m7YNywW1g/p7vbD3spQhS7s8hHrOVFJ8eLZWy0+80Fi43Gf1e78HRIBwHpTJC1bEzWxf/3KUFImveZa6J/1UWbCvg9fL/yT0xS7S1UjkPBpCaqONyQkIwcmrsZaSWt2bOyqgRTFXvRN4hqEF4KbdRM0BSWbHBg7fOPfIYQu3RibcXNSOI5x31OXUtW9tsttbe1EYfH5XdT+kNLvBGwOcG18DHKTYpNX8A4+sNGPUOVFYGrHLln4sWiCwVeBtI7KWURsb0G4H25B4gLGULmZGFQfXRkSCJCcdBUVn1ytQ0OsgLatb8auGatfjWIgdej1tGp3t1CG8+qdDKQWYnZAw8snbh67V5UkRA2lN+JD/rRXXMwl
 DGn77Sgk
 VjuKdoFbGCWL5pcB/HXdlfKcBfWCzFzdd1Ldyx68J26hAt3kA4gwDENOrRmL3Sio5gRLz9l6CZ3ve11BAddLPHXxYEfLHaZrrooIyq2RoFLCcZ6Fq66SUfc9Vt8klPYkF2ZD+ci3wdMcp4uJyIWnYAE8zTaEtgIZgSH/gXhjnyIVvF3j5c9hEOSD7e2jDydqrb3PReAZQb0XspmxkxKKyCq9snDBtIA3Fj24idGbsmVVwEGPHAE/rTYedzzYOtet5ke+S28K5jfdsCKR4E4h6vD/lCRmASn+En+hF0dLllZhYxzqFTtX/moMQPbuZNZJY8dlGv8385BXNfkYvKPItR0CkFsJHZjC2BwNPsE9Kpxf2S4O1ducEU7V3gkLhef5hkzleVl51NelOz7lD/W5PvEv5+UlWIrGMpFDfjvsVKt6Y91ZfOQy/ymrIa8YKsbBhuE/b4vi94tAeVPvtSQ0r+jVPjBgreO4F47E4qs/6WhSfSO8+5jf1nW30GfuPvVpnNZl2LdV6mRBESoySYucociYRaLqIduxYvMGmDcGoTC4+AE8gZF5RDbscXBaGPTV0jTJVizi+Tq0VMgM4MtgIdCxzy18wVC0escbjtI9Rk0ffMoeBsReDwbWMubHoF6imU24FWNDPFawWXG2ye+i2Omqh8e6QJ3Mn2ohgUcTicoNZqYwuUMmZcmr4iIgMMfFx6yjTFcKpMsP6sF2AVbntmGcc3IA1kh8KrvbMgWdaxKBxUpfnnYDlqoh4fhrio+8+PLTtqxnmhYfD9yPF5RV2Mj0GgujWLK1kB6m1RJqZ+0TamvRCXDDzUBdB/L0tI1ezx+oNQgxIk5y/x7r1t4KPiNgoON8Nncd+MN6EY7k4fbyvLkMhe9rWR3MfCkQugToQg9LUqAbscJfNAIPxqpU1ysbv0zSuaVA6MG+++uWEkE8o0td9ZjKUOljV0mAFm/T5IoMgCWYZlRcaqIKvdo742XdaGP1C
 vLhWE1tH
 qD1oMmwoyHsa09YVD0jyPniC/iwOOY6xJGeeWUnZDIH2yXko1T/2TaXRYXb5HUshwI3R+Apn7pr0rAXd1EmTGXn7La7/P+JbTE6NYyuUeE7WLGX+xGBMEPv9R6S/rHWb97im9yFEJIA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/mglru: commit message omits motivation for
  lru_gen_update_size() split
--

commit da4881038784ea625ea8045aa76a7eaaebdc650b
Author: Kairui Song <kasong@tencent.com>

> mm/mglru: move add/del LRU size accounting out of lru_gen_update_size()
>
> Pure code shuffle, no behavior change.  lru_gen_update_size() now only
> updates the per-generation counters plus the promotion move; the
> addition and deletion active/inactive accounting move to
> lru_gen_add_folio() and lru_gen_del_folio(), which know the generation
> and can apply the active-window test directly.
>
> The unevictable case is untouched: unevictable folios never enter
> lru_gen_add_folio() and keep being accounted by lruvec_add_folio() as
> before.
>
> Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> Tested-by: Tianyi Chen <hi@tychen.cc>
> Signed-off-by: Kairui Song <kasong@tencent.com>

[Severity: Low]
Could the commit message explain why this split is needed?

On its own, moving the active/inactive accounting out of
lru_gen_update_size() duplicates the delta, lru, lru_gen_is_active(), and
__update_lru_size() logic across lru_gen_add_folio() and
lru_gen_del_folio() while still passing -1 to lru_gen_update_size().

Adding a sentence noting that this prepares for folio LRU refs based
active/inactive accounting and making folio_inc_lru_refs() lockless would
give reviewers and git-blame readers the missing rationale.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D9


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 353D9606A6A2
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sx/bNKPn
Received: by kanga.kvack.org (Postfix)
	id 5941E6B05B3; Thu,  3 Dec 2026 14:21:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56B876B05B6; Thu,  3 Dec 2026 14:21:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 481A26B05B7; Thu,  3 Dec 2026 14:21:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D18BE6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:21:46 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 65B1F80118
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:21:46 +0000 (UTC)
X-FDA: 85503641412.30.4559BD5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id C12B540009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:21:44 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Sx/bNKPn";
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796325704;
	b=dzqlbiBPGhLNTl/sz8a4Q9U9Pym6Bcx8sOmUxc2iblcemGyKQWUPVDpZkkfDPeBJjdeMpc
	xqJyK1F6yTWq6pIayKZmaBtgC0ty7TfL6GZizP4tQiypMJJvowokiCHY0BHebSZhsTh++e
	vnyZTE1UZ37uDrAedvOXeNgWGQ6lqO0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796325704;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4tyWYep9v2qrj/jdfQ2qc1Zwn7yQ85XJihKbD77n0RE=;
	b=b9F0LjJ9P7PyRawww9SC9efeylVLO6mmq7YD68pOKTAnvXG6j0Nsw6A8ErZqlGgJ5j7LUA
	mERG/pMav99b3XWjMi+SfRZYbMV0FvIh/65XrIByFVPzkil9HKj5sjJQiP+KVWSd1hqZR0
	Z26ySU1FRU/tsAg0aqPo1IoWMi3FV2k=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Sx/bNKPn";
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1C15600E6;
	Thu,  3 Dec 2026 19:21:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2664F1F0092C;
	Thu,  3 Dec 2026 19:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325703;
	bh=4tyWYep9v2qrj/jdfQ2qc1Zwn7yQ85XJihKbD77n0RE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sx/bNKPn7Srr9wC7Ky1cHJ0r+4lZhLHkh3cBErfQ2oxB2AG1X7oCuXzk//p5zgZL8
	 xLaDm17AzbbkMMTxQOymXt2cJ5yXPvCI3EbUPlQrc+y7/MX1BqkqOlYFmL6J/MZNuG
	 +gAE59gEa0dbYbOiUdKsJgDe3crux0iBdZFCTgTwnEgWAZgYvdPgKWdQyCvPI4PBuZ
	 0iMeN1gbulb5Gk/u4tIcOIVm8WoljR94fwB0Csz4hdK+wn0Rd43ZiY84lmbFLNw5R3
	 MYoNAyLdtw4+34VX3QE3DNMIncv/XR0ZNwdd9Q4aPQoID6t/QcaDFX3cJdp1k9mEB1
	 k9pjC+0MGcf+w==
Message-ID: <sashiko-outbox-248490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/19] mm/mglru: skip the flags cmpxchg when nothing
 changes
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
In-Reply-To: <20261204-mglru-fg-v8-6-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-6-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:21:39 +0000
X-Rspamd-Queue-Id: C12B540009
X-Stat-Signature: 6x51ss1aiq3xrwduno4p9zyhu51kgiti
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796325704-943846
X-HE-Meta: U2FsdGVkX18ikd3zSL4gB7vScUgMnRJf1wgemX3KR1f3vVFam0qfyGgdGrGBgfPRq77Nkfai+lLhMNvIJd8ykOpwoUEWyVV4XdHOkecb8KX9FeZg/GfUtKeO2XpKc0QO3NQJT4geGp5slA6D/O2EStTl5dqjtzOzYF0K6DSMV3SZtdh0vXljPskdRp/Hyt8QB2aaBxtWayA5aCWmxtMTlmNKZfuwkzHqQ3yn8a6eEeGwTcg5T3yN/xFa9OfUnIYNru1zuxjDAANDET0jhigECRxCOVu0UbmROhLvn8nyM44/P39savMy0N07XDmZR7WdtlEI074/49vRGOZgdBl5I1tzjXiQftMY45q7XRImE2Z7RIXrLQJPPKMYXyQA1WoAXhF74GvdizDtMRY/fqvQtcGAMrlp764Ytwjnwsnlgl881/ByspRRG/Ci0BB26Q2wzmrBs7PiqrtUNLxqDxXjuShacwmLL7/jXSgoy/DR4dYG89AUk0sJ4pPdVzjs88BHYU31AcRFfLtSb+ZTTUyThOi+sQbay3JeWcmzbX0cU+DQFOYqR5a0XI3PzifjDDt3b1daUKj1CBY1be2g0zbBBKsyyagqW1wOzVVSwX3KlvBFcq/WsaTllccHu5q4zZOXom5bqu6XabHbHDh6ug33112laehAXpfPFPz0Y1YXeLJNA5W0ytWKo5UV6wcKU7meROTJ8hxekspNTT1E7tCJyGoTNp2jfb5yH0Mg/URwk1d2M7kd/NADTKPN9OqNUxSh2X9qcdbXp+w8Cha5ck8o5Kh6Kh5ILmiONlOC9auRbCBWFik5NDTmW1Ulr+dtkNy1SXsqRKo0WXlHBRLJKeDWPVFLBTyiSbDiMknYvMXJK7538OHHaue+fP3vVHsI7aXdGEFqkMg33ps9mtwS8YupagQcQnb/W/2ORhX5HHsTxdpUJALSjjyvl7ocyR+6XOrDobul5IvLNTCQxbziX3X
 05uXQZ1S
 a3C/FUxQkO3nB6SN8JabQpdxB2za40e7mkHtg+zJDCOc4WKhLUguuiMiqt+ZNxNK57tyHNwh77UC+jzoBCpKiwjxrvZFZ+JJrRibBHf/4411rgL0f7Fd4V7KEuxgfMv22sL/WO+azQwXhUJMV6f+jhxn37j2mYplRRg0P0cRhW5IPSHP+Nebrm4FdQpBK49GKgMKNOTPAqLLHe3BUSbmN2CxO1eekFJHxwS5J01AKUNrHrz+d64308yIE/ew3akMsu+FhtKHM6lXX4ppUl2JQk1twijvLJgHrndoLB0hS2/zheTBxC3Xofaqs8QSxDtjL6nA3HxHCByVAvjx8e8Qf1KE6UicSORzCdoYIbwza97Nwnl0EUftuZIjXH5CuRbkDPa3A2JuXv308hBlsSrZJR3lzG/c1P04wdzcYS6d0cdkxqAMnw0bPsSjf3ToKgZqLGlwsLAIxGuS/K5TKtQclFryemC5fw3H5UR7GMfqlQ6gL138uWbkVyi/xzCRFz3QmxQxYe4S5a6JzWTl2WfYfn/tnSPJYx8Qjkgv3p7hLPoqmPiGw6ZmXUWcFCB3fPRQ6FPe2cSmTCzqFz2uIAK+VDT0uZ9pj1xOtU3cLW7kFOaHowz1g0ZmcHQhgD6zvF/g7GM0Bf1QrqZ4gkPgji2QOcHGRL9zfBTqVFgwR8T5xUywLbkR4JpEGWOu8MUIRusmzKwE1vNfL2UavMrElNYsY6n3ZMN2cqA6rrRUEiWLgF+v6788ZHZhBadlSEiPRZHY7Q98CjINPa9X80OfgmnxaFOU0Yd3CYKVuaxwiB+25pGbIebUzVE4auDkaHLguU5e6eDMmgODpl8MoPfvIlCzSCz3kBwsPpDL37DAGYUTume6bcShhiay2qnTKh6SDj+Fj6kgDoNXG1Un0yRqSAJ9uponXcrTHMxNvYdj7keFLrNvVXnA=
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
- [Low] mm/mglru: commit log wrongly claims eviction callers hold LRU
  lock
--

commit a5317d3a157c2dedaaf6eca7c4f4d2e09112b99c
Author: Ridong Chen <ridong.chen@linux.dev>

mm/mglru: skip the flags cmpxchg when nothing changes

This commit skips the try_cmpxchg() on folio->flags in folio_update_gen()
and folio_set_lru_refs() when the new flags value is identical to the old
one.

> No caller relies on the full barrier that the locked instruction
> implied on the skipped path: the eviction and isolation callers run
> under the LRU lock, and the others (page table walks,
> folio_mark_accessed(), lru_gen_clear_refs()) only care about the
> resulting flags value, which is already in place.

[Severity: Low]
Is the commit message accurate in claiming that the eviction callers run
under the LRU lock?

evict_folios() drops lruvec->lru_lock before shrink_folio_list() and calls
folio_set_lru_refs() on isolated folios before move_folios_to_lru()
re-acquires it.  lru_gen_set_refs() and folio_migrate_lru_refs() also call
folio_set_lru_refs() without holding lruvec->lru_lock.

The change itself is still safe since these callers work on isolated
folios and do not rely on a full barrier here, so the commit log could
describe that instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D6


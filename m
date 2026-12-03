Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58D0C606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URhEy9mt
Received: by kanga.kvack.org (Postfix)
	id 5C8686B05B2; Thu,  3 Dec 2026 17:18:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 579B16B05C4; Thu,  3 Dec 2026 17:18:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 468096B05CA; Thu,  3 Dec 2026 17:18:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 111916B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:18:39 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 84C67C01AF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:18:33 +0000 (UTC)
X-FDA: 85504086906.12.C84F2A3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id BEB3418000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:18:31 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=URhEy9mt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796336312;
	b=xGlZvmK9QCiMc5stRb+PaCgs6kViOktF3PhSfanXn+zIljeYJQ2wUNSOZwb5DzLpMtgiFC
	QOW3ppgzON/C7xe9qaLCBOZHCDU7AvXn1abj14nE3XGnli0T7C+rV7sdVExtBLAo6f4n26
	rgVErR7dEhtv6GhFuZFKz5s98GQe+IQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796336312;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jBqLHmpp60XppxD9NeK3D4bWHbdcG01Fk1JpjSxqalc=;
	b=b0DrO+yjAdkRGgfmYjunKqQkIdstgnCi3GQZbTRwMiDLdWlKgfrEXnFjQ5Pv9OwpzMIyAE
	dN8tw1v+41pOvDKnlqSQ6i+CzsPdZIzzN97etyEoLKIFVidAcK+zTN3eQQchVygLQLREiU
	TVQMZwzHrEXHTDsRXLyA24RCvngIDQE=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=URhEy9mt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E76784447D;
	Thu,  3 Dec 2026 22:18:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE5A71F000C2;
	Thu,  3 Dec 2026 22:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336310;
	bh=jBqLHmpp60XppxD9NeK3D4bWHbdcG01Fk1JpjSxqalc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=URhEy9mts2NpvkqLIpHgZETD75bxMxo9uU3s+f/3MapAXDdSSSf7KrMbS2GiiZ4t5
	 XqDzNEAh284GprmT/husm3UUBsZGPRrHlZBT+0/H0FFCAWg/SU+ZiRPZ2qrvn5x5uc
	 NKNvXFPduznBrDQ+4OqDRkZ8Cj0wng1gMPSCqAOFihURPx7zdWibxhkFaujTVzQ9co
	 3Sopv8pxd5JbTGhxRLqyOFHrEzX8bY+ErbA636Y82OyhL2t8WnPIdK5m/I434f9S38
	 jnbCqFzhml49BcEGGV8rC+Ywvzpf4yBcTut3VBbKseX2PF9Guxzc427+6sSfC3PIdQ
	 +dwQ9ZRhmGB+A==
Message-ID: <sashiko-outbox-248736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 18/19] mm/mglru: folio LRU refs based active/inactive
 number accounting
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
In-Reply-To: <20261204-mglru-fg-v8-18-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-18-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 22:18:27 +0000
X-Stat-Signature: uj8trw3ij3dytzp6whnkrsjsm4q39sh3
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BEB3418000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796336311-947171
X-HE-Meta: U2FsdGVkX19Ic+MrYSlW02jhc+3Ev1CJizhPtjnVG3gya8VTL9xy+g6K929rV1M0ja/2ljbpdLvsR18vhG9kbyev+IzGzpVofHsysWVBOx+QXAx3fQ6UbA7axDhT0Mej5ufVRhdxMa8+5RSKHF8UVPWy7olf3Gl1R2RAvpWpWR2buO8hqF2lxa5nyNOywpCB7oJDiO+hi12QqUBd9EPwswmb40a4rgX0PGxKZg8Ux/rR5NYT0s9qmKULSgU9WYDqOXks+smwebe6K5I07ieh9kUWE9JsiiKI99JgrOmFGMdMaDDoAJSkt2oTrXY2ZRFLVsX8iJJFa3//i0AyS80925jTyshiz9NKgFrTATlP/Wa05kIxTp+sBrZR5FnhEkcf/m1H4LWplcl5sAsHAouO4uXQ8g1PCNoX/IDiIlDQsXUNz1jeTu2mu2cds1+wh5mseFpaHvr9MZVDm9/yQe1ASozwq1250mSbD6B1UhsxvX1oPkumQJ1+DqTmtYAmNStKeqrBjg/tz/d36y3jcVCyd3ECXmA0S5n1kSYwt+D8lWCPIwcqfW3PemWcsQDMkLWce6ndmxpxOHrYXVqRCNDvYLvKmAjFBLJC4tJK12m/AEVhkZc+Q0AtETG0V6Yf8iV+jTFy8xiEVWF2+yBxOLTr/RADabXCH6eniRL87ssFoNH0ONGYd67xbrSc2V8anJG/SWVyH81X6xfTRIc8MtU8NQqrVPdJTWh86Hpeerz25YQeuEsnVfdhhVviySFTqEtR/KjrqYvhMOgdOFia/hQq9MgEbWbz6vqMSwCH05y58ddlqAYngPlqAozQN8BHuYPhnyeWE3fU5lMigfApf4PxaHBCI/VBqlpsZd5dMrZvp3NBFyvcX31kqc406lIbwg8FWCkbXSXDc5nf7zHkYD+ospxJ34X7noyVRKsIk3MTvZwvZV9J0irmfyQjKhLfezBa4Q/SdetNGfD+bpJ78YA
 9Idun+um
 43raZm++dXbpFl9S31H+6T4Tc6u5XE11dCoAPHGOIj6M0ihR4NHV01CYGX7zRSLleb8rE+QkZ9T3b7om+Rf+64e0jLjKhrbwiQlPP6cJyUm3J0IO+vgxQ3htvmzUDvBon4CepXLm0ha3AEz0jPHiGZiQNfXcis0ergHhD0JouGrK49vDE93ZDBG5w7md8KhRQMvPG7jnotQWTAvRGgzkPY1ZBhghL6Y7+troGWR13HNUEICK5UX4eaf+4wkEfHKfU26E2JKalQFXUw3HzxZh7VCu/FT9AtxILY+lAA8/qdtvk2bsXlBBT5AJ1fZ88uhOA742eO8LNQ07MzG39lnwfu9EiyJVfmklTg8iL0+zt94dRJ1aNIybPVnVfKRPL29p92D7xzViNDYSa54p9arx5VCRr2w3NatjiHiPvWapEf9U0yXhkXwVtQ7CJcdGGQ+4zSWpmwI1Iu6BB9LHe+SGcZPS6pi186WuA5BnfWsv33qHCcHI2ZMNK8+rf6OBouS6zZa+a0N7fM4gmG4QBG2J39EDyHzXfiUenjIQxr/n1+tbVRU/k6vQ5ZfSQdC3t5bdhWv5swrhse/+ymjYVlK/J6ksbbXeOWZwAP2RAn6edBnfUOCAuG+NGVIpqSmg2HmAoIe7+lO/gUhoAWgTe7yXNoUKfcLlEiYgy/ACRDXusiCo9yV6XU8xh+v3sb9S6Dk43GpMfIPVfVog0DO/L+kdQhkx3orkq6IdklHcm0qbUDHeEbbgF1cI8y4gco6o4ifUow2N7nrjF8rljJlj4JsLi6r0elu8y2nfIKvV+RudTuxcQI1VhxqLH85SY6xze2C3emE6htv05nb/V4Bq64wfJYAYeF8pmEj8YKH/K7XtrTwUtzMF7ikNt4rYIy8BQyDqocEkoMbQaDqES39WB/+wfn9jym1lqZ6M9BpeW4+RFRdNNfHXgvP75BJ7sAry/9umZ6AMN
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
- [Low] mm/mglru: MGLRU and LRU-refs helpers remain in
  include/linux/mm_inline.h
--

commit 70cce79e82aba13eb665d2df32d86bad5be87398
Author: Kairui Song <kasong@tencent.com>

mm/mglru: folio LRU refs based active/inactive number accounting

This commit switches MGLRU active/inactive LRU size accounting from the
generation window to per-folio LRU refs counts, treating folios at or
above LRU_REFS_ACTIVATED as active.  It adds folio_reset_lru_refs() and
batches active/inactive updates during page table walks.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 51e896d4e07bb..e198456e0607a 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h

[ ... ]

> @@ -322,6 +342,12 @@ static __always_inline bool folio_test_workingset(co=
nst struct folio *folio)
>  }
> =20
>  #ifdef CONFIG_LRU_GEN
> +static inline bool lru_refs_is_active(unsigned int refs)
> +{
> +	VM_WARN_ON_ONCE(refs > LRU_REFS_MAX);
> +	return refs >=3D LRU_REFS_ACTIVATED;
> +}
> +

[Severity: Low]
As reported by David Hildenbrand (Arm) on v6 [1], should these MGLRU and
LRU-refs helpers move out of include/linux/mm_inline.h into a dedicated
header such as mglru.h or vmscan.h?

This patch adds lru_refs_is_active() and folio_reset_lru_refs() and
expands __folio_set_lru_refs(), lru_gen_add_folio(), and
lru_gen_del_folio() here.  mm_inline.h is included widely outside mm/,
whereas these MGLRU helpers are only used within mm/ and mm_inline.h.

[1] https://lore.kernel.org/r/1b88fc30-a3d9-473c-92b7-701cc563be1c@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D18


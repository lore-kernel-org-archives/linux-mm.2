Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC56A606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fAYzCgMu
Received: by kanga.kvack.org (Postfix)
	id 461856B05B4; Wed,  9 Dec 2026 10:27:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 439176B05BA; Wed,  9 Dec 2026 10:27:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 300946B05BB; Wed,  9 Dec 2026 10:27:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EF33F6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:27:35 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7C86080277
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:27:35 +0000 (UTC)
X-FDA: 85524824070.15.B1B5DA9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 9B1151C0013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:27:33 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fAYzCgMu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830053;
	b=ppsFpNW6bZymZW+pS+dZgdU24bkes6iMBxzKuNVE1NBqTYVc6Oph8Dglkt4qQCezDGGwNU
	F6THcUWsociLTfbwy9gcnrLSTUMiHcrQPZWeg33QbSE5Oiqao/wo8mB38xfU8gcrJ6AeSh
	4rfwLJpCzsafrf/M++K9IrR7FLScSHU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830053;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/3ladjGosBlVhz5Rc6CYWifNHsTUvMyf1RkGJVYH8oE=;
	b=Rzkn+1zMN3RDhKkYMwoGb/+aBh3FUgPdgBj8MB0+/d4mec5nspDNt+pQUnv2ZAawaxgNCe
	wgPp8xFvPHCBzI7WBd0h8Twb7SdYL8kDeEpFs4Ig0GVZXrTOEVo8mdUNzy5Jet05i33GNk
	vq6lljsLXHdoG0jeRPRR8dAfUwIduBE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fAYzCgMu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 332D062337;
	Wed,  9 Dec 2026 15:27:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC0B1F00936;
	Wed,  9 Dec 2026 15:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830052;
	bh=/3ladjGosBlVhz5Rc6CYWifNHsTUvMyf1RkGJVYH8oE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fAYzCgMuApF0BhVjkLwhlhYsO904qEbFBHRAEtPUQIlg1VH9GGJobgiTER3kPfvUc
	 H/pcKPVLzmbiG68zUEnyoxdfhbAKizpzHmysDVWzNAUIwjTnSWZqaHzDyGGhEul2Tv
	 3WCzs7hoKH5rhmOMwcdo9nINbvdfe3YFWfBqTaMPCbHvR5Mm4/bccDkApBJ9BzFFYt
	 q/HGqytSi2m9RfkZVHHZfohsj5IpTjdOPnOtHo6df1/+dc/TNPo/EwydXFZhuZxdQf
	 vSpQhp1vNn8O6A8PiFtu7ciJuMP9euAK6Kvaq+HxzCqoglgRjR6qspTU4fuxLmAWmR
	 xJ0o/XLV3O4vQ==
Message-ID: <d3dd0725-fffd-4274-8f23-cc57d990e2f1@kernel.org>
Date: Wed, 9 Dec 2026 16:27:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] page allocator sashiko fixes
Content-Language: en-US
To: Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9B1151C0013
X-Stat-Signature: 6qhtgwgx6nhyyobj7h8nso67cugapt1i
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796830053-965688
X-HE-Meta: U2FsdGVkX18vV5iKupyQUzQF6SzKQr/J8KlbAmiopViJtZPHmPABaWd+2QsfRXX4657+EfcMGPIL9+NWJb4/w96+mSQXqckIHEY/ql2vROrd4kQuWzV7o6ROeXTKbmoH7Jo0W2NipM0hawVakueINP+2sTTz2kU9P6fHScBVRVYsSQNe9SGfLaFkCfeh5vs7JJlzYsQgagtNXC2vh3P1F3wDub36rGSOX06HNybLUc2Xft1ISqDyaxAfjzu/HdEMaDqVEhx3fkFkl4+jxIbfVhLFFKIE8Ti9TXhGb9/s4wqSyXe+mroyhpH0W+TEVDMd/v9WrwRKPEt1ZJCJpUwx2x+0TPJH+yWWy9vJiwKYB6Zo0sT7S9UiErb6UvT/mDROgppk8/7B3U9HV6aCYKIie4R05DDer/BrjNPa7ipQqne98zdt2ig0JAmt5GbK8dFMZe/lSr3BZMBulKyAw1v0QNjgXE3I4kE7LRcJYKvXUk98x2boNv6nOCSCFsHmjMZ/sXP7Lr2KjiXHJGkkdmIXZ2Ep6MFZzoY2dFDRBK1wfG2ewyAZ/FxKUrohIPf0uk/Bf0goLSpXT9Zf7QipWIR0O9d8svIxcu66NgJED7uOwALtOHCPgMpmu45wytR5DkjtQo/x98HPiTKj+jLegyJUorujvtUJKMsYvEh7oYEQ9hUJPKIBiWMnPoVT9C3xdTTEHAoWrQ+SUx49J2qe1CwKsCcWXNaWlJsKcnpPH+BXx68JWWU8XraKjWF0DHt3lT5h7O0Y2xaN5MDLfUNHFDMDyeJh97L3e/5F4afSvAih0fqvol717Uv9WqrCa26HCl3Xx8qag1GwU6Zgrcfit75DoL9JKaT7YH1xULrd7AExh8RO2/ZYkFoXZG5eZZ94W+eCWQ9SYAMVBp1VodmB4m7EaO8VAREKbn+oNpi7ymcDFlBEfbJydpRorXhlq1hvvt1+Tq6+aYChVNhTd1ssOzl
 hlJsiVQE
 gqw88F6jwTcw3GdeTBVnx0rVLSqIw0aAn690H03Q/VrqFM8The6lANKOk0U+UmHfJ+p5mMx4dZ1hC8mquHD60bFmLRON/FtLtFW0bnm+5ouIujAnW4YbQyab4rEFQ05YTHBoCV9uoR2C+zwyBXMHekhWcWHg31urjDY05JRxuoBJRFEnmb5NqAJ89Y8+ae/F/U3g3Abue3K+u/uWxublqAF5PGl4xxhUMI+3dfHpo+ZaYJsA0dcNXkaxcmu9yJFb3+494UCkQXcovrxpxryIbHonXL1t5IqaiZRtJpWUpbk9LoFl2Ro5K6oAs1mFM9i4zJlgBnFQL0ENzA5xtMOhd93dMYypG6t4NXdMmqA+4vKWn1mC/txsDsScQGOdtD/1jBHgMa802+RN2OXsmf/hXh4D7JqObYhrn3ZC4zXTA5umpHst6NaHfVfHIdSbmoUjh1+nJ5PDzfoDTNiO+vOmB2nlemHL+1hJB9LdnmZHx2yju97fTGqha78qu5AxAzanZEy7J
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 19:12, Vlastimil Babka (SUSE) wrote:
> This fixes a bunch of sashiko-flagged bugs. The first one is actually
> not a real bug, but worth doing anyway.
> 
> The last is a RFC because hugetlb (and longerm pins) isn't my expertise.
> The changelog mostly paraphrases claude output and while it looks
> plausible to me, I can be missing some basic knowledge like "yeah we
> don't pin gigantic hugetlbfs folios anyway because xyz".
> 
> I'm including it in the series because it relies on the previous fix.
> 
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
> Vlastimil Babka (SUSE) (4):
>       mm, page_alloc: use ac.highest_zoneidx in bulk alloc watermark check
>       mm, page_alloc: honour defrag_mode in the bulk allocation
>       mm, page_alloc: honour PF_MEMALLOC_PIN in alloc_contig_frozen_pages()

Applied all to page_alloc/for-7.5/defrag_mode
(some technically are not related to defrag, but /misc has older base and
there would be conflicts)

>       [RFC] mm, hugetlb: prevent allocating hugetlb_cma folio when pinning

Dropped as unnecessary.

>  mm/hugetlb.c    |  9 ++++++---
>  mm/page_alloc.c | 11 ++++++-----
>  2 files changed, 12 insertions(+), 8 deletions(-)
> ---
> base-commit: 3806131a4d9532557d7c57c8e5368967f07bbf22
> change-id: 20261208-page_alloc-sashiko-fixes-a37e7763df5d
> 



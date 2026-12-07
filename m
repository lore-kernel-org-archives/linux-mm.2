Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69A6B606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8jbWwL7
Received: by kanga.kvack.org (Postfix)
	id 8E0AC6B05BF; Mon,  7 Dec 2026 12:52:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 891E96B05C0; Mon,  7 Dec 2026 12:52:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77FDB6B05C1; Mon,  7 Dec 2026 12:52:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0BBBC6B05BF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:52:55 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A0C4C1A09C1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:52:54 +0000 (UTC)
X-FDA: 85517932668.25.580CC94
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id EE88120011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:52:52 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A8jbWwL7;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796665973;
	b=f3oEH0KlrdYxrup2t3YAH0THgySFZA5Tz3WOt4xK788pGUEcn8RUO1b14qxHBkiTQLwBbE
	zwhnzUIlgiLNww2kK05Xs8S8osYUcEalNyPYO/I9BTtUFso07JK92b5srP78mbEEGZsCio
	oZR6QLFXcTI3CkhO9ttttmLg8JDJkaw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796665973;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GxMZQBKdwDAuu/wjIzHxeFLGH/pUB/VYcw7pSkAZacE=;
	b=nvfc9qGAQthkLZhNqB/axQwCvEAOuqyDqZ0UJiDzIqDYbbpGBcNTbMpi7YQ5N0uVUfU3a6
	tcSrV2S+OF11mCObW7cKCd27aikpAu9qw01STbS15u8hqtyNTIvRnca4xI7OQvsITqbd0B
	+AaeKufxuNiGSiMX3olqqLXUosxo5XY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A8jbWwL7;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 326F545406;
	Mon,  7 Dec 2026 17:52:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0732C1F00936;
	Mon,  7 Dec 2026 17:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665972;
	bh=GxMZQBKdwDAuu/wjIzHxeFLGH/pUB/VYcw7pSkAZacE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=A8jbWwL7zEUKOaOttW5/ptBP2npmvw116SO03fJewJBnZz5b+D05d96IxImqSS50Y
	 zCWcEoTAHkl1aZe+SLquE83WPn4sSarCqAMsRfo80pojTYpcibVDAelMrW3/YRbCp7
	 P7gV8s0hgmoHOukKJDwcQXhVkkammo1Duf7h4/nvQKEj5By/9bEeyhbLjf7Zhwor9f
	 tUKfo5wGZ/f1RhS28mHnT8vyDzvMDzxwkjbbJV9UMFaZbLn3OZHTyx+ry2eZdtRlHl
	 sM2k2FPsgkM2WfogIitAo7+VB+wXLGXnUDogxTgX74Qzy/Qnox8MPex9XJb7lo2NqH
	 KZwlHO+T29keg==
From: David Hildenbrand <david@kernel.org>
To: "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Mel Gorman <mgorman@suse.de>, Peter Zijlstra <peterz@infradead.org>, 
 Rik van Riel <riel@surriel.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, Simon Inizan <simon.inizan@arm.com>
In-Reply-To: <20261204-wp_reuse_cpupid-v1-1-c56ab5b5d79f@kernel.org>
References: <20261204-wp_reuse_cpupid-v1-1-c56ab5b5d79f@kernel.org>
Subject: Re: [PATCH] mm/memory: don't clear the last cpupid in
 wp_page_reuse()
Message-Id: <179666596765.3708.2525987038528509542.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:52:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EE88120011
X-Rspam-User:
X-Stat-Signature: 4oexexm8csqj7r9oqcowhk84bxhaphxk
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796665972-869636
X-HE-Meta: U2FsdGVkX18Yx0lvvr1llwwme5MULfhVO26PEPSmKYkcpQvXIFfXr2F4HdcMtNpoAXn7KWQQjzlpoybiLQUVQN3xyi4efqAR57CAkVJmOsd7OMkn/9/xvH1fIimyTDh6GiaE6/amtj8WIh4zcG9wsBY+gBVfTcG40pPvd2QmqCmWgG69Q1NB7b0yd4yCa4zVkSjl0x5/KcltINfyj5cSVIc1nOS3seDm3othfjtcTnFEBfzxbrgp19UMItZ/xIZJwt2G1OaL234ZPPDNUVyFssv/665FeJxikGsvwqwcm5adHNhmo+KNguK6/aKiHWNgczfbZ6/rc8RPTR/21Y+HKy7M5LZ61vn3qsNlGaqSBkEiQnTC693IhW014gz6QGLzjUureyl68hLfiQzufky2lwTz7Suks3epKdldWCy5KukpVb3XxP4P3CdDBtSlt6moMRS3qQkbg+7rEyPm1Uf1oVJ+XGfwCU8TWancid0nrObRp71LeqEbDdEK/zUOUkvCDewkc0XP+K4d0eAIH1bhGyiibGyiz+bk2ow51Vv7fgbI9WNj25toFNvfUtF4d+sK/mEXEpD/PXGmrA0GukWxO0XjYohZ55o2kvDchfMnO5WhyXWdpVXnLXk+JXj6lWIPZDxxk9BFETr+86fMwcfANh9sXXRJoh3ilOWAWi7TlI4DMVvKbb6+AUl08RHK49iZUVQA0BKKS9w20v9DMOwKB3VOJ6UQjfmwEauStby39b90IL46PRQPAD1QbHUDKs2D/RiqiDEH2NlAh6o14WSgvhT1VvQY3N/lnxq0IvwwO/hkQq1KOQBEmCdZSJLlyvXlDZB8KjNqDYLqCKv3LvlRIdMC3ToPPaVZcjNPrjPMB51KQME1onul9PWEIJV5KVfVt0Y2wELgcpsvVcUKgjCe2WXnPwNMxFBsoPP8fOno1R0PuI05R7lEgwFiE1egHQmosZNahfaRNTwwOPRkCFm
 aCUejVKj
 y2Zdi4tyzmiN0T+CEW6GToA+vM+F7vwvAJpPGcMOjtLC205Pq9+TEbpyFvqqGCygaZTTcwgXjwq23g65103xzr3+405ZZS00/VOSIb2fTxVDboGzDvhw9Rv5dqfsKrVOehObCMg/cVpVK7KgYp8UTlVkzYSrISb+dyQ1U102FTpecSaHsQVEb+zY0HSBwxNXZ0KqSxy0UUXp6WsNuNLTX4wNvTr4U5m9eu3C+gtWs8l155Vfo2pYmjpxhAUAnWjtA16dsF96fAXAvbuzRpwZ6T6uAJx1GQvDPNiZhlil20FZcWNVGNSSmeMt0fNSUUdNDO+n/P3jDRPExO3OAOG9AWICW/7e+mzrNR0CVj2szlJtV/RMYbNuuxksgqgJIRaDpw+krDue53k+5Zf1iowmYHhXQpwZNPVsoyWih2jQRM4RqcxxLFloB9rhNxhZyncjqvPrqBWp9AnDKXxFCCvLMkpJMd5qFWBF2Z0aUdkZ2R+tVVwkvl0B75L392xVdNMCCxNcgQ+OPVkDetbjnphtCDiMbHXJqccUL8ZRrV59G3nTssCknv6ABJw6SOqVx8xymTydK+T+BnMdBW6ajjhmOVH0xcQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 14:29:52 +0100, David Hildenbrand (Arm) wrote:
> NUMA balancing remembers the lower PID bits of the task that last triggered
> a NUMA hinting fault on a folio alongside the CPU.
> 
> Since 2013 through commit 8c8a743c5087 ("sched/numa: Use {cpu, pid} to
> create task groups for shared faults"), we reset that folio information
> when reusing a folio during a write fault.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/memory: don't clear the last cpupid in wp_page_reuse()
      https://git.kernel.org/mm/core/c/d3930b01

-- 
Cheers,

David



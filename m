Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21100606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrfsPql7
Received: by kanga.kvack.org (Postfix)
	id 41D796B061F; Tue,  1 Dec 2026 13:16:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CC9E6B064D; Tue,  1 Dec 2026 13:16:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BCAC6B0650; Tue,  1 Dec 2026 13:16:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0CDA66B061F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:16:14 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4E0D0120FDF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:13 +0000 (UTC)
X-FDA: 85496218626.20.92AEF69
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 99AC8A001A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:16:11 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GrfsPql7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796148971;
	b=R7Rbol8tScsCG56fmEbDMT4SfwHFK+Lx9JuaZXMeIUiahbT0MaOG+RnRsT0Nv65erWMtk9
	+SGM0XWerPRRiayO4L5RKE3zZRuUlEXAWW2lcwOqJ6PtSCl29H2jtxEfWaHMzuT0v1DUqr
	JndhdIlOfiWVkhNhqabc/+KwdWhIh/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796148971;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=0CN0d/SnP0JN5Md8ohmAS0iciRe9aB6DJK8TEaO46AM=;
	b=7CRRaby3HlKO8CwSErd0faNIK86XvF55we6Rh9haE59FSG1fDRvdQ97TdGTrLPm7Dp0D3X
	BRBUSfsn+Im4BIT0VaZl99OyKJxvXH1VCd9Ly9Uc4uMsZecH5oxyT9iTXyyiIPL6SBv1sJ
	USXG5KqY+TfbdoYBsWEMtcdLt4JuRxs=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GrfsPql7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A688461D25;
	Tue,  1 Dec 2026 18:16:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3501F00897;
	Tue,  1 Dec 2026 18:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148970;
	bh=0CN0d/SnP0JN5Md8ohmAS0iciRe9aB6DJK8TEaO46AM=;
	h=From:Subject:Date:To:Cc;
	b=GrfsPql7m6KZnZp8LkZLEhuhZ8DAGTerMNktWfAW40z5Pa2EBK7gL3/m36AkQA6A+
	 5ixQ5jXTLGIQ6Yx8i2x7yh8f3AOoD1uWVUxDPRxa4jdytn0fF209nyZajP6ylRvEQA
	 986t0RBWIJeLmI/iv4/+oEHA/zpB43PjiM1DMIEGNnsyTkn1U0PArAh3CQkmaPX0Oe
	 sBFTr1GoGivcxtmn3gCXXK/u42G79vP1Mx5v4yFFV7XP3ffKqlfH2sLo+d54AeUPRX
	 Ms8LvGjBb8QdPcf/7IC4+EcvcAH93KldaAiRuSXve5QGILFYoaO/H7VO1op0o/s3hw
	 cyR3fgSrFquXg==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Subject: [PATCH v2 0/4] slab AI fixes
Date: Tue, 01 Dec 2026 19:16:01 +0100
Message-Id: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOEOD2sC/3WNwQ6CMBBEf4Xs2TVtNSV48j8Mh7YssErAdJFoS
 P/dgmePLzNvZgWhyCRwKVaItLDwNGYwhwJC78aOkJvMYJSxWpsSZXAeHWPLbxJ0yqtzU9oyVB6
 y84y0B1m51T+Wl79TmLeRrdGzzFP87IeL3nr/theNCkOrT956srYy1wfFkYbjFDuoU0pfMuYXJ
 70AAAA=
X-Change-ID: 20261127-slab-ai-fixes-a0b04d767c9b
To: Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 stable@vger.kernel.orG
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 99AC8A001A
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: axr89hyzxno7eed75jzrbo4dzhkjtzb6
X-HE-Tag: 1796148971-121084
X-HE-Meta: U2FsdGVkX1/qBys9VtyVbFRYfDBpM9vW3Q8O/gi2cW8UJeSm/vNNS9yiObyNuiR8r3rOwE/I9ic24s/jQ1zksAvGf34HgUJBZR+/O2DYCGMk2WFy9TJsu58MM/qnKbLQP2NzxmVtZ1oPwBOdgV4yHA0F9COWBssEFRKAxa2gOUbE5pAxSIwBerrHdRxL3Z7OpLPlEaelqXXLDHdUsV5GNf0Ef3gnpqU8BhK/SZ3OM+Mg0Pm7771hPBECFxuCZvqU8R+4tsizr07O5zWd4fxgG/7LZI0edMKnHM+a1iP/1cr2SqH9Pt6rOYuuDVl8P6hvtdxjdLlkH7aQ+c+cKHXnbWYmKlpaHH9M3fTXQ7aL0ugL2DHDR28O6sIRqZL+Pq68KZp9/017CdsedOGNwuUA9+W48BTS8achf3JGtRpKGxv+donP79pF/dGT3cOCDzG9X/RUL8va1kdWNmq+Z2eltulgpwI465RWwXJHjdy91uvlEFGhYYApRAJGPg4TQk12HyUgFWx6SQ1dKBdWwmPIIdpv4VC01xxoQ1277X/6gS6uIo9UNZla9HUq0wmIISlHISgL5/jnh7wlTIE2QjkN4wb86IUTtYFhwqG2bF/XFC85PNTNWLYFDP+fjZV4trGBFk+QFQ2LkyxbWQa3Pj2DXSbFjxdSKBziQ7tuszodaKGsMFhdAZsmZK3m1Ro5LwtG7e7JZsPwNeS5cm0wJqCHwwUB9tKe86KhaKwZn9WP8zjwWEaOu/FqiklUZMUCFl99Ou+oG9wUYcQynlbPa9Q77aqQafzGa4ERgTy/SNyqCv0Fe1AKmZQ//Idkn3IB/CyxzN4XJKPdgLk8Lr2fKaRCIKIqnmaJa0WBo2C+JgRnK6VKa+Z8woJJmAhP4mNSSOwnNcBhkO+XdcJplkA58YR82mimqxHDuyd+FjUu+TGEt5gLU3CdzsOm5uXGNxpkh6vUa2o1N4kG62/sjVJ3k4M
 kmTrJutP
 kyzu3bLI2AAWJiX6Ty/g0+IkVTbDRuISUzBPvTFC1x680DK0T+/rFayUTHr0N+BVYNPx/gU1hnMM8Y2a8B5OgvZAK4nLRWmAtWHnu5JfqSutjX8zr5vnLOSsZN6hnzIJ3mbhhaE98giQKbkln7LZQmyQMI7D/edqdvqAiyF9KLm7UESZPxeGIsEcWYVonp22cquyaRtfRSzxq3IS6ZnCivau+eEvMEC3QuExVI2kaCgtdgMc83rsRGC0NXVRwZhsFUkjx/b4WkOcpyynmVjG4ow/VLygON5tbiu+RDjlltNUK5AuD4zVqEsJK/kcQOOx6JDncmW/pQiCK5JolG9NTlOQ6DzwsWf3bifnrvi6D85MriqTQ4AbQ4I5TYHEPrPaP0cxaXdNkWALYXgPMZXbhuns9plSGoELqDub0noi42H/z5E7mx42Hul+fK0CmnOSDqC3rYD/6JkMh0MM17NfaQbN5ePx5ivXezSMKBvbWP3L0B8EY0QPHFRWbHcKQokPzXVcaweYE4fbUg6OJOpIocATc8CCMfEDpfAWxeMArdrftIng=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A bunch of fixes that are marked for stable but not really urgent, based
on patches from Chris Mason, dispatched to slab maintainers by David.

This batch is based on (and intended for) slab/for-7.5/misc

Two fixes for sheaf refill with __GFP_NOFAIL allocations and sheaf
preallocation. Those I've rewritten completely compared to the original
proposals. May improve slab behavior a bit under low memory conditions.

Two fixes related to the rather obscure slub_debug=O boot option, which
can in theory negatively suprise someone trying to use that mode.

Nothing of this should be an exploitable vulnerability, really.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
Changes in v2:
- R-b tags from Harry - thanks!
- Handle more __GFP_NOFAIL creating pfmemalloc slabs more precisely
  (sashiko) in patch 2, partially via Harry's suggestion.
- Address non-critical sashiko feedback to preserve SLAB_OBJ_EXT_IN_OBJ
  in patches 3+4
- Link to v1: https://patch.msgid.link/20261127-slab-ai-fixes-v1-0-cf13b6be6692@kernel.org

---
Chris Mason (2):
      mm/slab: keep caches that drop debug flags unmergeable
      mm/slab: clear stale layout values in calculate_sizes()

Vlastimil Babka (SUSE) (2):
      mm/slab: drop __GFP_NOFAIL when refilling sheaves
      mm/slab: handle __GFP_NOFAIL better with prefilled sheaves

 mm/slub.c | 75 +++++++++++++++++++++++++++++++++++++++++++++------------------
 1 file changed, 54 insertions(+), 21 deletions(-)
---
base-commit: 152bb61a6134d1d2b736cead67f653ce57ba559b
change-id: 20261127-slab-ai-fixes-a0b04d767c9b



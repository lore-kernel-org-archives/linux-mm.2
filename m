Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48BE2606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JaeISw7G
Received: by kanga.kvack.org (Postfix)
	id 6F66F6B05B4; Mon, 14 Dec 2026 02:59:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CE3A6B05B5; Mon, 14 Dec 2026 02:59:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 609B36B05B6; Mon, 14 Dec 2026 02:59:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 42E2F6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:59:02 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C6BE7A874D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:59:01 +0000 (UTC)
X-FDA: 85541837682.24.7185673
Received: from mta1.migadu.com (out-64.mta1.migadu.com [95.215.58.64])
	by imf26.hostedemail.com (Postfix) with ESMTP id B1164140004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:58:59 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JaeISw7G;
	spf=pass (imf26.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.64 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235140;
	b=DKIVy0axmJbL9m1/W4fSVQydbHKIhqdYEZ8cMSM36AtHx3w63ISNGCtRabaZO+EOzTEz+h
	EaDQTN08zodE9dnH1rJkSpNFcZiAVTbaFGGxLBAtylDJto9/YmUc9YMX/NANdXQhaaK9IC
	+3jpjugpU4zlLzj/C5nSXBORAMd/4p0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235140;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5UUJ+/jh2QZAE+uI/wPjRGmm8UvlQMptcl5NLhGL8LQ=;
	b=CkpmflFIvG6aixUAJZ0FlO9fLUAWlX6dAHExsW4r7ZeNgFUdX7A6Ho1iyXwtryNO8ShH70
	w8BOGbRVjIzGICPhu1PkBdEUrsH4Dp7ANeu7+5LkkrEbJ8j5a/mUOh8WHlP12NKZ47ZivM
	Rg02WVEkCaPft/XcHfuRkRbPYpJperg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JaeISw7G;
	spf=pass (imf26.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.64 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=k3kgtk1n/kxJathndE2sw4/ZgkvQBwWOFDzF32NRc9M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797235137; v=1; x=1797839937;
 b=JaeISw7GiJkN51jWTi0loNl/0wKptbnzcTugvw8UYJW2adr2/xsQScKnze0haoMqCBvH9+ow
 pwQA3Hge7kJpe/D7svvvOsGHWf12hrW5TI1eqWsTLg+zpjFpiua1lwwp+WTdp/+hTrbGQA1GaWz
 kHw//H+40YC+K5PVkWXrug2g=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 450f337a661c823e;
	Mon, 14 Dec 2026 07:58:57 +0000
X-Mizu-Trace-ID: 450f337a661c823e
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Down <chris@chrisdown.name>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Steven Barrett <steven@liquorix.net>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH v2 0/2] mm: vmscan: fix MGLRU reclaim scan accounting
Date: Mon, 14 Dec 2026 15:58:15 +0800
Message-ID: <cover.1797230276.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B1164140004
X-Rspam-User:
X-Stat-Signature: 3ym1w341g4hdcr986pfjauxomu79ob3g
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797235139-484303
X-HE-Meta: U2FsdGVkX18nbo+suk0HhTwlV265MsWGlQh2Md+Y+xNbeBePqKp34ntrZbWmLD/oH6b3ns7o5kqLQRG7HXb2iPqLeXkRcuqnT7JpjprHkfC5nfaH6ncp9jfJPV7YmYGHu1qwr4UgKNQEodespe+vg5DgTRD3R70o1LdbW0z2YYMjJFDttGYiUbilEsU9cD2QTGH9hKPTK/p7RZXaVdy0LgdiLz0Kjrz89hZmXHrbN7YVA2Qm2Pog+mwx93BJAbEfVCaCkpZpG+xsto7AjnBtpSHyDItnGJ/vv3YSrKHhirFNdrxp/DvziwOVihsDUq0gR3H0CrSCxfGRgzPgw1erSlPdstUBQufw1BRVxjukYSERG0YZRGX4SpfpRFz+lNjF1SPRnEtVpGrbvSJI9WJgB1zidAQNx8Bwhcx7FuVzwJUd0jNfVBLa5LJxSxvSN/Lcb/7cdlnstAo5H0MBRmDQdmfH6ae71ZZpqDC7ziSWz1iBEQ6vIaaR8DFFK42TK48U2EHwiLZviwOUWDvLP6rt7JYem4vmeAg3qkA2V+Zlpz4pqDzjiQnPSwvIV5dXh/7RRrzNpD1R6s85isuKRqaRoqqnmodxKni4JwV/3rPqCabSw8fx264ZZFz1xe1DDdwQk8ZK+Se8ebTbDIgvtQHc4VkSx2z4s8ESekJ6CnX0KaUraAfr7CCuyx6wokwGFZJCd8q56GbPGW3Z5NY3CGLYZ6XpuurKRGUW/5ux30B75JFVVtJJN6Q3BDOw/+RNRHWQ3i/v5Q29PcS6NZTMIR2iZT7iY0kHhv33ma/tUju1BjHMCPcJf4EP0OrK1uWo019IXaAsncD+uE9iYBajcfPbukaNvnPT3+S7y0xd1sgXWKtqEZuGY+9JjrmQa510qK4JyPqV5Cumx+1hoZyP0kloKu1cqBT43+lq56dLRMeX2apGt8LcqBH5ghMe20faEqRMEPzcTNEYwoQSnkysKFB
 szqi2qas
 uvwTvmGwdEIKYGOrrfO/kHfM0y8nRIoCH60DHn/b82c9LDPQQUWLrYZCobr+MMQhqGnDRp+1JgvWIy1hzdCqVkKNB3zyyWMnFNR/Ld6j7HofQ4X0D1ozFVLfqgxC+Z6AtP4dsdILr35ffMbUC73p2LC/v+oMCcTfbhNkoRBQF47gHxXdQ3HroBwUSMQV0jNe5fZjwQhj4BcyABfOzJRqjMoHKdqFhaohCkdZSgS33XFP297k5zP1OlhSkr3/f5+2n83muDPNANg04Rh7RWNwqtNeH2aiCjceAHIgqpSZfFiKYoca8/OivGmbk8TFj4gekbmnB3rceA6at1Af8ExS2wYv15C4Th/1FEEWDkJjTF2/aYhD8LCcX8LR7aU18DersFUw1bTOQsvaOat6uPe9L6TdVKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

Two independent fixes in mm/vmscan.c, with different Fixes tags; they
can be applied separately.

1/2 fixes an overflow in apply_proportional_protection(): scan *
protection is computed in unsigned long and wraps on 32-bit kernels, so
raising memory.low/min protection can increase the scan budget (with
scan = usage = 131072 pages, protection 32767 -> 32768 jumps the budget
from 98306 to 131072; correct value 98305).  Use mul_u64_u64_div_u64().

2/2 fixes scan_folios() overshooting its page budget: remaining counts
folios while isolated/scanned count pages, so a 4-page folio is fully
reclaimed with only one page of budget left, exceeding the debugfs
lru_gen nr_to_reclaim limit.  Count remaining in pages, deducting it
only for sorted and isolated folios rather than skipped ones, so a
large skipped folio does not prematurely end the batch.  Large folios
that exceed the remaining budget are still isolated rather than being
permanently skipped (the negative remaining naturally exits the loop
afterward).  Always return scanned so that callers correctly detect
forward progress even when sort_folio() consumes the entire budget.

Changelog:
v2:
Drop delta <= remaining guard, only deduct remaining for sorted and
isolated, always return scanned, correct Fixes tag to af827e090489.

Hui Zhu (2):
  mm: vmscan: fix overflow in proportional reclaim protection
  mm: vmscan: honor the page budget in scan_folios()

 mm/vmscan.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

-- 
2.53.0



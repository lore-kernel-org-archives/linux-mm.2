Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB248606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbvA1kRT
Received: by kanga.kvack.org (Postfix)
	id CD7C16B05D5; Thu,  3 Dec 2026 06:42:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C88476B05D6; Thu,  3 Dec 2026 06:42:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B78A16B05D7; Thu,  3 Dec 2026 06:42:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 86B226B05D5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:42:52 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 215A416063A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:42:52 +0000 (UTC)
X-FDA: 85502484984.10.51F4C94
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4F063C0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:42:50 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NbvA1kRT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298170;
	b=G4VqzHS+ePvT04edJrB3WQ+Z0cYe3EtDyrlXy/44zjqlbF2NBI7sdxCUwrnEGVRvpB9mVF
	UnfuCvksDOTeTrYeGPsmk6Ai40m+FRkFvHCSUq/TzcQJtv24xNtL0W688mXGX8mm1ivZ+o
	DwvomDBWHzhSFAMFYQdeCZmakRXU/bA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S1WjgDyi48GfByx+3khLaAqVFtChzCMum2jdBZPs+go=;
	b=YnTE2aio0omLMT7elBwxWtXC4Ikm17uzZpplq8q6E9rby9hr2TLmINtbSRYEdJQztY3v4q
	OTxENSnRoyKtLZKlXwKvIui8RroGnaLOddasjYpyGJwn/r5lmy2/Q+o9ZqI2giMyKHmLZC
	9MSd6bw0RDc6WdpcdmC7ppDeaLeKvqg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NbvA1kRT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75115452E7;
	Thu,  3 Dec 2026 11:42:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F89E1F000C1;
	Thu,  3 Dec 2026 11:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298169;
	bh=S1WjgDyi48GfByx+3khLaAqVFtChzCMum2jdBZPs+go=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NbvA1kRTSksvW3Dp6WPwH0R1yLaXGD0tVLwsqf4swwTYYcEh3KTWhbvoFlEKQR2jv
	 E+qs2L6UBwob7/ILXaI1ytLv5o+wFjPpeGXXsDHhzcqf6gRZXAyDbpKZE+41WWq0e+
	 yenUr1f1IwJJCR4RtpctPWAgYBi9byEoY0x0Q3E8pRagAVaU5RQX4pWc1H5ELKIhxR
	 disKOuvFzYblW/qQng3tlacuN51KBOHsbMA0GyWX0O9L7UetgNGdNiarW6uAkXhOs6
	 W5PgSP1jWbzjF5WAFyB9XwrFRB4b++0U3Fih0Rk0/nYtw3XAtUncfwVDnmwUen8C/g
	 eI/5gKQMMn/fA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:43 +0100
Subject: [PATCH v2 20/35] mm/hugetlb: don't zap non-present entries when
 unmapping a folio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-20-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1920; i=david@kernel.org;
 h=from:subject:message-id; bh=nMEW2YTap+8rJF7UkUT3IMEXOshLb0uGQpyK3ytQDoM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2qYIg4Itkuy9wvIHzeMaLs+58Ss48F3F2j8FrQ8Y
 nLyHnNoRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABOZqMjwP+d0Y1mwsVjs4UhR
 yQhHRbdT8tIrDC+x32h7I9lzw5TvCsP/wnmaU8088yV/fey6rBKUYmQhY5pm36EsWizFczzBlZ0
 RAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: wim893y4dpqwuqs36i67c93t9nqgtqbk
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4F063C0009
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298170-100493
X-HE-Meta: U2FsdGVkX180Xpf0zQ7VB74bHElR0Bv8dfTAuiP8fIIyVqksFiVPpY43TtbvtwV6Db+jr9Ol+fk3MLaL2ItBpZ3K5Ef9Hmw+SGuHJqs2TNDUPCs7qZIYsVt/uNxF8IfhyX4k0kaMVxLftqYulZov3dVXYIPv3oO8cBFGwgFrBSd3FP/BOuAIhFNPssT74DMaaQzw047izIeeFTosIDWitYdLllQiKjSd+9tWWpcFxmQgbxRyfbbrKPw+DnlEXoddLHFnHA9gU7k/jigOsw2QrhWRawN7ka++slFbTWUCDmxOWTDVi1SVstSi++F2cd75KHgjcDD8Xk9c+gGjwCP8wQKVrq/My9fSpPmKMCszMtDBVo76Lu3FpCwUuOuOelp55SnPIFG+ISERZ3wy5cxb0j0rph2jFVQm8aCcOiaFFW9FfvP5G0gf1H7tvoqY50Gly810NNGxRtAqLfw6vxEXi/x5PTSJ/vzk4RHFSm5hUkpZLBzhmqufD3H6hZZDNq65/KtDCgKpfElOkwqd3UORt2uAxYhiRXkxgI09ILbeRTK0uxrEO4F6b2SU+OVvqARpTCNqdS4UxxBKp5GST65w+vgwiuVIMCdOh/bSOaZl6uE7J+gYrZ/EleKoF90P4IN/Ob/4rAx8tajrQUbDaBZdkI4PoBZR8oFuGXX4QkErEip5n2JiSiz+HPnOd3ncSC3QnAwnMHW2eJqw/UwoRVSVrr/ubQ5LSUM+MWglLwINVudMZT+oUOFBKlvGTAb5k2BDvJxmWXUk1xeLBKSb/qHFd/X+Rnue5rMPsbMXp6cfdAYr/qOfj0YIr5dvIAO/YUcvMZDcKU5rRpys+Vd6dwpHJLpDCEpzc6yiVj8397youm9UP6JYMgdlOVi3dnYGY2WWgExgZMZIvvOjkb/jVpF/7ThvBG5wO9XTvPS22bKErHabVl7Eg47ibf93pRPqywSKB3f1ihuM77HOc3f3XeK
 XM3J+Wi8
 qZ2lnET7HwGseIKRCZha6NoGwCmy454tZa3o6V+dEzXS3U2rTn9R62DoBTUwBOd8PVDkLsKSKeiqz5PGwJoJJeeNhnVgq5h9DRcWhDKHcuLxmzr5CwMRZdDCXl+wkpPM1cwCA5ZG8L0LorT03oz7sQDNP5S8gPNeyYwUrVLCU8wtkp4rhZOOgHjLTy34clK7eLjNkMRlxEAGlJMoXVpHewTWxVrzw+frPwuBTTzUWgZw5+2wOIjZ9r3Z1zle8DYXiwVvJ6Th1by2+gw2PGzxqCLpA6Ctu/gRly33HJ0OL/g6Hbew8CfULHWOND4Zx0jqC0Jy/q5tWqUrc/l2XkDz6xcT+ZPfyYtG1OGGH2q+8byHbYD3un2R/lv3TGuq58XYEf2csLsfzFZtUTjekhJmfrjzbruwD2hLUhaJ6K0/MsfgthP/oWV0OWcRRdZMV7/xsvGml9fbfRWqHx2tS9fihBI6snb7iEb+NdvLGYGC2o1VVNu6uDFo5SmYZKSKmB8qkj40fjgIXtkfzGqg8RSmIW+CBzunHUfRrB1I0a9DY6vdfwWkar3+TcI1iURtVLLLtuCzeY4PPL6AYB8U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

When the owner of a private hugetlb mapping fails to allocate a folio
for COW, unmap_ref_private() unmaps the old folio from the forked
children, and marks them with HPAGE_RESV_UNMAPPED, so they get a SIGBUS
on their next access.

hugetlb_unmap_range() is supposed to only unmap that folio, but it
clears non-present page table entries unconditionally.

A child can silently lose its COWed folio while it is getting migrated,
or a hwpoison entry or uffd poison marker, without HPAGE_RESV_UNMAPPED
getting set. Consequently, it would not SIGBUS on the next access.

Let's fix it by ignoring non-present entries when unmapping a folio. As
the folio is locked, migration entries of that folio do not apply.

This has low urgency, as it requires a failing COW allocation in the
owner racing with migration or memory failure in the child. Let's not CC
stable.

Fixes: 8c4894c6bc79 ("hwpoison, hugetlbfs: fix "bad pmd" warning in unmapping hwpoisoned hugepage")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comment and description ]
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 72d912f488fdc..1555a326efe4c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5479,6 +5479,14 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
 		 * unmapped and its refcount is dropped, so just clear pte here.
 		 */
 		if (unlikely(!pte_present(pte))) {
+			/*
+			 * If we have a folio provided, we only care about
+			 * present page table entries (folio is locked).
+			 */
+			if (folio_provided) {
+				spin_unlock(ptl);
+				continue;
+			}
 			/*
 			 * If the pte was wr-protected by uffd-wp in any of the
 			 * swap forms, meanwhile the caller does not want to

-- 
2.56.1



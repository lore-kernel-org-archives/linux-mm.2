Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CED38606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQH/0gjs
Received: by kanga.kvack.org (Postfix)
	id EC5EC6B0616; Tue,  8 Dec 2026 09:55:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9CCF6B0617; Tue,  8 Dec 2026 09:55:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D8BF26B0618; Tue,  8 Dec 2026 09:55:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 779FA6B0616
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:55:09 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 19E0EA8B72
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:55:09 +0000 (UTC)
X-FDA: 85521113538.13.0ABB2A6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 560748000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:55:07 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GQH/0gjs";
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741707;
	b=s8UbOloVxyM3eXZOxibRGHe256JqmoOzyw6dvKd3zfxI9CT89WEu3c8z8Rn0tauWmoD2Id
	OTFOiDtZeYCQnqVwM378GcVXRvNJyZlJGTGh1morBKmh6WHBQsQUO4qtLyS5WIbRHYvYLx
	oYNA1YxVzjVo6PSk1llboI8DE7/WrnM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z43+siayt4BiL6vmZZlD1+8a8m2g+ZB3A6IIBb0nYIA=;
	b=41cQsJE6MP38nHpSrj6dDi0soTdvzZYhH5xVw1habf9zNXG6oBhjLHA//h1HOzYjAazzKj
	6w+1CgJxlCPv8gCYJpO9BK9cQGgqDCeC+iG9NeZ2CiMHuUBVvL0jTgqfAnVM1AUavmPR52
	uTjmC2fIKPJYlMENj5UiHqqKlIiehXg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GQH/0gjs";
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB73A62632;
	Tue,  8 Dec 2026 14:55:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C30A1F00A04;
	Tue,  8 Dec 2026 14:54:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741706;
	bh=z43+siayt4BiL6vmZZlD1+8a8m2g+ZB3A6IIBb0nYIA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GQH/0gjs5zzSjfLBoCepOvLxuPPFuXg9RNomsdrIMWyixgFVQ7mZR6CQ1TZiKcM3y
	 u/pNB68jHXnSp8kWKsiExObCIZTETPQdbniInmAPaIyYM43SDCuncoFAkDrGWRz5GF
	 KZHGuPEEOOt4AYPX9cCJ/3M8WnIgzpc0NXq2kIROdDbRqMu69NkkFFMIrFLyrqpnut
	 dkUcj8GIuYO1ojjJRvDRl5KX4gfZIZHj0FYWqWzkJSuWG98A4GbpOh1/LyPlgSKxJP
	 Sla5iO4VYf0hKRTUcWi1+FRSVgfjc4EErfHaR5C31ZR1VueKt0A3+hUHgm6YILKll1
	 cyQTOJ20HvkAA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:11 +0100
Subject: [PATCH v3 19/33] mm/hugetlb: don't zap non-present entries when
 unmapping a folio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-19-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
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
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1980; i=david@kernel.org;
 h=from:subject:message-id; bh=+ze7rV8wTqKU4BlXjHunOnqYaspLVuMgPVEysfgWN30=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCXrNq389HBvq82CKYpV26foKJ8Xf9p9XEByirPYr
 0+LHD38O0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZiItSsjw98HSr+O2bFen59o
 bXgzXe1uzeHTf21cb0z9vuDDpj0H/8oy/I/tTZvJm/1SNuVXc+43xk2Lm6q9y19MvPJrdbDAvVW
 nLXkA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 560748000C
X-Rspam-User:
X-Stat-Signature: p9rkaz6d494f4gko5mfiq4g5h8mxxty8
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741707-56444
X-HE-Meta: U2FsdGVkX1+f5eehwEeblc0xcArIsEuNVeDgde91JY8yOEtE7tV1y99Qjwg37X/iw2psswNRwVUN085/H/NvKeBJEc3nsJpYNuWgCiQ3paXYF56ntl1yURcfwsDdNWu1YtUxyL6nv8O5MgLmpkNqZ780qXAg4fMLYsB1MNQgr6+JBn6yqAR2yi6Jf56MqcvnK6XKgdTptVFqbO6ExEg97Fh3+y8dhcXCKv3u40rC7EqnAxCPSHbI+gyslR2+o0yPo6H8L6q04MEsoilJv45lXRQ5wtw77jiyeW3+BeDEylFiSp6YJ0nsQD6/kZdVXu/h2VZqL1IKCrh+enNgYbMGbs01N81I9iPaHQJeOwSJKhvQpxnS3giEoz3OOAOuiGZGM1Q1W3/is7hbd5YvAat/+UK1fD6cDK6D/Ch9AIGUoFvVa+kZbpPP11zDrBn9zVqw6/kBTYOL7+tVseml+YjUkA+j0yfzPDEV94tbHWOz9LgvnZV6SgeVpphFb7/kH/kmrnbmEXraShKhtiiSzdT4LgDSjn5jM0MD/+OJcqGnhRTUAnk3BZ+7Npcd/QyLQsFLqVic84bSdO1TjvXnRFJtqxCrYQPEy2SREn7Z1GUN8H69kjxrr6ghVQgPqgGeiVy/LOcNj0FNE11l1fVJfofymZgoF9JQO4c/AyoYunbNcDHaMQU4/jA1mBWKXByStoyXmZyXuWzOWCHsKM+9rPG2lpWiINqJUDm4Gh/u4m/8bu6aVsH9PPCCp8aZrExoE3JjaCYU+NONuoM2IGj2rEXKoHT0tqhROv+DaUDDtOdnNcN8Ma2NvlKbbdVFHZDxN2rTNCRuTohJ3tNxGXuIsVP83g03t7XiziV9wJqYz9PAPzP887joJFQupSjLyQs93uYJa3GhEYsQ7T8YMzqL6lNSsKPWhrFnvPBUobJojP22GEsGMXZKDEu3PmMD8rFSgrzX+xRjnLV1STcKJTmHmlZ
 4qSKfBds
 d2Bc5l3r29eMta39I0Hrt81tvDHCI2XNJ2dEfdAvAIi7YAjLQqGWGN1m3DlUtVP0YOFKsuwcDzWeXuYMXUN/IGoHTZXNjV1UXrvY/kUIegnDztEzb6gAYyPbpmbVgfDflk6p23MQNFUbQin1d7fypsQrPa1zInRdGgAVXRYUVQmzOSore8grZEwgqvnX+qIkEq7KJUR+Emv++pHy4AOxhB0P1IHEIc3W3ohGPa58WsQlvsRaspUwRjcIHOmQx6Mgd/f5s+2hW/sc5smtl2kQR3ALxR/d35BbbvfPZ+N8t+zCk8xMThAbPaevNlir5t55v8xfgdzZqX+xqCkg+hIInyx5l5vZ7w2G84GbpYn9dVylCRG+cwU/9klszuqPAuhhh5dPodGZvWm+pNdtofHUqOZAKYJCYT2JFGWpHQzgKLMCjJS2pRqbaiXsuF/QYZS88by58FLa/ryLDO6vAUjcOrRsk0pKh8dg/cejSQ0O+4cbVwPzuarMkKOd+Tr5ns+Pv7UCEzVBlifAOXLvi1YbpsnNp3XWosYHfB26MCpOMdlauAs8hHEii9GCw9Ceng0lgtcbV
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index c0421ae622d55..a0fc9e82dcb51 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5481,6 +5481,14 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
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



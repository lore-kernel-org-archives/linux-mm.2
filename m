Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C7FC60A261C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEm8zZ5t
Received: by kanga.kvack.org (Postfix)
	id 7F9986B05C6; Mon, 14 Dec 2026 05:15:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D19A6B05C7; Mon, 14 Dec 2026 05:15:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E6CA6B05C8; Mon, 14 Dec 2026 05:15:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 41EE96B05C6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:15:13 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C61F4A02E7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:12 +0000 (UTC)
X-FDA: 85542180864.27.E4927B0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 03EDF140010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:10 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LEm8zZ5t;
	spf=pass (imf23.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243311;
	b=741kfeX/+3rlD3Jr6BqKO36Kawsx3Cw7E7HyY06amH6h1TtG6KWSS2QWEJwBQCaxLRRIM7
	23NSTYrAKW3oRV/AGrmTUr43pnZtQ52uZDFotL7OJdMCvEMlxZp99tJ8CqKTw93XAHjWYh
	mGmZ1yiFrKhKyYXO7FP8Fk552owovgQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243311;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tLBD51HjWYZZ2+ILJDMfk4Mrv8RR4E+2Z+M1TZKkkeQ=;
	b=iCqQnqWCcj1A6mHy1A6pTVhNI2XowWg8KXkADrj5c+fSV2vAc1kK695Gq7v0daOXL7O/+U
	Z26Zao+mv3v6crsNfcKXJmwMWnkV0B+ZZHDf66kygUO0PrmqOwerkseMx2b0YGJRRe31cx
	0AC+z1fd3glwLTgfjbbbSsnvyP309O0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LEm8zZ5t;
	spf=pass (imf23.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 836504074F;
	Mon, 14 Dec 2026 10:15:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AA351F01564;
	Mon, 14 Dec 2026 10:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243309;
	bh=tLBD51HjWYZZ2+ILJDMfk4Mrv8RR4E+2Z+M1TZKkkeQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LEm8zZ5t0c8l7IJXUd0lFItFGv+EuHJW3DgMzsGXyzqKBLRQ2uXy40toHqPAT//7V
	 yTiYSSu6C3Tfk9OJLlI0iSuDFPHlEPIWZ9vuahfBYwBDlpKQZdS4JxTrj5TBi9Wo4n
	 RwHdeay4g4esECNS2on3N5L3CzlPxUf4uQKyzPfnSuaOluJmfSwzMsvXghbRCfWAOm
	 szsrEF12re2fkRb6lqYxjCFyG90J59mOGyxh5rqL3aJdu4cXpbhG7vWtGOoPPzQ7v6
	 +21SMEitLkYXqUbXaHoLUC0fmyOaBj1yxdDDi8m2TnCixPxSTnEf4zB8G/kpsBl0+y
	 qejxMTUeOzTfg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:16 +0000
Subject: [PATCH v2 08/13] MAINTAINERS: remove inactive slab reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-8-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Roman Gushchin <roman@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1072; i=ljs@kernel.org;
 h=from:subject:message-id; bh=CT4KulkH/E4rGr8Z5Cw/Pe7YGnPR8s2x1XwxPBqeL+0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzrs//c2PDbrk/un5JmVOmvef2OwCFWwslL+blz+4
 n7Hiq6UjlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEwkdRbDP8u7bOZe7aVTrmwV
 yBFnfW2bbldnlVn4kXnr7B5duWsWjxgZ7j+/aOub/urfkSUPXvWezL40Oefn9jaTkBTpzbIW8lf
 vsgIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 03EDF140010
X-Stat-Signature: nz55j6fefyosumqcnbam4n7xymordnp5
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797243310-433241
X-HE-Meta: U2FsdGVkX1/pM3gJB5G+WcHon65eFW7a10ULDLMvpuGLnaV3u72VewsAAsEREV8KXPgB1rjZOCxKzlczscZ5UCRXtq4E9zjnq9f/MolWmnMMlk9O6IGnfN53qlcZpUDRNE7i+vsr+XoWGdDa5Bazq10c1gCiLrtiWPMA1ILJ5Niz4o+0ABHcmtTF0wgtMd3ASfiMXc+ySeaZO+0k0abOCDreMSwVMDK7eXTPTtjg0DK36z3IiYiz50Jyi/XGtceMhQnsy+m+q3xmYWH358eDRvJA3lCuysAifr/3WlpwGImh1Um8A1mhxe3eGzfDyZap6hpnNOM7nO/S4RocTDAyMENyKmpWBunlqsdRuSezC9H9/O8MSTSm/mPW3dPBLQuUrK0s84LOEGLLRAIkucqLTpwoDeFJMOdWYJmHu+LCHe22d6jM5sv2Y31MH0AywtKV0yH4/r4FBla7NZo/J92SLcsPBl73YewuKEMgepeswmw5sBY+h8ixrj+9ATdSeu7J1VzJEw/P7HKQ68zqGHtNM/upR8AqRk7AUximN1u+NzgVVuP7Z0f+clpp+WT3/8Uylkbpv+CF71pMa4TSqdFKOV10oRz/PXkf58HHQ3OC9TmJO/7qgTWF5wcvkUv/de5B98xJO5DTcse2VjJP+dstOJFlJVwJiRlSswN7hGIdlZC1fUoRVXzuWhShY9Zaez8G0j0mNnpHcpCxsZvKC34H2ksVJV2d9r7HRC9qsNPVUC4hDByGMN6mJ5sVW+t9GL3SKVSYyvgXhqLo+xoDnY4hU5igO/alSr1169uj3/YApFLAD6Ge1n5BNIeRlUfCWyksYCPxv6HTxPKsnN+GB0rC4FKndUB0akBuRno9hg7j6QWQUX8auH/uOBVhVEz/YGaV4uvZwv5PoDXx7zEdaVbq4Wpeset/jzTE0xLfU+/UAn6k4Saw8i+d7V5C9/60wCfbnnJyIffZmNucGSOyRMe
 7+ogRZEO
 HxxLMVBuiWFFhbZJCJEKFCy+PT0bjTmABFGzKwuyZJvAb+ye1Qfl1q2+urUH6ip8Vipzo0mid/0L1pvjhBqKvff/g8ZzKQsC4+ktBFq83cTOiwgQOsLVt0cfP7JaK97kd6s7oXymyV1M8GSbHmHPAnQs2YLejAKlVB4iUoDhRTPHlGh6pCTjaM9S4g4UmY09Aj7ZErnHdo/BVd9V2QTql1Z5u1oO7nlBdE5ZCBg80Qrg77C5sEp05FOspmVP3pJ/aksuzbNlX7PkItu6YFqZnWMmRm3+FS2U4J6fQI+LH53AOXu61HQhKFmaLYayivEISkaXku2mWMPhyOZ8LVdOY9MLerXsucOp1gQvpwy2WPdH+rTCteZWODF+K89M6HGgFNcyLv70nHtql4o8NcZIq5IXNox1xiMejeSu5QBOema+yb5T9yy9Jrw2/EgBs1dbsHIoSoBuObU1bzdTbgMjIEjy7kKSMi3R4bQZkPq1PjRe+J5ljvnP/8jdHwvucAcHfwnpSTE61LMu7EWUJfIH3UMHZTo5J684e62smUKAaK/oXYZUcvWV+B7aOSfYclocKZXZjIR/tp7z9opCJ7Rhyif3sOjsEDKsZeB8yBv/Xal8PhlykMg7Z9yMKstpy/W7CYu8Ba7CdY3AXsSoSJh2L2B1rbjRUGI6WS2hzmz9lnHmEubdyx6C6H7of4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 333 series touched the slab entry, drawing 1,487
replies.

Roman Gushchin - 2 replies.
Christoph Lameter - 7 replies.
David Rientjes - 5 replies.

Remove all three as reviewers.

Acked-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Acked-by: Roman Gushchin <roman@kernel.org>
Acked-by: David Rientjes <rientjes@google.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 8da1cf9230b0..e980e1ad2a9e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17847,9 +17847,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
 M:	Vlastimil Babka <vbabka@kernel.org>
 M:	Harry Yoo <harry@kernel.org>
 R:	Hao Li <hao.li@linux.dev>
-R:	Christoph Lameter <cl@gentwo.org>
-R:	David Rientjes <rientjes@google.com>
-R:	Roman Gushchin <roman.gushchin@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next

-- 
2.56.1



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68E5E606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7WHUWpp
Received: by kanga.kvack.org (Postfix)
	id 757E36B05D1; Thu,  3 Dec 2026 06:42:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 709186B05D2; Thu,  3 Dec 2026 06:42:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F83D6B05D3; Thu,  3 Dec 2026 06:42:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 29FEA6B05D1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:42:07 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B8CF81C3E58
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:42:06 +0000 (UTC)
X-FDA: 85502483052.09.CD3D514
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 093BC8000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:42:04 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l7WHUWpp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298125;
	b=0HgZcrcTTgPXd7uLPuRUjezGz0SF5LjZZhcm0ZhHUxsPbn8uZJItoJ1Qvhyt0Fe76/JJiI
	RJaGs/4+D6/ViyWquJgzEFkSy3/UKr3MGKG5Ej7RwRq45uKb8rI8tw3pb391DaMLdk4OWw
	SJr9RUZcpkz5ogjBcH5rLx+P92bveUo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298125;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=one2Xhm0MMH9WIZcExgON7qrLd4BC9Q/nEgqMZPpkSY=;
	b=b5rlRkQsBCE/wf4J756z3Pjkv9OoXhlKTq2auG+al1BYG5s7XnPhhGt8DQNSExkvNvRjP2
	k8dnItlVh6wiNEHS3Y3sbNOAWrJx4yPw6+8Hbas1rsoQWJy8vQ/B1uBFsO/ydojGGHEiaL
	+/ClJso/jWEKkM6G8wMjbip9CXv/QJ4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l7WHUWpp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9407B627CF;
	Thu,  3 Dec 2026 11:42:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E9E81F0089A;
	Thu,  3 Dec 2026 11:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298124;
	bh=one2Xhm0MMH9WIZcExgON7qrLd4BC9Q/nEgqMZPpkSY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=l7WHUWpplDzTfmE5S2rMd/g5CZJLG54pwfjr/n6WMySGSYUJGcdZXvjHtdtKtm+SU
	 tuf6tki3LjysEI0fBHJLD1Tl9yH/cdmZXalaTCqK4WhNuqvvnEvNLBwG/Gjg7bw2Ym
	 f/pDnXns29eoUS7gr6cVJAJ1Vcu59DT/WKi/NwEgqCwib7QJfeHjCMR8UQhzgjd1KG
	 EbtNxC1rGM7SBWWHBjE0qZYXFOLxonyHKgU9rdHNNbUbcNMXeWnjbiK6D2v8hdyUUR
	 sElWoOBJoX+yp785eRUJISajybYxxeL8urKBcwtgh84uAEZzP6/qkNmuH7gHHQ3zR3
	 C6bbYdvejyPfg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:40 +0100
Subject: [PATCH v2 17/35] hugetlbfs: don't overflow the pseudo VMA address
 in fallocate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2462; i=david@kernel.org;
 h=from:subject:message-id; bh=Pb3PDrF1NMF/4OeNBILQOqDZeS5Ujgkkd9fYX7WN7MU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6ovB+kXVZdfONb46oXpqgnLt2jbreXQOWbzQn3jb
 L21ZWE3OkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZiIiBkjw8JvnjvE3zgkz1nE
 8Wzf/bS2Hqknvy/Xss9YFJLk2yt9tZnhn87aLf8Or1p+d+8CC9lDG2rTXJSSpa/IzBbYqveGTS1
 ajxcA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: jrz8pmtwfuak7qxmac8rm65ho5zcqjn6
X-Rspamd-Queue-Id: 093BC8000C
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796298124-911241
X-HE-Meta: U2FsdGVkX18AAzUyEWxZYn1WbQKlFMaLQeXxu374vrIWKWlqMw0bk+wJBliOvp/QMEdu2DIUhMPqB1KD+uWF1Myn5rb0+HhLlbZjD3+HjUQ96XPSfpU+Ip2MF0GPjYpiBmLAM0p1joTlrAVQFEPbmexEgFppNPim2O2zNjK94OFC7MiFxUrilyPJJQqjHkS+B1Php7vK0PbRt1BwXkWHSCJzfLuvkMIqBps1pgpUBa7CZKW34H87YrFyuOp+YNqP6oeFFvSjmEkm8TACGCHOBdEbW9G1UWssLetvG5WestTq9A2rQcTLToCJSgZ9HhQoS/OQtS9UhbvxwFG0cSfyGHKgVmvC/rUrqFT8P792AQIECrMm3A7S+Ga4aCtGTm5kl/Yvizw1EZHVmQyg3jshtx/n7d78EQI6AyheIfEFpFbNYnUx4De6dWJzqtf31+kK4xCtW8l5hc7v40xSODHilYVPXl7p8qYZQmNH/qqPuKfJaeRxAFOOu4n7eEWZ5locPjlWdp0ShHKTxpRD9LvdP3kqxQ74RwCcNnwEfPaN3GNA4HnoNBqTliy5iFGaETQhWTmL/EPNRbIHqyFbuyXphbGzsUmtCL3NORb1IToXznqxDNk7EoJQ9AQMt7qJZSddtqcPHXWJ0VMU7JaTD/wVw0/KxW00Q2WSKMG2pIbA09I8d2f1IoNO3LuyRPDSiSHIWcqEGM53u3VMVFlFz90InvGQUcdYhSaDrvgw8wLsf6rU5uQBo3oJCzAi0Tp8SO5+4mX2PMyTjFTNMasRJKCxg7EAOVHxTqOug3bpFA3Vxl/49A54jnYybXCC14ucxQv1NV+b5/0gOY/0Q4CRrcVFdmHqtKdSIaPRlhRcwE4wZHH3hA9L1n0+dRbgdhCT3EqE2kpwHFZjpQVi4Y81flP2pxGBv2CyPhysv7WgIJxEtEznmDRHQSLla3deTiDKP/WRpRh2Syo6rk4CSIsx22A
 SsOQ0U1e
 WbhvO9aKGPXb3HPYiiC4aDaHT4N5HzqhKf+54XBoev7HVlxR0RY6WmvQsGv39PfUZ+Sn2idFwXnFa9D3y91myyLHekANRfLcYexrgZu7YOpyb99bxbbmXVLsBBnDSpB4f5qQWRE8J3RyChyQJ3VzbWGcfTsvSQS1dyHSBm5CdKZKLV6Khg2ZirQEv+AF5+5GP3++3R2zbG7odp54QKmg4J40oEw+toy0MBJwX2HRV166G95mvx1sG8ZTkYaewafu1qL4XDYojxfXNw5uy9HmgGYWA+hDRiRZcGGuQTzWBkeuXWTRsgVC4cFylcKcxC6JXe/1UHuDBM89pSL73RoFhQ3m0OGPdCgszOvcJ/UmWJAQEcoeBCN9b0Zes/stsfp4tLL3qPRc3eHtkqycWYyjQqi4TU0Nl9YLjxiLCVJwwAvOQ1+9ocjDBmsOik8YLxzqFT5iHwTWjzCun+Yw/hzOzidHZTz9kjgcM6L1z8sNgyEmssxa2h/Ba5tSMzrMS6mzehSe2ubrMnFBhcqd64XcWwU2S2e1/JL7l9bCblcK1r7mecwM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hugetlbfs_fallocate() allocates folios through a pseudo VMA that starts
at address 0 and file offset 0. It passes the file offset of the folio
as the address. The reservation code then derives the reserve map index
of the folio from that address. Confusing.

However, on 32-bit, that address overflows for file offsets at or above
4 GiB, while we still add the folio to the page cache at the real index.

Consequently, fallocate() of a single hugetlb folio at offset 4 GiB
consumes or restores the reservation at index 0, messing up the reservation
accounting on truncation and eviction.

Let's fix it by setting the file offset of the folio in the pseudo VMA
instead, and passing address 0.

This has low urgency, as it only affects 32-bit kernels with hugetlb.
No need to CC stable.

Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 4290e88f23c5b..81c5a3efdc4dc 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -727,7 +727,6 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 	struct hstate *h = hstate_inode(inode);
 	struct vm_area_struct pseudo_vma;
 	struct mm_struct *mm = current->mm;
-	loff_t hpage_size = huge_page_size(h);
 	unsigned long hpage_shift = huge_page_shift(h);
 	pgoff_t start, index, end;
 	int error;
@@ -774,10 +773,11 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 	for (index = start; index < end; index++) {
 		/*
 		 * This is supposed to be the vaddr where the page is being
-		 * faulted in, but we have no vaddr here.
+		 * faulted in, but we have no vaddr here. Let the pseudo VMA
+		 * map the folio at address 0 to avoid overflows.
 		 */
+		const unsigned long addr = 0;
 		struct folio *folio;
-		unsigned long addr;
 
 		cond_resched();
 
@@ -790,8 +790,7 @@ static long hugetlbfs_fallocate(struct file *file, int mode, loff_t offset,
 			break;
 		}
 
-		/* addr is the offset within the file (zero based) */
-		addr = index * hpage_size;
+		pseudo_vma.vm_pgoff = index << huge_page_order(h);
 
 		/* mutex taken here, fault path and hole punch */
 		hash = hugetlb_fault_mutex_hash(mapping, index);

-- 
2.56.1



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD340606A333
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgk38fn6
Received: by kanga.kvack.org (Postfix)
	id D453E6B05C0; Thu,  3 Dec 2026 06:39:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF5B56B05C1; Thu,  3 Dec 2026 06:39:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE5B26B05C2; Thu,  3 Dec 2026 06:39:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 914E96B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:39:22 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9663D1205C7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:39:21 +0000 (UTC)
X-FDA: 85502476122.16.7DD56F8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id C85761A000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:39:19 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xgk38fn6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796297960;
	b=kdd5cbdAPi37aYV9TRCFFeb9fjZutfeVi1JWCeJzzvyocsi37hSC7B7iWivu9l6Pd25wme
	vN3NZWLVkO+bb8SRktGqyPdxpRgDfVHk550Q6nP+3gRFdzOVolij0OsVOlY74IY5mRYWP3
	QUyVi1LRMzvUKSI4b/kLBBhh3VzH/+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297960;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zkKfSQtb30Ku/2CQkfALnP9qKzuIObdkjHwip0slT58=;
	b=IZq8h5UEVLSVBHLWUSlBO5BRw6e1pVpwGRu8O1gqzMV/ehGLf1IA0B+2B8FJGRvHMwxNxX
	mZFjKdsYo4dfmmyPdbSKMYO0PuYWmHlB2kXcFRadVWxZHr/13YE/BagCeh5kljPhqT3Ynp
	xSOh31NoBQ6sNAly5GUcrIvpZsiSSWg=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xgk38fn6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1EE17403BD;
	Thu,  3 Dec 2026 11:39:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6671F00896;
	Thu,  3 Dec 2026 11:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297959;
	bh=zkKfSQtb30Ku/2CQkfALnP9qKzuIObdkjHwip0slT58=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xgk38fn6nInA+amdXEWdKzojtn7nN1U3KF1RhwWtLCYsH6ukPmnM6vI/MFj+uKItE
	 DHhZXpfZmaOKkF+d834aDzWLF48z8vLheaoWz1ndhuyhW47GcvxEFAA4Ds+mWLNeY3
	 Tasz2AOu77bCN55D7OP2jQQZRdM+jd2sOOX3B06/8VCIb/sEeQ0gyZUKvn0I+hECUp
	 wGVqa7CnmT8f3vL2Gcgf83UTTNFnDf66mjPyeGHWNJ9zgjqoXQRs4NAlCqGZvfJzoW
	 UyTKMI3q4bxXhBHxbw7E49JaaeBJhTr2FMXepe2TwliFTolKuTt7RxWzWwqdpt8JNl
	 e4dLbnNpTZbWA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:29 +0100
Subject: [PATCH v2 06/35] mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3101; i=david@kernel.org;
 h=from:subject:message-id; bh=W+RMXmJ11W15Efa31o5arL5YXUNAOzqAPz2JILD+Dy4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6rSpxSp+nHLMOs8Xn0819H1um3fHmc2tkjWvFB72
 2n7hGQ6SlkYxDgYZMUUWYKC7xu8fLmuttqNjxlmDisTyBAGLk4BmMifNoafjNOSipj5ZM7NyJja
 LvtLMHn/j+r9+5u2hF+4sfu11v4N7IwMsyxm7T7adklbZe991di2oh2me25qhd42MjPx1rjz56o
 7OwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: C85761A000B
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: kkbcemg4depgrzznu7naf581jgc3omt9
X-HE-Tag: 1796297959-108682
X-HE-Meta: U2FsdGVkX19qZJcUMk1JYZaMaAA9p/lFSvEiBbv7prC7TVbYGmrjQGMUw1DZ3e4+uWfNsZQsJIf808Hc7j0A9hFCjduwr68pTjH6w04PX28LPzoifERQ+2ISPNF11Pvj3nw5drkryt7k4bj0oSGYTgFuyof1mCSl0DgNxeYTcOxHB4hLCaM4Ya+Fl+f2kKgAT7UlQoqQoc5h4owZ53K2sdwvWsBZMOJ5qxNR1b21uB/Ei31v8kZGqu5y6Xw1xBb1uVPgnhaGbDbPgBOWgYPJQW8JoXhYSpaBwovuOzoDXBIC6xbeyv3C1dr06SSG2EK1L07TVbvzYEJrpgm9YiM7UHS6vROS1HNX7knBABCPFghu6rwFgmj/H6Y9nFpDJyon4clwOJh/Rjg4AvpdZ4SQfuzA53wwynP2Pbk1zGGAkqK2Z5bGs8NexN4ji1M7ZnIOaFfteD6zFfpvr1jlMKE25b3JDSzjRaeCeFYG1qk0YqYHr6yqT8xwieKMF7LMkTyVNydt6A7222poeOxPZTEAtUoW8kX91ibWo2sahnJdx3yiBefyVsQs5RbDTpsaqzbLoCvrOXOBTk8hDNwfJNN2ZuSh7srz4Dtg2LEKuWH3H/GqgMKFkeGwaiTz5j7NiLR/1dJB7bNFDlTYv7qEr+VtBLwu+pQnnBffdfww8qoQ20KHWtE6IuNEOTxC9pLzpfFhXYmi+39O7VTPKWxK/mzyG5cIEaGhmAdbFhkcgmEAhUKVn0k2tXYs7TnkaMFhWMlBEIHIzyzeUvOq0ugrCg8anHD00Ww1sWSCawzVnyyjwmhrK/NR3jGjCNiyItAPkHId9LHwIoCyfTeLGnbc0G84L/kEz4i8TkZXQSVZEkCWEX2YKjMwW2LosYTO7rrvvKRNvqyCis64RLJWL+VAA5bZUzyQIlXxNOacF+0TgRm0H8TVer+yYHETeQQM/zRD4Ee1NEtp42SJ8HusLEJh1pG
 cAPjnz+g
 hxSo8Opgb2pLlpFTNdQ4HdKew1YkKFlKBKoMFe93EbCQUZWFeAv4R+XJHVN2hVza7ZgwMa9VCHXZty9N1jck8H1hWN+55F/UbWRZpgKiqCdP8dGHRM+36joglbxp1+Tn0cK37AvoEGoAgMNUVO6numY5E0iOXB06VhCUDhK59JfP9ndg0px+GkGnXUU/igCxSpVAsTHbzxFAhcDJ7EPKbs+rcxkvtZdJvHr+1aHrJwREDGyy/P1IeQJEV6aC7+S7SBcNvC7t9i/1G8gUMsIi5TpKJJWl8+IqIvuD1g/jII/hfYFwvqTH4OvRciWlvc/PQfQX+kpqJLELaVC11d1uAM0KI7IDZT6AXFceV6EmbpevRJJFJJytHFAiEql3VbVzf1y1KfMMmwsnUzsiNwkzzhWWw6qCR0LoVGoWo4Y4S6BKuuhplsTvE/iVs6Gx88vrSVrpJfLSdklgK4xVng0knNzxbWCnPJ1ZAL0CHdQh8DPhZwKw9iwhRlvufMmhOZiDIe5iy1p0nWVoiOXf5VWX+LVtnBQrdnx5ydsLJjvGHcHy6dy049iKf27hOotRGNqSIvhyAlSXZvrYYKrttO4lyaxLNsg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a COW fault of the owner of a MAP_PRIVATE hugetlb reservation fails to
allocate a folio, the owner keeps the folio, and unmap_ref_private()
unmaps it from all other private VMAs that map it.

We mark these VMAs with HPAGE_RESV_UNMAPPED, such that future faults in
them fail instead of looking like the data was lost.

However, when a process whose VMA has HPAGE_RESV_UNMAPPED set forks,
hugetlb_dup_vma_private() clears vm_private_data of the child's VMA,
including HPAGE_RESV_UNMAPPED.

Consequently, faults in the grandchild of the original process can map a
page cache folio or a new zeroed folio without any signal, silently
losing the data.

Reproduced by forking a child after writing to a folio in a private
mapping, exhausting the pool such that the COW fault of the owner fails,
and letting the child fork a grandchild after freeing up the pool again:
the child gets SIGBUS when accessing the folio, but the grandchild reads
zeroes.

Let's fix it by keeping HPAGE_RESV_UNMAPPED when clearing the private
data of the child's VMA.

This has low urgency, as it requires a failed COW fault due to an
exhausted pool, followed by a fork(). No need to CC stable.

Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 68d90c7297921..f64c3293fd109 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1218,7 +1218,7 @@ void hugetlb_dup_vma_private(struct vm_area_struct *vma)
 {
 	VM_WARN_ON_ONCE_VMA(!vma_is_hugetlb(vma), vma);
 	/*
-	 * Clear vm_private_data
+	 * Clear vm_private_data, except for HPAGE_RESV_UNMAPPED
 	 * - For shared mappings this is a per-vma semaphore that may be
 	 *   allocated in a subsequent call to hugetlb_vm_op_open.
 	 *   Before clearing, make sure pointer is not associated with vma
@@ -1227,7 +1227,10 @@ void hugetlb_dup_vma_private(struct vm_area_struct *vma)
 	 *   been called to allocate a new structure.
 	 * - For MAP_PRIVATE mappings, this is the reserve map which does
 	 *   not apply to children.  Faults generated by the children are
-	 *   not guaranteed to succeed, even if read-only.
+	 *   not guaranteed to succeed, even if read-only.  But keep
+	 *   HPAGE_RESV_UNMAPPED: if the reservation owner unmapped folios
+	 *   from this VMA when its COW fault failed, faults in children must
+	 *   fail as well.
 	 */
 	if (vma->vm_flags & VM_MAYSHARE) {
 		struct hugetlb_vma_lock *vma_lock = vma->vm_private_data;
@@ -1235,7 +1238,11 @@ void hugetlb_dup_vma_private(struct vm_area_struct *vma)
 		if (vma_lock && vma_lock->vma != vma)
 			vma->vm_private_data = NULL;
 	} else {
+		const bool unmapped = is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED);
+
 		vma->vm_private_data = NULL;
+		if (unmapped)
+			set_vma_resv_flags(vma, HPAGE_RESV_UNMAPPED);
 	}
 }
 

-- 
2.56.1



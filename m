Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDCB6606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrBSximR
Received: by kanga.kvack.org (Postfix)
	id 103786B05FF; Tue,  8 Dec 2026 09:51:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0DA3F6B0600; Tue,  8 Dec 2026 09:51:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F32656B0601; Tue,  8 Dec 2026 09:51:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BFFAF6B05FF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:51:55 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 443A5C0884
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:51:54 +0000 (UTC)
X-FDA: 85521105348.02.7F639CA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6D80220005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:51:52 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QrBSximR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741512;
	b=SKQgausame187X7ndNb/t9nSl+XTqrAmmqDBJi3GJ6CsOPHXRmHj2EQGwfQq1Tn6eOOuLB
	udDNweYl6cTPtJgMeijzgxmonIoqXfHbZz2xMKIUGJf3y4lngKOybE2Osx5EMDpQJ5rT01
	69hQQ4FNm6cU58NtVSpn+A6BnLuU4fg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741512;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CS2RdsROlz/i4zxsxjQ3+soyHd4JevX7poiGmFqu0XE=;
	b=zNx0GIGqm3MsD+iC9jqWO4Bts6oETmnp1mPxXOfIWoBCmotMoCEIyZUs7DWLDS/FLtOgPB
	Q6RE/8sAGeU/QSFuMTcderlAbThkOL3Caqmnt7I4kGc7jjPVLXY9fE0Zl+qRX3kxhqX5GJ
	JdQaRUfzfMMj41KsMeHSx91+C2gPXD0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QrBSximR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4CBC43DB8;
	Tue,  8 Dec 2026 14:51:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C691D1F00936;
	Tue,  8 Dec 2026 14:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741511;
	bh=CS2RdsROlz/i4zxsxjQ3+soyHd4JevX7poiGmFqu0XE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QrBSximRDTGSqxiV509HgVDh7zidaizyE3UthZosgxlXYV2BGHgtXbhWnEL79qVSn
	 6JJxvfMdSaWQ/EVhfBWo95w4PlqM36EmedrzHcmBjQqVZEYOR7MBm9aUWRAxQAc+IW
	 nxyBPDLlu1Fqcpasin536TmN348npjwljB4/4BPhGeKJRfEZYy/guosFTYOaTzlgqt
	 b4Gk1s6RIrjqqFO88mMEQZNRvQlgaJYGKRdaLtEqroHBjj2ZQQzTddRq/lrriAVHfX
	 Of4xZb7YDLk5x6mEwzEtuIHiOiwq6ZeqJlKQhC1d1c/CxIIkep1M7ymCif20wtmaYH
	 yZZkV0efVmAGA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:58 +0100
Subject: [PATCH v3 06/33] mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-6-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3161; i=david@kernel.org;
 h=from:subject:message-id; bh=DDSBv/hBPRIzDrbcJi6KBLo54hA+icos1+Upn3fnuXI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMWFD1+JLZLzePV30d9NCTuTZ9VP7uI+U//lu4Rqy
 qxF1ttmdpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCR/lJGhj0XpHjV9LaoJb0K
 7wje7bhyT2bBq9hpJgYKnR2L18q8ZGH4n/1U/b3e3+Y71QZH/29e4fupQeS9lE9G6OaTXy/bRCb
 84wEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: gm4p43ucmri78qizshr17pigdmkqfjty
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6D80220005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796741512-420036
X-HE-Meta: U2FsdGVkX1+AQUaid9DaeHwlfsQXmvjb8WTtnz/L6i+ifWlG9HvCNS+rrL17UMq2rPZkVAUfsPQvUvoqqsxjnsyxTHgndpMvVAql1Yw/ahQyv0sCLcR0ikiyIq+lF7ysNTSnxC57ypaL79zmTzDSPJpfWiTUq9FCCuxWke6j13RavFajHFbjYVmur4OnKepdUwVbKNUdH1dWD/iyiALN3YoB4Onp7Y3IS8ltoIsZE7XFbhk5qcC8crFEHA/P6Ge4QJpvhHPTyIPXzuzl5jWC2dLJBwfWFct/aOlaSP/a5IyYKGSsn4660fcK8dE/FqBHMFNGaeQyj2Mk0rv2ohqAul8W8jFG6ez1qm3Y70Eg9AYmH6gO3BCfiaQVy0434KjduFykjmnqGLTnXEjUHXziL127nGpSZLPxWLOlpZuL/dKLVZZD5dNg2cukhwpWf0qI183Ya6q3t6NOmAV3UlnJcWcKP3cdT/RjdO+73Q4jzX9JyXsZ48EO/D/2TqW1GdkY6Vw/8z25HyajLmB8UFbRvhtTX9E5CseqB/kNFiIwbKdliJzxLlEHgiTEFV42QeuFGyb/NeibAR9WT6yoreN6slRLh30sNJYYy3680hKlN2ZmVW825PYUu2iPbfSrTzWfMMScNL/g5b7pGxvP7lJH3dtRLzAd1xOny8xfomnbtDOUknRX6jGv5H/p5y3FKOy62bpqnzdWCzswOciYdVFlWl2B+tmCpTzRKxPWv6qEypoZ0yw65D/XCUeL6N3e9QllZFSHNZShhszPKN+mrNBjtErkivR1iqe1rgeYveGNoUVaorK3LsNIVB/+Xm7NMAsz60DchQV8c02T7XV4jwE6ZVL2SL+bUV9nBGqn1ZDARO8Av+NBp+QB+NfvDWlJJsJOdHAjoKloDNqOyIi+EgYOoxrtEnft+W+5qC/QzXuYO5PJTGzeddu4OyAmVtsuoUYmAPMHCOirGwMz0Vc4MZC
 6Dxe68jZ
 h95Rnc+bSPA2sI8Mr+dAnjo6qnYsq79vnW2Sem35ew2NZxdwWk6sO3CGpY0X3FGMfvRW7ZexkoSevw5rjQBCVQF7K7SOPKEKzjh6u23dI76rSvDt5kLsz5AwuJXgP/n0sRjeCREQJ2C9UiiEJmFg6Tx0IFSdVNN2yGKDW8Uqa2PUl1orKc+wZT0y5Ofmd4f1f3jdnvnwilf7u1GXyMUOu8qurt7mDXBN6LqM5EGZDFWVJrxAecF12GgudhXbvhIZN6aoWkLw4aXrIJNoQgTAM1oXfAkscs5kYZWevhRD8nyxgyzHEegX0GFQ3Sb5poOXFgWyBTHeQK5g7v/yyi2AGGAW7eQPBgHmHfwNlxhys7iUlak5VV0Zihd5jVWT9QGEzKA7g2MKjk/FCivFQAQ5vfQ8Xq8dFNK4MeFk2vYbayWvHWYbzV3kZbGEjBXNZxu3Op9OaPfX0tF574X1u2JJuDiJHrUsk6aOW8UyWU0w/Z414kF4R/Lze19YE3ScPnRzZ1AucUGzUxOF9mbkWaxZMLLXG4XE+MMnxCagt8E6Nw8TCYN7I6EwIYeyZaA7p+YKiRORccj06H//eQ+lYyNDFtTxcat5uEDtnJ+py+67FBlaxEy4=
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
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



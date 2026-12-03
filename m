Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5290606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1Ql5g5/
Received: by kanga.kvack.org (Postfix)
	id E8D626B05B1; Thu,  3 Dec 2026 06:46:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E65456B05EF; Thu,  3 Dec 2026 06:46:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7B286B05F0; Thu,  3 Dec 2026 06:46:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B00306B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:46:31 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4E93B1A0618
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:46:31 +0000 (UTC)
X-FDA: 85502494182.30.AD6175B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7E34A80009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:46:29 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="I1Ql5g5/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298389;
	b=7NSOZR1kOH1DygVRo9Hi8cdFl0NbK4fNEvuOAXr9hdsXQqb0BGbg+zr+bYJzuJazU9VZZu
	nsz5FFQT5ILblppbmGXuatXMiJkCmqdbhaGj+LFU3Moc2zlDL6CgQHyGojHzJ7pWuWF1Qx
	EiRuqAkZIzpKId8pDTZaM2BNpWHbjQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298389;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JvOyj2MHTqDti7l6gVN4eKh07e2QgEU9uDOpBSJlR7A=;
	b=EUtoS6C82D7iK+TRpgtJXWIW4Ca20oMGkYpmaQB0+W1EQsOX9Y4sBU6fWtbgOh2AAQ0TfE
	4tMJghvqNI7SUdtW6R6kYNMljz4A4j3d+tnnzBh5FOIkwd5Jet/R7aEQ9dmkYiOGDLHl9R
	cvKpfUiMP2JFJL5XX7r99afKMqR8CDg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="I1Ql5g5/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C84DF41914;
	Thu,  3 Dec 2026 11:46:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B15B1F00898;
	Thu,  3 Dec 2026 11:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298388;
	bh=JvOyj2MHTqDti7l6gVN4eKh07e2QgEU9uDOpBSJlR7A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=I1Ql5g5/p+cmNVCmTXn65E4KJU3OPBQmxBJsQB8RydpZzdd5YTvTFhKbPn1kUb+K4
	 IHFIRgJiF2yKxCXC73okIKG3gtLn/P9hvXGQwklugcq5ly6mcbyoL7tt4JCWuFbpJa
	 dI2BNMSzJcVl7U6KTml/eAHU/57tawbs6RahLxKpEDHtyr+cwKbXORq+r/zACtRzoY
	 b30LImNOtvAuQHXoJZ0seW+QMLF9ooyoUlN8jqSKJhgL5x/oJBpeO0kW2EoaiHkDHn
	 +tXvWNbhdTZxGmIe8KewjqZgywhsnJpPP+knD/w1oUCZ3vUv95NzUpX4Z4o5oKf/2Z
	 jID2F8zHWrrWg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:58 +0100
Subject: [PATCH v2 35/35] mm/hugetlb: resolve protnone faults without a
 uffd bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-35-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3028; i=david@kernel.org;
 h=from:subject:message-id; bh=iUvq3CYkkh0DiH4XV9JlLzK+47otuXwhK/RhX/BkQHo=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2pf9rfs5n6g56VfKdIbINqo17JyVkT25z+JWzzer
 1q9Vkm8o5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgImwvGdkuLlHIGVbj17v79uz
 lxYf4b33pNZQ47+krpHt5t6gYxrn+xgZ5oS8Z/aqaxPTkVfgT8zOfCy0exvbCbmPc3/4Jm5vnVj
 FBwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: jakmcp1q4rzxyzzwfapguahf665m58p4
X-Rspamd-Queue-Id: 7E34A80009
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298389-262508
X-HE-Meta: U2FsdGVkX18akHC09nhgSVmPElugyAyr3hBvj0fUASCt/rwTyUTXsBQnB7AHkb6yYR08v2ZbENCu29tAp9pufIGekRswem15jEejHZDTm0EcEBFpBr7qWh9I75tLixrWtyVCahYtzb1jypyYqzQ72Rtoxne4w4XSUHdd207kMKJl89jegBX9zKAuc1mMEMotnZfM9fAC5Rh5OdmQneAffc9LvMwDWgW2YzTZqJTSl0cb268VZuYNh0BiVKu/RQ0zGfQ/Qj2f7URSfhabsdbch+hHdD3JdMuYopfMO4DdxyJAAzmCQ2XZXWXWLnoJpFfr1Q4E0Wf9Us5VCeDPpMcJnxJ64Wfz2pMgMaXN1SZ2DOZy/1IqP/QA7hA+J3OuubLP7K+iiN/Yui6qxfxW3QfCaCzFPrODgfJL87z9T521hoTkyrF3JcmLCIgaoPvilCbmcq2bfF76JVX154cPel3gp/xQAeU32nB1zc9uv4rKVMhJmjoiGQtipDyt7DJUoTIrFlI1c6Z+VTcUXoaRXhQ4GCYMLJ28g9UZQnjwQwjpRDEFvJepqyuiO1NNq1LqG/2SI+KKxqh/X7WKuEGJtNmjl8rMyOS/4jiAhG+Ew8cW51Xq7z4rO+eizUUDMoJP2TWUnO5fH/fWpeebsaIQtV+TH46y39i334i8VcAKBZOtCX8QOzwIHaBeMbHSm03nOwZq8ROLJxs3Pm0X/irbKyW7K7VQK+NeP5XdKXUVN9eYFCaK3fUxkocQFcE/eCgMqaeUw5eAaXERWp0siirXvRW8af1KL9bvcvYZfowB9LAoIMCN2JAA7gsOb+JEiy0B+CgQ+egKGqPeWGTdGvz67ulz1Tdug0c9Ds3sOBD5SquqmM4hYBnIFEAHD/ocdldDuWDeUsoOln9O26dhb2IUdK7b8sdNRxSxyziIbpY2BxBPPNdQHtPUPfmGCGR5/s9/zf8JQORxQVXWHsawftftuRS
 8kZz8OtB
 QwwLFHGyAfVMXOj3v9DGY0t90gw1zQcmjUb969cfLO/ADZ+UT5pKpffn5KuBUcdwzNx3TctvG8QNyeUcWvoNwY68mQkVARSDmbptzYUXaDPAaPYjgboa6sFYnvZKFpVPLDq5J1ja/jdA2vCMKf0oz+zpxA5/hR/T40AqEG+Asf2Zspu7+Kb45QJ85nQXCxTC6CMcgAGT6jk9B/36dKaFG8JD0bb55o94tau5kmI4cwqIsF73dZwCmFR17ZHPdLx/5oWVBh4iOmkagdcYmLnkbg2UB5kc2hm4c0Fef3XJw5ZeOwUq5TiUNvArGal2RUKp8zejT/LE2g9wHmJGmo0ZktWLzgtXy3BHodugHynOEbvg++70lyXzIAVRBczJ+79bNh9JK74ZO6LCKlY8HLKSvX/wkbP3C1lH2niW7DZWjEqvTIoYxBYVpWfaPsz3X/s3D/m9nhtHbx5WmN1TxzSRCcKTmcUlP9nM7RgtPBlZUoTW0zhlzaY9Vkii7F7lvxQnaSKH0U97XLwpAOHGXJQbFLoLxIfUm7Zuotwb4KWKEml24I8s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

hugetlb_fault() only restores the protection of protnone entries that
have the uffd bit set, assuming that accessible VMAs cannot have other
protnone entries. If such an entry existed nevertheless, any access to
it would result in an endless fault loop.

We are not aware of a way to trigger this: paths that drop the uffd bit
(fork(), mremap(), unregistering) restore the protection, and
remove_migration_pte() only drops the uffd bit for writable migration
entries, which cannot be created from protnone entries.

Let's be defensive and make any protnone entry in an accessible VMA
accessible again, unless it is an RWP fault that has to be reported to
user space, like do_numa_page() does for small folios.

Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comments and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 92f27dd6c4604..04de7949a3862 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6383,32 +6383,33 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 	}
 
 	/*
-	 * Protnone hugetlb PTEs with the uffd bit are used by
-	 * userfaultfd RWP for access tracking. Plain PROT_NONE (without the
-	 * marker) is not an RWP fault and is not expected on hugetlb (no
-	 * NUMA hinting), so let normal hugetlb fault handling proceed.
+	 * Protnone hugetlb PTEs with the uffd bit are used by userfaultfd RWP
+	 * for access tracking. Without the bit there is nothing to report, so
+	 * just make the PTE accessible.
 	 */
-	if (pte_protnone(vmf.orig_pte) && vma_is_accessible(vma) &&
-	    huge_pte_uffd(vmf.orig_pte)) {
+	if (pte_protnone(vmf.orig_pte) && vma_is_accessible(vma)) {
 		spinlock_t *ptl;
 		pte_t pte;
 
 		/* Sync: drop hugetlb locks before blocking in handle_userfault() */
-		if (userfaultfd_rwp(vma) && !userfaultfd_rwp_async(vma))
+		if (huge_pte_uffd(vmf.orig_pte) && userfaultfd_rwp(vma) &&
+		    !userfaultfd_rwp_async(vma))
 			return hugetlb_handle_userfault(&vmf, mapping, VM_UFFD_RWP);
 
 		ptl = huge_pte_lock(h, mm, vmf.pte);
 		pte = huge_ptep_get(mm, vmf.address, vmf.pte);
-		/*
-		 * TODO: fix all cases where uffd PTE bits remain in VMAs that
-		 * are no longer registered with uffd.
-		 */
-		if (pte_protnone(pte) && huge_pte_uffd(pte)) {
+		if (pte_same(pte, vmf.orig_pte)) {
 			unsigned int shift = huge_page_shift(h);
 
 			pte = huge_pte_modify(pte, vma->vm_page_prot);
 			pte = arch_make_huge_pte(pte, shift, vma->vm_flags);
-			/* huge_pte_modify() preserves _PAGE_UFFD; drop it on resolution */
+			/*
+			 * huge_pte_modify() preserves _PAGE_UFFD; drop it on
+			 * resolution.
+			 *
+			 * TODO: fix all cases where uffd PTE bits remain in VMAs
+			 * that are no longer registered with uffd.
+			 */
 			pte = huge_pte_clear_uffd(pte);
 			pte = pte_mkyoung(pte);
 			/*

-- 
2.56.1



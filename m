Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92FFB606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pz2hXuKZ
Received: by kanga.kvack.org (Postfix)
	id 593946B05F7; Tue,  8 Dec 2026 09:50:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56B096B05F8; Tue,  8 Dec 2026 09:50:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 459F76B05F9; Tue,  8 Dec 2026 09:50:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	by kanga.kvack.org (Postfix) with ESMTP id 188896B05F7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:50:53 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7349C160B56
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:50:52 +0000 (UTC)
X-FDA: 85521102744.07.7B80DE8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 98A45180005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:50:50 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pz2hXuKZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741450;
	b=iIJJktmSIUjopHP9q8jt3IHfr1U4s76wp3UJYOwA7jSTjVEuKb0BJZEg+XeomREZw4TnLG
	UzaKUcWAMQuP0qfvv0IUaNhuUyaIEzeCwOrVte5olwavKHsIB+JCmrLxF4L2OSEx7PqjRL
	CN0qaBvuwWiXGWal+vNXY5eeEpHNqCw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9RiW2GCn1Qu6e3FdgeLepTXBc2ezcRTL22pJkQHcXJo=;
	b=LqKB2cl+8hhZ3U2sxEyxO2WrskZCui6EwX6n0VLDaFJ4D/2vn8XEw8SMsPNTnUy5rjOJ6P
	CPsZ3J9QKUJyEN4ijvFJmYzaiO4iRC0XRlxh5a7zq+1sskujDc0Eo6f0HWLIovuWigILRA
	cvm7yfWAxPbLBRlZK7EoVPhDH3LtYbY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Pz2hXuKZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA27140828;
	Tue,  8 Dec 2026 14:50:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D9B1F0092B;
	Tue,  8 Dec 2026 14:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741449;
	bh=9RiW2GCn1Qu6e3FdgeLepTXBc2ezcRTL22pJkQHcXJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pz2hXuKZMV/Hd/uIY07z0NKr+DNoZKlh9LTLQDd4rB1HMVEWkGEMlTlnKF+7Ma21J
	 iL3/4MrFPvtqUQkaLCzIbf0G0byiAN70JNWbV6OJ2+ag+YO5a7SHYG42rH/elhhWeF
	 F29GnRbZ4LWDF3aellvQdv86OkenRLcHzSlHyPrk7CguOk0ARUKaeckMb+1ENfL2FD
	 SsYLB8kq+TindEeHfS2npkFIz2h102irmrcDty9LuIobKQXt1Y+FKPbcJXBNz3FL5/
	 +PHwhKogn6bXsx1hW+Jvbbm9NNvDKOzoU/Hk2eFbqrLf3kwyaUSHzTSIoC4hQWRVuw
	 UN4zodEAzz/CQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:54 +0100
Subject: [PATCH v3 02/33] mm/hugetlb: restore the reservation if
 vma_needs_reservation() fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-2-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4310; i=david@kernel.org;
 h=from:subject:message-id; bh=hLnUVbGypYRam3eb/XnqvpM227ngVD5Tp2iuXjvV8dA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMVjM7Zeev4s6mdq05detb27rZNWZ0+NXxjp3+7pv
 Mxs56yMjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACZiVcHI8M0xy7fmz9FAI0V/
 Y3H2+8lqq8v+xm08eeTx30gbpey4Zob/TqqPjc6cvtPeaNvrFVAy8Zb67Adeq8T1zmrNbXlU3KP
 NDgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 831f9jmewk5quff5d7k3scneok9itpjb
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 98A45180005
X-HE-Tag: 1796741450-409185
X-HE-Meta: U2FsdGVkX18rfZ4esdumAs1kp8UBY3cDbPBRgn6iJkTDM/tD8NXx29x3CCVSPKx2OLcphEg7ZHgyCMsgOLV1otfpHPJ8p4MrRs39gq1hQbZfa1iBbnO07wOR6IwRg/LAQK8xXmWHiwITggs53C+0BCiWfarDQCFOv0/F7mfwvAGu81eyhO/j1rbP9ov2K3rhNxIpbG3QNprPdwdGFqSLZclWfCVfey0hGXum3oxRGRvh5aSKlH1u+S2iBFupIqgsqhWIh3bgxg1p++9qnICXN+NKDBpxKjcaYEhpZIZ9WaCgV0FXl+JbV8XpQL1+iaJfUTwj7iT3chy+zW3jrRo+oUl+WyXf3yH8tCtiraivKSxtlJ1Ymz5e1ySD9vik/41P/2HE1X+iJ4fAMk4+nEmufkSp8K6PUB8HTY17OtrOH8k2pU3rrRJvYOBLn9Sn1ai9bz+ZWQarFGkRBcBNEBGAT+ebhJaPmz16ndJ0xUF6aA3GIxQCjGlUiJv4NOusTsdYMtwHF8rEz+ATpOmea9yHAaKECbbsqGJEAaIv1rT2g0xmtZLW8TK1VTN+Cwm5sWGvnoLFk6Ja3cXMViPp6YN8gBVTaC2H8KWPEC78dG6+6dvvwnXALW3IL5RIL75F9w/w4HziTvONpQc+lplvuJrnObMSf7pT9X+W36KELL99XhV2KHbGBy96/o8yf6Mag9FIey6tAmZvFu4bWXnkldCe8BhTmouhugdj1Z47hgZykcGxZlscVKmx3nJ0rqGI2Hk4XM6EYcszUE9VxEdVAyFH82Z+kD7ZFvRIJIZggwUA+OE4SL5RMJXAVMUtC5ZwjcaVdDlsLhf/uKtuSTORRprtK+KzYadmDy+T/ug6qPQquczzqgwPhnZtSez1n7YOhZcn17PAIU/FNUUHfKC3G/olPtaBWzoBBvHX9ASWLNX58eqpiysaQ+MFEkjJgiSWbX5mModrP6VOvN/wNeIt/ae
 +eFB50KY
 F9XWZnPJ8+6fqMSvs30vzbg4+l1T6HNbS/xafpwKhxgZZ/IjHkpBbr3FyirUEcekNqnr7UfMR32ZhkEbALwnR3isDmsaJ0iiGe5A0Vj+vlEtwzlMW6nltTPl3kmsUKw/A03b8h9ZOeP7yYvL1eLt04k4PvqnNYSITMdDmOiw70hh/P38vdLqfRySSFyrS072VD9ndr9lqlEr2p0PCJ/Q2M52nygTt+UhJ5c3I537Ls5mfXJL9XOzaaRz/NrsFxlfvciWO3QqN5XCYcIfXjM6/HNDf29F1IIcTnZAya3C7IWP7ScgcW3KGEFwY72EdhYUEeofLAB9ixqM0i0sLiINpWgBtjjMllG/x204FosPN0HWRQbXIEUxSNOHlxVj8p32j7S7JijsjO9DiNOJyE6zcUvCZxD1kiidz+USLY+cXK5+HFgMZMjEQpLBZmihaoEJ6gjHUekI2UNMzIQfRv2jWo7MPOqnUtD90424ifNvKNyX4EMt9xdPL91Avdl0WRYZhi5+h0uEEmpgEG+T/jkalej6K8S13FtSF6fd2po40qsnucUwebrMmy3vZ8RJ84fWNPr/L8JOtEdETThuhghfdZC9/rzQC+E4J5qmVmlaqbsBlGus=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we fault in a folio in a shared hugetlb mapping at an index that is
not reserved yet, for example because the mapping was created with
MAP_NORESERVE, alloc_hugetlb_folio() is responsible for performing the
hugetlb reservation for the folio's index in the reserve map.

If something goes wrong before adding the folio to the page cache,
restore_reserve_on_error() will call vma_needs_reservation(), which can
fail to allocate a file_region in corner cases.

In that case, we will leave the reserve map unchanged and free the folio
without HPG_restore_reserve. Consequently, nothing backs the reservation.
The same happens on a min_size= mount if alloc_hugetlb_folio() took the
reservation from the subpool minimum: the folio then has
HPG_restore_reserve, but we clear it when vma_needs_reservation() fails.

When we later try again to allocate+populate the page cache, we will
consume the reservation for that index in the reserve map, although we
never accounted for a reservation. This will underflow resv_huge_pages
and the subpool usage.

Reproduced both cases with fault-injection, failing the file_region
allocation in restore_reserve_on_error() when the first UFFDIO_COPY
attempt into a MAP_SHARED|MAP_NORESERVE mapping fails:

(1) memfd, after the retry:

	HugePages_Rsvd: 0 -> 18446744073709551615

(2) hugetlbfs mount with min_size=, after unmounting:

	HugePages_Rsvd: 0 -> 18446744073709551615

Let's fix it by setting or keeping HPG_restore_reserve for folios in
shared mappings in this unlikely error case, such that free_huge_folio()
will restore the reservation.

Restructure the code to make it at least a little bit easier to
understand.

This has low urgency, as the file_region allocation is very unlikely to
fail.

Fixes: 846be08578ed ("mm/hugetlb: expand restore_reserve_on_error functionality")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index f46c85fc0cd0b..bf2265bc6eb71 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -2730,21 +2730,27 @@ void restore_reserve_on_error(struct hstate *h, struct vm_area_struct *vma,
 {
 	long rc = vma_needs_reservation(h, vma, address);
 
-	if (folio_test_hugetlb_restore_reserve(folio)) {
-		if (unlikely(rc < 0))
-			/*
-			 * Rare out of memory condition in reserve map
-			 * manipulation.  Clear hugetlb_restore_reserve so
-			 * that global reserve count will not be incremented
-			 * by free_huge_folio.  This will make it appear
-			 * as though the reservation for this folio was
-			 * consumed.  This may prevent the task from
-			 * faulting in the folio at a later time.  This
-			 * is better than inconsistent global huge page
-			 * accounting of reserve counts.
-			 */
+	if (unlikely(rc < 0)) {
+		/*
+		 * Rare out of memory condition in reserve map manipulation.
+		 *
+		 * In shared mappings, the reserve map has the reservation for
+		 * this index, so let folio freeing code restore it.
+		 *
+		 * Otherwise, don't restore the reservation, making it appear
+		 * as though it was consumed. This may prevent the task from
+		 * faulting in the folio at a later time, but is better than
+		 * inconsistent global huge page accounting of reserve counts.
+		 */
+		if (vma->vm_flags & VM_MAYSHARE)
+			folio_set_hugetlb_restore_reserve(folio);
+		else
 			folio_clear_hugetlb_restore_reserve(folio);
-		else if (rc)
+		return;
+	}
+
+	if (folio_test_hugetlb_restore_reserve(folio)) {
+		if (rc)
 			(void)vma_add_reservation(h, vma, address);
 		else
 			vma_end_reservation(h, vma, address);
@@ -2769,11 +2775,6 @@ void restore_reserve_on_error(struct hstate *h, struct vm_area_struct *vma,
 				 * on a subsequent allocation.
 				 */
 				folio_set_hugetlb_restore_reserve(folio);
-		} else if (rc < 0) {
-			/*
-			 * Region cache allocation can fail even if an entry exists.
-			 * Leave the flag and reserve map unchanged.
-			 */
 		} else {
 			/*
 			 * No reservation present, do nothing

-- 
2.56.1



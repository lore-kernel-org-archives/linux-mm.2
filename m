Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D45B606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNK278Ja
Received: by kanga.kvack.org (Postfix)
	id 4BDCD6B05CB; Thu,  3 Dec 2026 06:40:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46D566B05CC; Thu,  3 Dec 2026 06:40:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3354E6B05CD; Thu,  3 Dec 2026 06:40:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 13A336B05CB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:40:51 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B2E0C1C3E58
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:40:50 +0000 (UTC)
X-FDA: 85502479860.24.86D3664
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id D8C6EC000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:40:48 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JNK278Ja;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298049;
	b=Ni90EmvTiy9Xf+YN3lC81WXLr1I49HpskqoCbtqRbkysVkfGLiN66NSUeOTDOhZHpXRUiC
	ty6bxo0SAbuwaz5uQ6Akxo3fuNddk1Lk61CGOoHcd0z9bnC2EM9wlw2OS6dK8tb9eN1SO3
	bNrEa+NJuRmDfOL/mVD2Gjx1H6uqKfw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cSqD+8UlskTv7mgdCc9419Y7CFLuR7TGiO3s1qop0oA=;
	b=Gu8dG7Ud/N+iiJDcw0U/NspFf5uBsPL0d8s2lQWSTkFMxkXerOzIhy0rxIbF5zWc/2fDrw
	fTruu0kXkRIJ7SFEc2PoWtBZpXsogiKAG444wU7PUUnHR/TvS1hJpn9WgSbhSDL0fCUE9o
	gP+c5NXj7Kw8swl1gNINyqbjUG9cwgY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JNK278Ja;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3A58B41A2A;
	Thu,  3 Dec 2026 11:40:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD17A1F000C1;
	Thu,  3 Dec 2026 11:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298048;
	bh=cSqD+8UlskTv7mgdCc9419Y7CFLuR7TGiO3s1qop0oA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JNK278JaWgOMtxl/V33jdFG8G1cNKgFyxK1uCHCJ64JoEERMRur79Z7pzcyEckEQZ
	 LC4dIjjnqPQgcvtpUt6wwQwdPWq8WzQZEVUz5zChi5LNXa3jnA21xgqaoyQlMXnVrX
	 GJExm3ua+eyprRgz+coef5rnN+hpSCoYdNeYeKyag/SMeZd94yaRr+053tkOY+DA16
	 ldpFKY+A2M9Wmlr+jZ9Ehpb69wr6uQSd8LAkncDVAdcgpKDaLF8swlSt/mHZZzTJOo
	 H7grp+eK9AI1wcgQFi+psdIsyJ8s/tb1fQzb7PdYjNZuKhQxWrHt51LdVXGYhR608q
	 2uOvjA3D7WfvQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:35 +0100
Subject: [PATCH v2 12/35] mm/hugetlb: fix truncated copy result in
 UFFDIO_COPY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-12-9bbeabb555d2@kernel.org>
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
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1725; i=david@kernel.org;
 h=from:subject:message-id; bh=gA5tkQZRd1kz8/a13j8lIpyXcJc5fu4c77Hn2SDlCxQ=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6qNYzy8DlnmTjV6q8as6t/x9IblXqvyxBOtHcwXu
 soWy5h2lLIwiHEwyIopsgQF3zd4+XJdbbUbHzPMHFYmkCEMXJwCMBEXUYb/2Wftdl09U7HpetOq
 vpmLGyI7QwMTpj3ps+qxikrd8WduGcP/+MNzjnn+4TtavWDpes6//Is+vaj/YX5Y/+0HKZu4gNd
 TuQE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: D8C6EC000D
X-Rspam-User:
X-Stat-Signature: 5mmmn4bjtbyfqitsrtfnf3xxwfypm3gw
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298048-168454
X-HE-Meta: U2FsdGVkX19k4oGG8LNwk3dYBamj4RkL/dY22nJDWsmeo4y0PX7DyhnCPPIiDsmuN79JjMdB2/w7Ct7F3q4oxJch45ELkkRlTBcPoCfRXwrIfMcJXdalro1lXnUW1pxFONORlrRN2KehuwIW0zMgdvJbzdTpGrV1M0zWA7URU4hKN3rwcCxiUuCpCewBSosbofgh5JYlIs+zVstunkwEv5HNUhCVhsXI4s5vcddoSd4lf+KzVjICMITnVRrQhFBG1CfkPSrUARhTbzyQ71+ChFk3ZYAkToVme93aHD3THr8wTZRLqMToFzuY0ozYXVECOGmNFTgtKjGebsb/lf7qgW+J3cBWgIObe/yS5TyRX8HiyZC2P6dzJjJjfh1uZ4KLBkDfkcq5KS/ixJtlEK1WGJIFhyutdvsCPHGL1FfKfS0qtNKipas6jfBT6f+edbVfLAK0aCg5l833Qxhcohp+kvOdRigKvK/WU+A2NxlVH2jgbEC3s4GT7QrHcvcMxC5UwpT5wEC5RQbTSTOa3+XuCqB9wCEj3xH4pmkfa+K3yjfbuSsflXuhkdvv56+z5cGHi21HsB70s1Iuj7zaea2ftNUCCTQRqFk3uJUfiQSeDUksIOt/PQmJ+eTBxvR9QUyQ0bmzoALi+RTgzT7UdHEanpHO5t/MiZP1Q9K1L5c4aZ0FiHmYaDSxCjGWXlWLN+V9kuEtEEUkZ4PLExf1p4cuh0RieH/ipaprcGaBnVt9qtYQsNAG0H/KZMVC66lhG6abcRr81Ra3jQMgqvBnDAPh9YDrvWyzHkInOLWr5j2prLfDAuE7gILN00R56qjBYIXipJgraiwnqmHdeuBcHFHfebFr27XH8LDwS27ezdUWaGx1JA4Sc+EpHUm/IYHD7R4h8dGCQ/UvfH8GVn5Ds+GzRhkAhkcV8lV+9c3jVlJhpSuGcoBiA9GYgtIZfL+PWZDXeSkeBltig0i/YAzqGxX
 8f6bcIS8
 BSh/5hnum8PrYnyTrxl+foUpJguZ5+at6q1+NIxnWqyk7JnPmFYppAwKe9nQL4gSI6GRB+Q95XWc6cSHCiupxWGaTbgVncnUR8HVGRz/RCCtLmy2N8wWeemo1fY+hW+VfmCQIq0LtNr4IHtLMO5zL+AbPlETHe9/1iP8fQ1iaJjkEigGLGjdCzXd1YE3DsuBhZgoCvb6fSqTh4DF08qv/ilL4jnvfRSuz2VoJpixwa5ZmLTTCfF27VSqK9ps9fLoOKHxAS84wbK7PUNePff5iohfDwQdVAoMNknKwybYAW9NJRqalb6wSuYSSmNI6Ld5wFuamZL1dXoOn6In681aOrUaNhEQIK6WbLmur+2oDpzN/2okP1sz7oh5XyVQKkFzCAXiIYw5asxHtRLsOUwldhR+Dm+pmW/Cyo4RdpYXF3reAC9elEK+2dxkL5o6bSR7eMJIv34N8vYZSCYEq+p8r5AsdCuJYJZP+s62A1NwhXXzitrZpFSKH7AN+ZuDBHcBkPE2yGaZCzJc+bP/sO1EsPQs7DwZrb7ooQ6w9lE3nzb94XCLs8dfohA6WXfXQb+Cn1QaV9ce/cB1tj0Phkr/4FB0l5lya+saFhB2eo74mZ2ceLA5F6MpAVqTXDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

Folios that span more bytes than can fit into an unsigned integer (e.g.,
16 GiB folios on arm64) are problematic with UFFDIO_COPY: the result
from copy_folio_from_user() can be truncated, possibly indicating
success instead of an error.

We will then continue with the folio that has stale data, and make it
accessible to user space.

For example, if copy_folio_from_user() fails such that the number of
bytes not copied is a multiple of 4 GiB, we'll get an effective ret ==
0.

Let's fix it by simply testing the return value directly.

This has medium urgency, as it's an information leak.

Fixes: 8fb5debc5fcd ("userfaultfd: hugetlbfs: add hugetlb_mcopy_atomic_pte for userfaultfd support")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: cleanup code and description ]
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index d7ced61b4d2d4..0d242ebfb07d2 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6606,11 +6606,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			goto out;
 		}
 
-		ret = copy_folio_from_user(folio, (const void __user *) src_addr,
-					   false);
-
 		/* fallback to copy_from_user outside mmap_lock */
-		if (unlikely(ret)) {
+		if (unlikely(copy_folio_from_user(folio, (const void __user *)src_addr, false))) {
 			ret = -ENOENT;
 			/* Free the allocated folio which may have
 			 * consumed a reservation.

-- 
2.56.1



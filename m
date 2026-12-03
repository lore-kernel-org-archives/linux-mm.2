Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F6C7606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkWFkTyv
Received: by kanga.kvack.org (Postfix)
	id 66EC16B05D2; Thu,  3 Dec 2026 06:42:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F7806B05D3; Thu,  3 Dec 2026 06:42:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E6476B05D4; Thu,  3 Dec 2026 06:42:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3270F6B05D2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:42:22 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C4B60140656
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:42:21 +0000 (UTC)
X-FDA: 85502483682.22.CA01119
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 04E361C0008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:42:19 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XkWFkTyv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298140;
	b=TAPyegCrh893D6iy+ubVnUHsRv5EcUE/CrNNyFvZLoilJ2I+30WVIBF19npo6LHGb1r4HQ
	nlUfS3lpkp1lMQ1gAb+V0PhvpuhxTlzBQ/hGinS6on+Od454iEJCtaG3mojnMpOl1qzlFb
	+RnzB03pIG9SqKkuC7dR6YGDSoL0f58=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298140;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kKSk+K1lZ8BA/NuP5ptOPoUUpV4fKGxCjJgOl6oCmGI=;
	b=RwTOHL8DXLS1TWG6HCj4SLuRmf/JfGNpzyR76nNHI+pRtt3+tHJfSHwYdOXD9R1DQjDKu1
	6+rMpIzcw1SNUJfRh2Uhb2B1C2OHY38JlP0IxV/DPsdNtUQllYcvjMAeEisOALfVxU33HZ
	Em0Q79JK8tfj7moj8SHQ6lD7IvlFiqs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XkWFkTyv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FF14627E4;
	Thu,  3 Dec 2026 11:42:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0DC91F000C1;
	Thu,  3 Dec 2026 11:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298139;
	bh=kKSk+K1lZ8BA/NuP5ptOPoUUpV4fKGxCjJgOl6oCmGI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XkWFkTyveVp44ll3p7MzpXo4XTCnLbb/JMFf4qHa1eVdCmGzwQWDc0MyeHQADI3av
	 AjCHsWkf2z1kc1Rxbyf1eic1hH6j1+ENWH/jXMPY9S3CHLrALSD5+eciOokiwMb4NK
	 K6EKd7rHjSQN63XrcmaZzSPR4ZO7tONSY3mHXttlxl3UtX3cAXQRhTd4Gucx6Eq5G/
	 QDCcsNkO/fmwIlxT9FHGV7PGq5P4ZVN03oFhtOzhQd1+tfmCx/8RRU3fBs3jTW6LEm
	 GziC/MiQwXl1ogzVOsoy8fSPeZ5pmemd0cSgWBis0zDQimhBhsk7zfCIRG0jQTWzD2
	 Yfm4GfVtwauqw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:41 +0100
Subject: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1967; i=david@kernel.org;
 h=from:subject:message-id; bh=IP1T7MjtGphxN7M3XfrLxhf+XjSNGN8FrA+qYH1SHIw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6q/fuHrm+d04CjD4vXh0o8Z3KsO567LmRFo/YlpW
 0VDgsirjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACby6h0jw5qlNzoXL1ZbGdCk
 +bttq+zMCcuCOSamvpb7YFHa+efjtGpGhhMTjrl8kaz6FHDGJMDnq3TAX/Eo/alLGl7waVqHKkU
 sYAUA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 04E361C0008
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 4qrsd4n5f877skbcodowtphojfmdxjj8
X-Rspam-User:
X-HE-Tag: 1796298139-508024
X-HE-Meta: U2FsdGVkX19KnxHOog/IZvs08o0vOfWv3qaXvGGtMc39SMof0jhdODpBaeu0XlvmBajyPNq3Q7bnvhkPx5yBzxxDWRwLqneDX6MF97fJvBuhrSGrL4a+4Zm037U3BfS1beFlFrgPKgR4a/3X9jGMPwRBui81x7hlEZG3oIifLc4Jutwj0zGSOk4D8VZ4FyLstmtRovoSHxPOkPMYf1Py+BSoGIi8JcDrSXPKema8rgmtdXZWns0PrfKnDwOt8pOQeqGiTBqKDcqGoeqgytIJc09flNmyTd9jI+dOz+TsXYvBZl82zOzaPu4PtIoJBgw2tMOgVA8qDf1te1bHBcm0EU8duD9xe+bG92U9Wx3+DkNnToi68PdOKq1xhqj2WlpXAGgQ4uYSW+p3pZcwm7RFHQHlNzXIlIt6y/rjNEBGHSwXqW9P9dUgCAsEzhZtLiEsslhUeUO5hGUgA90oMroaW51+T92LQ6+r9vAfD86Mc500iqRNOeGTk0Edv8b4j/4bv38GLYK3MlD9TYAQ2o/1v+lprXVho5dQitQpZ8o6R98fG1SMzAQ3X3X/2S/Od0bi/1gf3CLsQMqywAyF/vHAN2eTqXoLCOUPySbY73x2elILTX7WGmUYWGvDOPQyTijpz73ACwIuGWhC+MJqFogvpx5oT4auPJBgXhLtpVVsnps034IfyJLmgZa8rod94iP4GgC+UlI4ytK7X1LNvp2bhia2SQHmndxJUmwgwK53dxwVRdE6BpSopsyLYrds3aeGkKIrvs1i0CWHRFhQ6sJ8nGdUItONr3kAUwsOELYV6v9Lh4r6oc86YbsfhKJhAGS7LDwxeanQdxRJWVbn8lwpmbBaVjCsRUR0R8KHrr4/N3Tx7ztAePuf0BxCRgpPCjL7ZfNmUZOl4D9X7mdxYp1EA4b4y3A4hQkA1orHOoLs513CFpHCtt5XIp7e8ymTbJ3kM/b62zmoCt43/TL18lg
 7oQY9La2
 /EuGYtWDAWrSnVbwcvwCW92J61Q/B8AKmxV5/j+HbKPUHF0tKW5bR2ePKkB2te+0oSuuG/oHqUU7AeCcOoN0KTrl7/PGT9dCMok9R5g7dRfmrtQTJDAKrV6vcPhn6EZLxaQthYkAa9VVWw3D6ae/xV/jjbI1iAeh3wnaRlEkCQ2ierUH62Kd977drscwnTJZ6VYpcKWKBZZkPe6QWHj8FX+Lhr6noYpPEEogv3Vu1W/xwfXvmlsVzV9BIfzZDoptLMj8l4I3tamtZd4mMDKgZlL2QkoR5hijf2nxQovUar9zYHwocOEsHhfjQMNAsmDjwWEcCSaXcaDC/0+18WUz/a6GtAmufkXRtT02RUbYDxNkVh1eSi8nwi+CNFmS0DLbOataBAg3EaqLm7vqGoioKNR9rHfMxfvs3r1XBVBJEfyLihJQR6nvMoc9e+rRS8X9QE7pk0cnaPBvvAlf2CSWsM0Uj6PZiP1g7Z8HTZ8/eLDQeIY4fi1n7nMLnMb4gBHlAJ82GLBMZGA8PAUwNJmiQsJb960m125R0Z9fQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When truncating a file or punching a hole, hugetlb_vmdelete_list() uses
vma_offset_end() to translate the end of the range in the file to an
address in the VMA, limited to the end of the VMA.

However, the end of the range can lie far beyond the end of the VMA, and
on 32-bit, calculating the address can overflow before we limit it.

Consequently, we might unmap only part of the VMA, or nothing at all. For
example, when punching a hole covering the first 4.5 GiB of a file that
is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
hugetlb_unmap_file_folio() later unmaps the page cache folios, but
anonymous folios in private mappings, and for example poison markers,
stay in the hole.

Let's fix it by checking whether the range ends beyond the VMA before
calculating the address, which also simplifies the code.

This has low urgency, as it requires 32-bit and punching a hole that
extends 4 GiB or more past the start of a mapping. No need to CC stable.

Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to take a range to delete")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 81c5a3efdc4dc..9b2c61339f830 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -363,15 +363,12 @@ static unsigned long vma_offset_start(struct vm_area_struct *vma, pgoff_t start)
 
 static unsigned long vma_offset_end(struct vm_area_struct *vma, pgoff_t end)
 {
-	unsigned long t_end;
+	const pgoff_t nr_pages = end - vma->vm_pgoff;
 
-	if (!end)
+	if (!end || nr_pages >= vma_pages(vma))
 		return vma->vm_end;
 
-	t_end = ((end - vma->vm_pgoff) << PAGE_SHIFT) + vma->vm_start;
-	if (t_end > vma->vm_end)
-		t_end = vma->vm_end;
-	return t_end;
+	return vma->vm_start + (nr_pages << PAGE_SHIFT);
 }
 
 /*

-- 
2.56.1



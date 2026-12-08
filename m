Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13A0A606A693
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eA4m+UsD
Received: by kanga.kvack.org (Postfix)
	id 21AE86B0611; Tue,  8 Dec 2026 09:54:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F2116B0612; Tue,  8 Dec 2026 09:54:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 107A46B0613; Tue,  8 Dec 2026 09:54:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C5A456B0611
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:54:23 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6F2F114071F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:54:23 +0000 (UTC)
X-FDA: 85521111606.01.F51BF73
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id BAE2720009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:54:21 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eA4m+UsD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741661;
	b=R2f9/UCg3wByLHNKBq6jv8lzIfBvd1LwhSyQUBMcLltTTgPbMMXgmPs84ab2M2jJIGXHHj
	rkU5XPf5XvPHuDNQ5SJTzMx8iRKaP3go6O0eCNLUADzKkD0Aae80cAybl1sxZmUly63C8Z
	dasKMtcl1AA/kUBcLc6WH0mvNaBa1c8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741661;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bVckLk8KPYXrZEr1ymhl+RmocRexTmEfcOv/asxFmLY=;
	b=vsJvWGo9SmRTHQZVhFxiPZ4ugfP5oZtdGve0eBash0D2fIQMOSfHhUzPI02wIyg1a9GY2V
	1+xrugafkQr5aS2Dor9LWP6lhBa2+6QkYkqe6he8ZkBBWdjkl6NcMCXAglahSuKtWlPS+D
	RLWYAdEUiadm3pmSx/FuEQHsU3CyaU0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eA4m+UsD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 33F0B62630;
	Tue,  8 Dec 2026 14:54:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A871F00A04;
	Tue,  8 Dec 2026 14:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741660;
	bh=bVckLk8KPYXrZEr1ymhl+RmocRexTmEfcOv/asxFmLY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eA4m+UsD12RORtAvElNXSWsNJoHe3HrQ/PWCBktUn+wS90+wp70isCwDp0V/ESCai
	 La82tfLD23qKrnlbEdrF4igS2SPhUREpLNncMaa7UZk4IIqERf8tWymWI5rtkeL1A7
	 n8zvPytPk+7jefEcUV8tpVz4RpqUUfE8frUw2/CreSvAea8tDgSh+m+Uo8dhEamfo7
	 d7HpUui1gtNCRB4RPvXsX8IYqb/qo2gKNpAAxGfo85gZeGTrt1c0GOOXYPYtgNme76
	 7IfQUaZ45MEHZZDAtKy1vVIqoW0WlAOccZKx7Wyo7d6PDpqtz2eixkrmnqRG/zyLp/
	 tUbpmP6g1eamg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:08 +0100
Subject: [PATCH v3 16/33] hugetlbfs: don't overflow the pseudo VMA address
 in fallocate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-16-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2581; i=david@kernel.org;
 h=from:subject:message-id; bh=kIqiSvfXSMlJAjBZbMXdivfhyuuc+Zfv+cK8/JDsa7M=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCVeK+9jdO0XseYIFl396imft6vlVl6b/JQ69sn7V
 p1qnrCso5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgImscWJkWOZmO+fz3HzTst8C
 XvXFe1tez3vPzWq7LYufodDB6qjxWob/Due+nP6k8izk0A2RCsbv0xcwuS2QDcnMnvR635fPzy/
 0swAA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: BAE2720009
X-Stat-Signature: a4ner9fp6ydj9w49rnq3sh58xxqkmb5d
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796741661-987951
X-HE-Meta: U2FsdGVkX19ZBEcggh04ittAm09AHhFq0WI0HnJeF0MQ19HTwJ3If2ZOGHrAvuUYmh1ji7rMknNuFIZqKtQRlNwbfb0Jpcn3R+K5JVhHhJuIrkSOYahRr5AToLlOXIi9mzS1MOEFw9Wn7+j5KG7sfMSihDufm54Kx3mRX5tL7Xj8smMFBEIRz0sa7pSfKR1kiK0iRJG5YgaDnrB+JE0Yp4DZbkA/36Z9v9FT0ZqPcRY+Gt3NzB5G4FWtebDKIr1IdiDbM0DyP669mhZmGIOeU4Mvnz4ZlYLpMyFVWM2FR2cGKIweMBJ1suirk7oJN2xvtJvWuvuXiKrLsKP0b6DAW2rs98kK5HCkUX2dTMUqVyvwftHqXzwm3iPZ4a6b4yzmjatDc317eFFxqGnZobxu5H3dxpnOHpR4VH8by5qh9oeSLNVR0CGsba5TotZ5a2RUo+ZTp79Q8W3410486+wwFhUXf6QuXnZVizHwCzBqJFqaIzmGLRJZ6Pab9Kjkc5hqvflBefxMStAE4taH6k/79ivD1reEARKhtUYtddhKcg0LII8RYVVnxCg0p+fqfNvMSzuJ+EQbrMcihqSkZwBcLxAbNMA9VzuL9FDL2e5iDfn3B8kLR3RSPRCmE9q+l5ijtIOgfz2aZLBp5kmbCtZuDiBl8eBwYf/AGHNxSB/d6WrA5hFXLe7XigUpgvejBymnanvz7AA3czHuuXGJbQGuzjcp0r6xVDjOnLF4I2j4Ip7Y4b1yKuxWJ2IUkeQ1tFGlH6dXEtg7VFVrv5Ci478WsNr7s+KcYI3T3pA+h3l12qchZzICBowlBhCfUobn2puizSfF4JgeU+pFM02y0P1sL9Ac+BvwbqmyfqQS6qjX7peIqvlTqm2DAScZKqI37chO+verdk0HsXsofGTJ1dYynRrfXS3ZdkETNMqb+B752zJxvpPa99QIUM+Ir/fkzZ8rNFv7rXbFW0FFMZtFTif
 4sFsCsMT
 DfierPAUuKLBG3hx2oqf2hAEBPCgKWr3ACgZ1nZ13ljgq/pWH9tbuMu5qF+gzjrkSRG5iyxdrBoUOQno7UxNSucYXC37Fa1NRswLplAAogD1fambtujNDp/ZqxM5wHSJGPSheszHYNI/x3skHZpxSocvGXQOcFjdDXRhIns/prYdI1ICt8oWdU8U9VDA+8lo3E/bvf5xx+EGQHbL/FKrv3MID/Irva9cP/HbtDV3HGQH27wRQGdg9J6OisUJZP1OWq8nnuXdhmL+EQg701rUsMdH0rYN84JNOnRxHlO4vmJhHhkg7oUzKvJPj1hoGXbsn6lAQBrlZZYGEOnDIy3FbAIaaWnclCmQJhxsfe/V4l1DjRw62bXdLtzjIZumPNTPds1q4hxihq4DilKPCJVQTVYNWOXt+6YZvOhBYvwhWVkoD22tNG3iqibjb5hMVJp/riRrOktwwBft2SpUL29fBWPYGdJ4CWvOMxXn9JVp2OVK+vCciD4Vy3/s28A540F877W4T5p1TYknYbWah+sgmNyKoAEzglgpqbL2ukR3+fJdR7w/CC3rBl4evgw==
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
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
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



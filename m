Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59FC3606A33E
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQavj6W8
Received: by kanga.kvack.org (Postfix)
	id 74AB06B0613; Tue,  8 Dec 2026 09:54:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 721E56B0614; Tue,  8 Dec 2026 09:54:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 638346B0615; Tue,  8 Dec 2026 09:54:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 42B656B0613
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:54:39 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D979E1A0BC6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:54:38 +0000 (UTC)
X-FDA: 85521112236.26.058A8C1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0FE5580017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:54:36 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hQavj6W8;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741677;
	b=z5YaBAFMfn+nwpgdG3zy5S87yoY8VpIo4rioyABYME3KkZ/7mZyQ2c1SK0ZsgPPtIrT+Gi
	zWE63iwBjvDhUinlAV4DowL+GcjiDTnnrMnFeAuLV9MFpVDhjDZgXIUXeLs3LNUIHg210t
	U4QAvFCj4vyrUcMzjhHRJfoYtjsuWdE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741677;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9oouyHxGeCqdLNTgs8mJG3YqyeZ0y+Q8CO4peTPowFI=;
	b=Jk2CqKRLeO0vkDbpXL9OBDNip/pI6ok0IkZ5LIO7aYwKl3iDQJL1pB3jCRbgJ9b3MZayZa
	pLvIMI3Bm5ey5M4S+5jo0T1z+atd8X5t+1G5REPxfY1dRo8XPDL7BGBo7f8+M5sOQ8bdXg
	9xrDUBahJRjo7mNLkaYz/2RVTEF/ps8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hQavj6W8;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3066540E23;
	Tue,  8 Dec 2026 14:54:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4721F0092B;
	Tue,  8 Dec 2026 14:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741676;
	bh=9oouyHxGeCqdLNTgs8mJG3YqyeZ0y+Q8CO4peTPowFI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hQavj6W86LXlYouV3mrdeqbEfIbjbK0bDrLzWacy3fkGbcXC9Fy/cD4iC+lVAejzL
	 JUdzLISvxKlHhFXrAbkyi/y1m+sV0deqASBO9y6SRMJjpxrqN9xFnPQBo/gAzPu3Cq
	 AttY256H78ZGi49dq52ifyC+0axRVmQ+tF2oLw1SBQg30rjSHYS08WntLgl7/r6OU7
	 LWMaDvo+Mn1hAt1bpQhpe+ucqGzNDjDnZUGP09Bjt0Lako/X6nfiA84X9O3DpC9Rn+
	 hvWcJiZ0jgDgqZouzQSgYdMnX54x//VLPO87B6+bKtsn/7s/lMyjtH8LDe0z3G8/Xr
	 /NyYsrXlnIC+g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:09 +0100
Subject: [PATCH v3 17/33] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-17-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2799; i=david@kernel.org;
 h=from:subject:message-id; bh=ngYG6pk3fXiU5AZCjHHhuqSN//IFFgZGzmDoMfyyiuQ=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCX2vsop8XNSSd2650Z9M/d6X6e4wLN6/qdcTnu0p
 qq9u7ajo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIl8ZWD4X8Usd/j2RaVT58MX
 KhdbceW7Png3V1KPS2j3Kb6WADYhDYbf7P//uoZskI04P+sqS4YN42WDHU++TZf7Jc9irla/8Ys
 wLwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0FE5580017
X-Rspam-User:
X-Stat-Signature: doiss3as59b8oyjcua4x9wgfnajtcx84
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741676-476179
X-HE-Meta: U2FsdGVkX19pEvHQ8qlFkz3vjA2x6Kd0xD9OBYZ+X6N8rGVfzefNuUwJ9s1i8B3LHMVJ2HL5/iZlQxeim3FXQGVXmThGR2dlt1uk+yXs7uyws28H6zE4Q8cDXLf6Pu24rJZigfVX2/QOAvAgyD7bXnSOs7bQewWxfcowTYvHCmJy6/NIZwyHx+21DB2Z6Am21Cx4mNWwUdVAMTuYgMmtHCk3fPITK5YHmR1dYcV17I7HfQKeHyGYw5P439OIdOoju92Nz3xaIGO2tUn6Bn4QJbnA4Ipmo5YQoh4GeF64A3q8nm14yZO6/3DstEBw8AmsmAP5UEA4g47F6yeQDAa7RlaKBJPlPaed1OSvLAT6aR0rmzcNneMcJ4WsaBX/TWvMt+zhVbul06xteiewHsu0S6TnMzLYCCP+hDvioHBGKze3/6dB/h7+w91UlNIAxgsfX8yHjXBy6sNoeBX8SWYPmb/yBBgplSOz7vTm600ZljHd331wP+qgx+BcD/PodNRtcROneqeX9Mzi4y6twTUgJcivGn9tfjkVlg4QNVv0tXlfUqMMhCk3vOjRva6hQ08ebhf1PgHr9ZWofVblZ9cC+f6JnLTpeHwWj0DhRWZE+xSPW54oAUx7o/WAw3rHjNjdL+hbyf/I2Ki0pgptFZlij5SEtKAAV3r035dPGoold4eMhWYvsh+K9THsm1msXeAXQub+MECZsZtVe8kmArsrNvXvkyWz/m2oKAQOX7QxTRHugALnJ3CL2M8vbOAh1pwozcK02W0eDN43Xtkm7NztPFIq5SfhAYG1+uQgs36DO80gNAZjSnFrbsLaIr7JPV6RPUVxKiXvNJ6psydpwUH+ro+hCqF+ZX9ruPRyhChPqt/FJpcO5Cg6T1EY4eD7tKORT/drIbx8WC/Vh1rp3pKPZmeBwBYPMhVqaYNkRu2AnPVNoWs0DMA1lS09HISSVL50vQ/0ytotv4Y6jaHRsso
 jl9UhN1A
 lfxVZzpp1sVekGnKW5o+klS0QoAgMDHS5d57Tjtl5kKxMAQEVjp7Kk8liia/crgp9ubWtpR29gy1Vos6+RnTEvQZk1uPcLhwFw7VzShFlFetxjpBQt0d8UEeOwGTiRauFPOXu6MSUYXUN0DpEOqKhKeZfSXn2hO9QcUqsT4Ga/FD7OEtFyi2DEaL9q6j6+FELPRdnlvuvNm6GZ/UH5p9piES2zgR9zRBFDo5GTvHAa8B2esd6h9+U/3+Vq/uAhm42ig+dFncAzZ+0hlfgJk2MXKJb/esDNTaFvHF5wMVh9UTv6mCSeAsDI1rvqzgZHslaD8YzQ5Matq3xSApri/0UAVoA2p5dmli0YLDJFH3ZLOv++MEAiMcXYlvJEhDmgY/yCAbyU3rI7YKj4Y+Bm+el6p/Kg5qH5ku6ug1pMplBUU+e6BswV37u8fordnRnsAvFlQl1LjKLgZ6Sri44uiXB5Juf/ykOUpaLQRYTFJfUMOy43cEH+/wwuOgZEQEAeDUG7vsjUm4ObWFBkPJZS4+1bzlovkbUwhVYLKSD6+tteo6TIK0R2syyKgZD99nUEhGYrmy6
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
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 81c5a3efdc4dc..f818e157e47b2 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -346,10 +346,10 @@ static bool hugetlb_vma_maps_pfn(struct vm_area_struct *vma,
 }
 
 /*
- * Can vma_offset_start/vma_offset_end overflow on 32-bit arches?
- * No, because the interval tree returns us only those vmas
- * which overlap the truncated area starting at pgoff,
- * and no vma on a 32-bit arch can span beyond the 4GB.
+ * The interval tree returns only VMAs that overlap the range starting at
+ * start, so vma_offset_start() stays within the VMA on 32-bit.
+ * The end can lie far beyond the VMA.  vma_offset_end() must check the
+ * page offset before converting it to an address.
  */
 static unsigned long vma_offset_start(struct vm_area_struct *vma, pgoff_t start)
 {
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



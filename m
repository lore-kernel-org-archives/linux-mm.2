Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 724EE606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOnbo9qu
Received: by kanga.kvack.org (Postfix)
	id 9798E6B00EF; Thu,  3 Dec 2026 06:41:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92A016B05CF; Thu,  3 Dec 2026 06:41:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 819106B05D0; Thu,  3 Dec 2026 06:41:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 141366B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:41:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9E9B7A0660
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:41:36 +0000 (UTC)
X-FDA: 85502481792.21.06120AE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id C4BF3A000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:41:34 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NOnbo9qu;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298095;
	b=bfnWvGEscBD844hMc/kWBI4/TIvPAHc0eCUcPf9Ui1VjjA2wEkMNPk+JyOHmjTOcGq3aDp
	hTk5TlzrbjT5k99pLf80khNw30weGQ1FA+5VzVSsxor0NmYzo9PCZnTkdPMuj/4ScUlD7V
	DrlNTAP6DD18rVvk8HcsiZoddPndPpc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298095;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q0DP9fTlWHSpFSkETYARJFOqfp5wX5Es7lTVhnbRTCk=;
	b=SVErEl0H0BvuTHPc+gWgI/dgeA6kA5jNs3abO+EfcF64Wz+oRBpQ2dB+RBP1j8O8GNfBur
	xcK2LQXgYxLkn+H2NzJOQd9NOjrs5+06l7mLSmKZmDDYWUgZMPVeB+N/d6fMf5CnDqnubN
	xwM1kK3wn2mCQ6TXM+/VzNwh3kGd77w=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NOnbo9qu;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0348244F54;
	Thu,  3 Dec 2026 11:41:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4671F00893;
	Thu,  3 Dec 2026 11:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298093;
	bh=Q0DP9fTlWHSpFSkETYARJFOqfp5wX5Es7lTVhnbRTCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NOnbo9qu9imoeOiBUZ5GxD1/+CILxj0WAb4eh/Rn7fOgEIkSIRgxAP1hTuh0ciZr7
	 XCUOV9WHdUVKtzG+BjGCiFCoyBIecixRGj+xuoC1rlMyZ/R+QVZbny7Llnx6tyeRsQ
	 M3fHxX6U/g7sQcUYw5wWOg43PC9E84u4N5ms7fh2ke8GyHcWHcVmGhHoWJFmduQHiV
	 Bgw4+gjzKFlLEdZX1z2FT6x32xUEKfMivAUrolSEzK4I0Zw6Ca8X/SCXHDKKl/TAGF
	 AwLd9/TYaocCgA2Ysn0vCpzuY7TEcgXCMPANLBftDOguiAFAsNeydYn1TaSZ0BvWie
	 julcko/516sUQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:38 +0100
Subject: [PATCH v2 15/35] hugetlbfs: don't zero poisoned pages in a hole
 punch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1830; i=david@kernel.org;
 h=from:subject:message-id; bh=80KVCaKO68SPJoud2i6XOjnr2pmyTuq7CC+Hf5SEYCM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6ovvtM4fa963eq2vUETtL5+K9sVlmqZHLwh2OV9w
 XFXH5PZHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAExk2mlGhpPerrq1qz0XzXpx
 K616VVXdt3j9qVzpU+9ZVt8Xanq3XJjhfyK/yRIN5q6e1U2a7Z3xYtWKU5b2X5i9dN23q90tD89
 +ZQAA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: kmywepse16tcx8ht9chfa1zcasogzzew
X-Rspamd-Queue-Id: C4BF3A000C
X-HE-Tag: 1796298094-121999
X-HE-Meta: U2FsdGVkX1/pcv2EGOVIjyzFfZ9u09M2XkYUuGd7FOjAV2XiFc1Av63jGv2/eN6KubqoXBksUiTU0Xz/IiTGkYMuYKUeZFQHEWTKq8u4uwgFf48dDQ4vAuBFa67QtrcE5OjnPAEwzzqRDTUpuk8Ig54W04/YRGjR1XufdHNsabr96oT63B9oI/KY1aAyhDzRHvLE5zAvRoJvF0cxlYBr7JLA6ZQSVVU5cwpsdyyB8Qj96Tuej+yG5iXmuPIr6PhI8BGujzi0lkJcR+AgUqNI2/ZgOElTEZQgMFPZoATLuqZzl3yySN897rd1gf3aA6UzyhGYL3SWjX1ph+Bc9n1hl6RgKQvjI+eRGLhubGIhjDBb0JVpHk2ek5D6+tbB47nbtBrCL/TdqJNIdrbnTuemvL7uiVvfebwabzpJeEXGhVOmjG6+JDW/42gsBbeKuPGcakHNEIQGOEOIbo7I1Bc+6ijh11dZouQl8glCtvlsCunbdNVMNCP12W2buXdKv//757DQXnvwA1F8ne+UzWBQihh7n05F/y4g9eA2jqvU+JBFwZeL0CQAISdLXBcDj8l5JbYITfpSZCJIpx3vbyClBw3t5X/WbWaILvaoImw08jYixJeSoO9F+yk8otenAU97HC83UzeuTLoJF1j1z2yOi+BGvvhtUSnYdp3UmgKrPLMWy+yMhngw3EBAAKBonY9Nm8WRK5/clnhcvWuh35317Cy+jsO9ihJGmM8S8F4XWbO4IgrxheP4eOOcZD3NI7nGigwxwk+DID0Jl5g3MECAVJUf1cmrlkKCwdsgU06oqk7k/bpcJ1k0iLvbqrXQ9PAlH+f4eJ7SAeFXyGBhDze1oSZf6xZ1GG4I/qsikfGeK2wgdie/3fOyUWxMZj6XPoLgS6t8yNfdYYBcvXUz6hAXp/mlBDy2O5rVViuABpoQxPFgHDQ6tdh/905p6iGiJI7WB2IkxAV/f+prV0tdBHT
 j/XvNbDx
 3KUzokgh9gFCtsL7/inXwVYxXq6kUMI5I4/v0ZGDLWHU0Ve56LlYN2J0GMnsgx7F7V+G3aYBnLhbSeODSh1n/SQjpZ7j6eQUu4GpcAuoY8S7/uG6nT8h+DjVW2ME0jFb1s4v3Vv1AaWnqs3NuMPA0d0h/g4tD7sd1ywrWHad6gfYgx5NcGKUgEjU/soTcEfqKBe0u+Zp35la+ar1gq8TIR2x09Da2snWm6YOgHX8hoaqkTeIiOdOi+UKer4tLtukF6QXhavYjXmuDG4JlO6XHDP1aqm7QX7LlHWqwZWTuwNr+fLY7jdJo4kUSw7iCX6CPjEXe1qDF1LtxCBi00hL44QHYeY21Z1MI9xzhe88vCfY4uXRL4VPON/eecFoakxlRNyqNYh0zrpUiX+KSiHx+CmZ45o7UhLBSv2pFfaCOQkos+IyLMu375EzkrAuJYWhQvffDG0oq2RTGjKYAO63tJ5aC2E9NlatjfUh5nPL3tyqgNNFhFu5jUnFPXFx3xPTL9diLl3KTAtdKjEeNQ+Z2vUlifJrF327XaH+/hPaHdhcXvg5la0qypG0mUEV9UUWr6ekl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
pagecache"), a poisoned hugetlb folio stays in the page cache, and we
must not access its poisoned pages.

However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
unaligned hole punch without checking for poison, which can cause
issues like machine-checks.

Let's fix it by simply not zeroing poisoned folios. We don't really care
about their content: the folio can no longer be mapped, and read() only
returns data up to the first poisoned page.

Only zeroing the pages that are not poisoned would need more thought, as
we cannot reliably identify the poisoned pages; that is future work.

Note that a folio that gets poisoned concurrently, after we checked it,
can still be zeroed, and sync'ing with memory failure handling is also
left as future work.

This has low urgency, as it requires a hole punch on a poisoned folio.

Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 8ac8925d7ad8b..dd0cc0384a181 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -656,7 +656,8 @@ static void hugetlbfs_zero_partial_page(struct hstate *h,
 	if (!end)
 		end = huge_page_size(h);
 
-	folio_zero_segment(folio, (size_t)start, (size_t)end);
+	if (!folio_test_hwpoison(folio))
+		folio_zero_segment(folio, (size_t)start, (size_t)end);
 
 	folio_unlock(folio);
 	folio_put(folio);

-- 
2.56.1



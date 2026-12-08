Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7596C606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaOtCg5w
Received: by kanga.kvack.org (Postfix)
	id 218626B060E; Tue,  8 Dec 2026 09:53:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EFF76B060F; Tue,  8 Dec 2026 09:53:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 106DA6B0610; Tue,  8 Dec 2026 09:53:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DD86C6B060E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:53:54 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 723A980C70
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:54 +0000 (UTC)
X-FDA: 85521110388.12.78880F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 90E3A8000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:52 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OaOtCg5w;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741632;
	b=Uc9JRWvV+wgovoXYwsAd0HaJQPCRegZ7ma7CXy6dZfBzUzukk7kgVdTAmQmQCaXy/iF0I9
	bYF5irTJepUQPIbS413Xiirg7ngxmi4EmioRQ7ppxcURlXKOjrEXowjvqOQXQr//0CE8a6
	PlDi7omOqLIVAed7qTMi4ADQbLbSGwA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741632;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X5VFjDJJX/2wJ+5w6ugUm/XYcaRUpp7lyh7uOs26l9w=;
	b=tAe3h49NfLPClMUZqAVj2DIQnlw9xt1cFXIHKvTGZK/VFfFTOKnkFI9klIp8uDS945AykB
	SscytQxn0noYPhHeILK83nIidkKPdo61jUmg28CAc9kWLMeKs18SfBXhbe8UD9d4UoUJNo
	Xb5nzBRWbGZQ4XRU/DRbGBzDLpGenIo=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OaOtCg5w;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C8A3D41382;
	Tue,  8 Dec 2026 14:53:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B194E1F0092B;
	Tue,  8 Dec 2026 14:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741631;
	bh=X5VFjDJJX/2wJ+5w6ugUm/XYcaRUpp7lyh7uOs26l9w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OaOtCg5wfoA+MvSbm3oix/l/ZMXzwf3Tds5muv3ugaVbSS13bS91uYphs6yBslt2w
	 UyA3xo4xfI12o35SPqoeq1wk1tV7I9Sibtg5P+5aBjhLirEnzpHN9bbzFMXJT+uI/B
	 9FnCP5KMqkFEQsFfzXyyNEnZdm7Z9BaLUGK1nSMKNqY/zxWOV91tz7L03itvkzqolF
	 T6h4D98Y9LUjyDmPxBMStcLDA0oXnOzNNjWJJOcBr84LzG2nvRLchFLcP5nLAEYa+L
	 MBPqYj5/Fz12yKtww5J5oW9KFMnjVUo6kJc6acxsEt5gXgJk8WXkupKnPjMwWtRn2g
	 AoYN5e3zAHpnA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:06 +0100
Subject: [PATCH v3 14/33] hugetlbfs: don't zero poisoned pages in a hole
 punch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-14-c58829b0625c@kernel.org>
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
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1890; i=david@kernel.org;
 h=from:subject:message-id; bh=DA+R0LYE1WfklsQX7Mj5B02IwTiKxhDP+HYPEhsU2ws=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCVY7J+vWR4WetEr6OtJv7IbB1Tn6gY/3Ktd+EdjZ
 bTbjG0vO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIyx+MDB2dk5d+vX79a5v/
 RKkrYnMXXkuS3/+y5Y2gyAOxjkV9Z2Yx/DP/8MslqFny/+Xyot2Z0n/l/79PjlpvuSV/ncjRBmH
 rRewA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 90E3A8000D
X-Rspam-User:
X-Stat-Signature: r46zdiduu8hs9b9q99gsc7apionwmwos
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741632-965515
X-HE-Meta: U2FsdGVkX19dUNKVJB5Wo67yP/+1MaM7YT9Hdn9Semo5IR8Sr8NyLWfjdUez0fIc6OGYA8j8DP1CttTsUKMu4/D9sib8Y514/vQxde7vk1OJ+5tOtNcVzR9XZ3HsEz9DohO0c3FlkhvDuCJUUvPbxm28c2dWJz8ZVdm7GysYMoX39qXabMStBpsmhrhTLRTPhcaVTEFM/GmUscUtA45p9pdnO3DsPZGajIm2nQ7mm+s6TpaD80H08ciYCeTvUfvUyR82PsjroZJcbX2WJgDLmpKKDsxSLJS9kR5Bfghro1+FYLDN/5FTPqIxpCC1+BIT01G5sldVZOYmkp67+YHnUdX+ugnDYtQ6wuZcWZtjWw7KGqHdXkLn6YUZ8JkZQ8psgROr5AOg2otTdr4HOheCtHxu/A4Is0itPiFglj2IAgwFYfx4n1e89PhgQRYCmgjjT3obyA36JLeTBd0V7i/wxrwhnpwc/70y91f9inIGNghzj6Pvou6sqMsoWKA4TYFNs+tZahgFO2RyFmEaPQ+TETP932OrLSAZJn4iuxBBTVbKnLsQfwAhW9myF9HqD5+iXUtg1CQrCSHu3t3jxMF5bKOv2PmGYwbMJUsdB3NWgLBmyar9iX0BRll7wt05xHxGmsqKFLYy1PEl7PwFdMqDUUlAshfhwKMef+igGJjvWbFxvAbMOyg/T6/hHjzA/jfoDE9qbJlrHVVrfGIwsFCe/os10j5Mdk43/n47MtnB6qIPritsyRJx55fAfdfzTsFCr370f195DbvzgXB3Hrg+nSDhzW5DJ+uzzJLITVQw2vboathrLjO0rQ5cbIbuc+vsB8ZW2EjTPhek4etAabh5yaE+yCHTA2zWufVOIxk+DmBYXhkhRlSnszBhSi3NOmv4Xwb0/JCl1WXEPQcudywwNkv65G+VX94aWypr+7gUKHRMxr88UOZ4dq5kma2KWW9vhMyJPURN28jDZJ7lKgZ
 eOmhRBhB
 l2pYHPQ+yUsMXZlanaQJEn94Qygx0LGQ9cSbHX3k5NoI4YP4vFfyHyUU/zp4pQhBstyQDAGrphiurdVzsdAyRMycj2FmKtcRaTGHoD/lsNezV31TzxhdAMNPxhA2AY778AMe0JgiFLYNfjbf4KHPRalp40jftjBMFLdDXDI/gOKtmVxTihXpw40nDuBZw9ljKQ7ofCZvJXS55xsdU4tIwH8un6v1I6BMo1MKoD8r2RGPPwmfsrwjrxd75Y8geOfygKTOCfIuQjP/SP9NwiOnXh5FlgI3dA1YSUmY8xYluYR+RmyHcy+Mvv3hvJL76eps58FFXzazqDDq52Yk1AndgNkshGfLcdBgfskoVPhnvoLu8o8YDLBgByzcLRP8fW73fVCamdcpLQsiXSwa91GYGnzaZk5I8d31P/rBapiz2Umw/a1cOtaIiR/cctkgKDdevLzWp4kptpGWCCoA+mw5/lrI7csiljH1QKTf1RpV2k+ZBLc4KYZpmIYhu4NP25TYPSWrDcfOt+duNiZ/QWFGR50UPS+0ECLZu0LDW7ypIhYPLtEqDyIz2903ahviS26J2jucacB/lWkA3bRuh0q6e9onvMw==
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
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



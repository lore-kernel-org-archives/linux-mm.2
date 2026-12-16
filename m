Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B82B5606A687
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROl+7mx6
Received: by kanga.kvack.org (Postfix)
	id D2C346B0645; Wed, 16 Dec 2026 15:08:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC4A36B0647; Wed, 16 Dec 2026 15:08:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB3976B0648; Wed, 16 Dec 2026 15:08:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D1AE6B0645
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:08:59 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2AF761405E0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:08:59 +0000 (UTC)
X-FDA: 85550934798.10.14860FC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 56ADB80018
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:08:57 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ROl+7mx6;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451737;
	b=buxcBVdh7bf6W4wwwqE+K/lFdGF+TgFCkBDTQ4Vq1pCbZWhhzw7fkF+O7tGOHPygAIXMvR
	ghyPODqsfgnF6We/ODP+ocBcEA0hQRMNoiNcNe4rmraNYeugUXBGDxizISNyFl4CKIVU9z
	yf0hEAfhnKc0KW3XjLsR/Z1WCtaiALc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bexcjSiZ40ygOmYyghStAPNJS/LN09WIC+9CznIL8XU=;
	b=H056dkiXSFR4Ou21GcNdlZUx6DbFVfC/I3tlEug6nEZWVQ96EB0ZGykBnxwxM5IFJHeDJE
	u6dXMElxZHnXvhR6gsVGCsYEuyceS2Z799+xasAN7ZFRzl4QhDR/+tSIftJS/3955ynLV9
	3dvPf+A/Roqko21WnvU56GAHRNS1LNg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ROl+7mx6;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A4EE243589;
	Wed, 16 Dec 2026 20:08:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395BE1F0156E;
	Wed, 16 Dec 2026 20:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451736;
	bh=bexcjSiZ40ygOmYyghStAPNJS/LN09WIC+9CznIL8XU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ROl+7mx6Vp3XBnwXp+6r659mrT/3pqpXU5CFu+647nrZ9Ck9ql5Fi+iC1+6wXXV1T
	 TES0X8DpVHDnXDqHJJCiodRrnD9N0zDhWFoCEoZnJI3VviZ1dZ/wbvQsRVYU+Sivk/
	 3eaANU9lpm2YzDrbxf01S7jf/C7rY97WZ/y6U04O4dQq5nXQeO8EcwIhlBetWvudMB
	 UWizZZ0QDduQSSoxqh2QhwHtXu0+MiVwypkceN+ITN/aQvu5PoSLKvC29h9CGFpzJX
	 /D5ue6cjAhpKXTXanKOvwXsq29rnsQmvlJmwgt0vJXLttMUnEkWJ4YoNBHMV91ozCm
	 vBfe4/Ng19Bxw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:22 +0100
Subject: [PATCH 22/28] mm/highmem: don't truncate offsets in
 zero_user_segments()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-22-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3274; i=david@kernel.org;
 h=from:subject:message-id; bh=J244RavdkhqL/yJIF2fxqhGAfgPpqiUuVIUabt9MFdc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jVKXXl0bFFFi4zHtH8bdvbP3yZT8kXh9u/OJr/+D
 7s/Fazf3lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBESpoYGd7Nc1TfyCF1+UT3
 rQ57bY3VPBvXvPP8+DyodiFbWeoUpZ+MDJsfhlknsbN/tW5Sqrh6U0LmxU69hX5+n/yv3phTucl
 uHT8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 589ih8pt5gs6m6bfd4sqhufkqdq1s6xp
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 56ADB80018
X-Rspamd-Server: rspam01
X-HE-Tag: 1797451737-78762
X-HE-Meta: U2FsdGVkX191J6hKnMHWofHLKCzpEMnwLv0FR4QW8Snlw59ennNRq5A69FJ9+/wGgAjFzi77ZnDNZskaXaZpXNgmtlSGJM961aZeT8IdGAGbl0jNRzZe5/x3KzrCmuvIMaEbFYrriW1Yk4cciYbV4iO07B7jzC75Nul84OD/Qfbxj9PJfzRmEp7CnZeAp13n6MENGPQqgGAW1LYuQpuvzYft9cNEOkuEQPDigOc0vLiAcB7JoXTCslIdDgxwJtHNDAd7kGzWWhh5dU6gvz+ZHo68YN8HXMJz/JZfOYMrXog83LjByj5A++6McMAu7YJb6pNyq7wDTHHZjSmho0YIvxbIHDVi68Ku1nb4RuMSh9Zy+CdzKdkZIaff0Z9OrPGhp4nI3LoRcEAruVJIVZUAxFem734mXK/ho6laoB7/Mf2+GGKVdgoeA3Mvp3aE3e1DwbWY16P9N8R7p2GbdD48vKOhmmlX2El7EsEd6y0KOww2ynoGrdESrifL90Rf+J8EicMr/nGgqTEvzNLVfE1JO2jvdEHvfMLyWw9E4ngobU8ymr/I6zin15n8j1xwJfmwVJoe40UNRktJQWseFohxh+esFZaZ9XDzBJKHm2Igv3t0My6QfvYjY24uovWfHH43oO/umS39dFLO3nsjfpz2SXuIJJn+O8fv8S7SWQL3fahikLwmA3pnIGAFSSIZUBBGm9Zf0CUp06KbfkqNxW9d3n9szOx2pZOU/vU1mHacnX1EJepNLxwT/FOs3eRSsA2zBZZBvbhyeMEggkBP8UOi4JBNMA0GOVxwaA5IJX3fA4JK6k6zE+HbsSrMvMJAgo6uTXhPJfD2LCohVUDuI08b+/MoeNdZ+bBDkMWn0Ss98fokXHJgQa8SWpprH6XFaLvf2xE4sXXFE3c0fLz1wLItPsgp6dYjLaJqjRkJXVE2NRizc252F0w/XK58yvYUhYK9DFblvVEKgvF8ZWkJSHD
 I5lsLm7F
 lbv8fWVT1rqf2PdAEC8pkonjQVF28HiShgGK/t3Vl+IOJWGWB1KVrZV+L3pzXK/T1fAchDE9fLjKG7Q39cyz9SOdKqc5/2z+bMY+lBdSrSDAcy+f1j6nEFoWr/zBXQNZo/QvtYse1E5UeAv7F6KbWNnUIGbwtxyv8riRz5OtebJA8pV4UYgiDCcqlV9ySx7ETB8/qlOYCfE4YwF3wGbXst0UjUjXv64ErGRiHYBM8t78vMPr14hEnUfhFILx9gPdYl4pRV04ey7ZgR2JFIXVUDvPC43i7hSfjt3COrbv2cUo2qtleN5MtejMqkaRplpAJnmewltrYv2VzAtYQjKasfDEXOwKvS7kE7IbjcIh2g+fEOK8iJjmMO+0HwokXbRJ9NUFcKdD94jkWReQRvd0VIdVEDMrHVt4ccXvBaxC9ONbyKay8vtbvBtD0CEmOCG0zImjDwudXHQQ4SRyL+QRtIq8r6fCpyakZp0hdhqjqefdaPOCl2RjZhs+AkmInKeUc5QttDPy5/YFmQpWZoK8dXKJBybwvqm7rIgXXLHldF7dxB7CbWqzHm7Zh7kNzpi3LfQ5H2kl2iLpZyGNZ3ADfhvdMIg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

folio_zero_segment(), folio_zero_segments() and folio_zero_range() take
size_t offsets into the folio, and hugetlbfs_zero_partial_page() uses
folio_zero_segment() to zero the partial huge page when punching a hole.

However, the folio helpers pass the offsets on to zero_user_segments(),
which takes unsigned offsets. Consequently, with 16 GiB hugetlb folios
(e.g., arm64 with 64K pages), offsets >= 4 GiB into the folio get
truncated, and the BUG_ON() only checks the truncated values.

When punching a hole, we can therefore zero data outside of the hole, and
leave the hole itself unzeroed. If the truncated end is not above the
truncated start, we don't zero anything.

Let's fix it by making zero_user_segments() take and internally use
size_t offsets, like its folio wrappers.

This has low urgency, as it requires 16 GiB huge pages. Still CC stable,
as we can corrupt data.

Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/highmem.h | 8 ++++----
 mm/highmem.c            | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index c3240f70471d5..2b5e155aa41da 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -361,12 +361,12 @@ static inline bool tag_clear_highpages(struct page *page, int numpages,
  * If we pass in a head page, we can zero up to the size of the compound page.
  */
 #ifdef CONFIG_HIGHMEM
-void zero_user_segments(struct page *page, unsigned start1, unsigned end1,
-		unsigned start2, unsigned end2);
+void zero_user_segments(struct page *page, size_t start1, size_t end1,
+		size_t start2, size_t end2);
 #else
 static inline void zero_user_segments(struct page *page,
-		unsigned start1, unsigned end1,
-		unsigned start2, unsigned end2)
+		size_t start1, size_t end1,
+		size_t start2, size_t end2)
 {
 	void *kaddr = kmap_local_page(page);
 	unsigned int i;
diff --git a/mm/highmem.c b/mm/highmem.c
index a33e411839517..8e2298421ac1a 100644
--- a/mm/highmem.c
+++ b/mm/highmem.c
@@ -401,8 +401,8 @@ void kunmap_high(const struct page *page)
 }
 EXPORT_SYMBOL(kunmap_high);
 
-void zero_user_segments(struct page *page, unsigned start1, unsigned end1,
-		unsigned start2, unsigned end2)
+void zero_user_segments(struct page *page, size_t start1, size_t end1,
+		size_t start2, size_t end2)
 {
 	unsigned int i;
 
@@ -420,7 +420,7 @@ void zero_user_segments(struct page *page, unsigned start1, unsigned end1,
 			start1 -= PAGE_SIZE;
 			end1 -= PAGE_SIZE;
 		} else {
-			unsigned this_end = min_t(unsigned, end1, PAGE_SIZE);
+			const size_t this_end = min_t(size_t, end1, PAGE_SIZE);
 
 			if (end1 > start1) {
 				kaddr = kmap_local_page(page + i);
@@ -434,7 +434,7 @@ void zero_user_segments(struct page *page, unsigned start1, unsigned end1,
 			start2 -= PAGE_SIZE;
 			end2 -= PAGE_SIZE;
 		} else {
-			unsigned this_end = min_t(unsigned, end2, PAGE_SIZE);
+			const size_t this_end = min_t(size_t, end2, PAGE_SIZE);
 
 			if (end2 > start2) {
 				if (!kaddr)

-- 
2.56.1



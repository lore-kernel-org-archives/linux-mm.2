Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6CCC606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqcargUA
Received: by kanga.kvack.org (Postfix)
	id C6EF26B05D8; Sun, 29 Nov 2026 05:15:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1E7F6B05D9; Sun, 29 Nov 2026 05:15:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE7926B05DA; Sun, 29 Nov 2026 05:15:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 898A26B05D8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:15:11 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 128198041E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:15:11 +0000 (UTC)
X-FDA: 85487748822.27.D96E003
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 40B2540006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:15:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jqcargUA;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947308;
	b=ZOcimf5RQqJ69LI+oFNu507BSC6aoTORdFspV3AHgewQTrhe15syNfJlGZsNR1yccPkZW5
	XELe+p6vf74kOc0tD1xXtMvkIyK6WSr5L176T57t+sakQsPtr9XGEOKmBclXTxOzgne8mh
	HQt6Fw3aK3nv7aNFsCM+mRSaeLBsD78=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947308;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=imLSDSZzkOmTf4TSat63H1MMHmu1zcfIRA5F/Tr9zSg=;
	b=KJVWLcLCq7LkiFp7TrJ6e59lq1vNRlDzq7EPup9X74cOT3QTw5Rpa+IubQY8Yxt80j9hTi
	dZo6cj8xfTTfMyh2FHjtlCPpC4FpdKsUHZAIeWaisGCXDWHg6wtlBF+kdiGOJYYSY0WQ+U
	4goJMNpFe7OHAimc/+5OinlnSCY1Slw=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jqcargUA;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 88F1443BA0;
	Sun, 29 Nov 2026 10:15:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F265C1F0089F;
	Sun, 29 Nov 2026 10:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947307;
	bh=imLSDSZzkOmTf4TSat63H1MMHmu1zcfIRA5F/Tr9zSg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jqcargUA5MQtwayG0xfhSIpolvMr3PP6nktxiBktnlb+hLhCkTROfwpbK+u/tAHtD
	 41BF2ABYAtEBsNVRHdR+hfe4BbNXCj4d2kKWS7b7UjnjM0lkPwZ64Axoj0LzEjRNv0
	 DnaeOaT42AdXxzhcRR/npgHcR+C2jVkNdW2cOlptwmWOw5+cxSKa6RAbrbXlVEkO/6
	 vGWHX67/+/XMd6Xzj6ACt0tEsGMNut0och3cqI1izLUK9Y19s0cx21lC8IGBRQwAem
	 qfA6koRqRbnAgNlbLt65sJQzd03EL2YXBOx5Gj5C1iNWzO+u3wo/OHeIFfJmgh67Bs
	 aHu4nJhDL3grg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:57 +0100
Subject: [PATCH 26/32] mm/ksm: look up the folio again in
 cmp_and_merge_page()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1454; i=david@kernel.org;
 h=from:subject:message-id; bh=eDqKzdLZQFcABhZMSyOpb4pH81D922PByjC60ECkQVA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+rdKApM1l4gmGz/aQtXV8BRrjcLeTyzWN9d1hH7m
 5m1M8Owo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIm0BTMyHAnNqsp+HzO9Ne2q
 onToF9llK7hmf5WaIMIqwPSkc6tfP8M/e73nm+KT57/+NvnJX7bl9ZIPo/SmxTM3d578fu9rU6M
 tAwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 40B2540006
X-Rspam-User:
X-Stat-Signature: ug9m5eatehhe1oity187w5ypsb7hnruc
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947308-941057
X-HE-Meta: U2FsdGVkX1/oTVPtOmimyAr88H9aASjPN8qRy7g7Zk/IrgWiIPPxu11gSBJTPf3339OVYN14NnMfyKDHHhOX6Ly/Ker9lRCLqWfk2olWw6l2G3oWhZTOsth8pz7J+iruq6fWbgXjX9stT8NXgn2Vq6cH/BdaLpwnftyonfnYEXlbEoksXzpvgrjHUVKIuxiDVt+hOzJraJCPya7IYO+8u+UiICmOkxrsgSwUQ4NCdl9M8iZnhiU6QQKvzJ8XcG3DIOkNYiZTYyOMNvGFTO4fj0YnSkkwklPsmxqZ3K8PO9EbEOSr0CHmzUXVMIsJqxp9GTl/3jV8W/LeSHXM3XDKiEzP3NTuKEY5C/VpLG6WcC738MBI15Dx+aiZcnqDq3t8B/I7546lgCG15PpwVRHZlvORAWIraAbSrl+HRa65CteTihjf3o/069Yxyd7O/uzetMm5XsVXQcIwPrv0XZtFF76HJMo0K68V1B0KSKRCUJQ3+CunD5CiiV3rWGMvapvmdp314GQKT/Sxw5ByzegUObdMLLzvgl1epM1HcOZUpGztEZzJsEvaPW+/bQbl3YO4zbaY/IlOUcrBjNQYLVVVh6qAfM7bDM6XUG22nhZcYflx9vHjyz5a51kwHC+BRm8KHSB5gX46XrrHFSAqirbcDI6pSTtw48e+GZTuSjBsvJZRlDhmGJ7aYzbdVVsaZVSSKFANV+EvLMKa/uIIyxkZRSHT/sYWwTBkyyUHEfKGpXr1NwiwF9NJPf+O/INMRiEzk9khE4offAoSeqXFkVugqjuedlF6WtAacMK3d6/EsUdOHQslVULhhD20qJjntjPgLZwP4AuS2KU4gLM50tX5aFvSoBGnofBk5i26KXBsihtyOAWt7EHd/79gsO1ZWGmShB6Ia9gw/WH6j3HUEvZ7RmxJAFmHVDHeGPkK46kX1eLej++5rpnq+kJWfaAfXhGqnq+8szX7uKEKyg4wA6P
 47Z2jPf8
 /MJDrmVArt9udyEzD5EEEpY2mJ7xjuzfSVlQpw418shqNzMnZrG0GeeSJNe+uAe0GrVOfCoavlobk2+Tj24Y8i4QNGCiuWSid/TnJ3TMEcbKqu85F8GRRRRcojD6tLHdkPc6oP3QEPcrROilq4QvkFdmpe0D3vesiwgcMytUTXlGpu3OooG05eF9qUm2a8FDlA1FB6+DzobwA5TdPIXFd9f4bt8eCGainxjwETnBfVFFD44W2BLuuZf1Rt3AtgtH6nxsa8lkX1bSgtR4YupdJhTumZG8/JLg3JeNgklPqVwrRaV+bVTS60qqja/8uu+biQv5PvSvpnFu5NToF/nlP1fpHijMdhG0Kq8hRcmk/l3UH2hAUSt/uHShCBFaP7Bsw7CULtnIhX64y4jIfy9QBEmfbHKPBCj5SlbVutK8G+s8g+SD8puEUNH6Fxg61E71P7v7vRoSL6N3v49KkCtb9PEeRBKwM1jtVDqzEmIfgVKOpWRimiZh6sN+Fy7vlg2sr5erfqe2gnTYKp/CULfZGZOUSV93X2APc9Re39mpmtO3WUwx8OyLk0clcX3oGAUsgkINPVOSodY/UJRnufJloGqtx3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

try_to_merge_two_pages() gets a page (not a folio) passed and can end
up splitting a large folio in try_to_merge_one_page().

However, cmp_and_merge_page() does not look up the page's folio again
after possibly splitting it, but compares the stale folio against
tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").

Consequently, we can end up locking a folio we hold no reference on and
never unlocking it, but unlocking another folio that someone else might
have locked instead.

Let's fix it by looking up the folio after calling
try_to_merge_two_pages().

This has medium urgency, as ksmd can leave a folio locked.

Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify comment and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/ksm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/ksm.c b/mm/ksm.c
index 444bb7bb62cfe..90cc83275764d 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2361,6 +2361,8 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 
 		kfolio = try_to_merge_two_pages(rmap_item, page,
 						tree_rmap_item, tree_page);
+		/* We might have split the folio. */
+		folio = page_folio(page);
 		tree_folio = page_folio(tree_page);
 		/*
 		 * If both pages we tried to merge belong to the same (large)

-- 
2.56.1



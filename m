Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A241C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cNVzhads
Received: by kanga.kvack.org (Postfix)
	id C646B6B05B5; Tue,  8 Dec 2026 08:15:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3A906B05B8; Tue,  8 Dec 2026 08:15:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B50656B05B9; Tue,  8 Dec 2026 08:15:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D4216B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:15:46 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EC462A8AF9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:15:45 +0000 (UTC)
X-FDA: 85520863050.02.98F71C7
Received: from mta1.migadu.com (out-5.mta1.migadu.com [95.215.58.5])
	by imf02.hostedemail.com (Postfix) with ESMTP id A6B068001C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:15:43 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cNVzhads;
	spf=pass (imf02.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.5 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796735744;
	b=Zv/TqeLMJT9vVk77La7veiautiORzc6i96tueIKN9kwmm0w7tmtD7ch+eN1r/lPHNce9uq
	nwq+KL9LNzXCpPVB39hKcYViaN9rueLZhC7XWpvEeihVI/xNluVE/aTErB3FbYte5Myr09
	jwQNqAGiXZiKWHyNd1GODu8CoIuQzw8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796735744;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=rEJQo9AGwbnwc4fTYvLZf33Bw1/amaKwWT4vIoM8HGU=;
	b=oyRQruC8sttt9HEitk0kRzJE4dIASI88nkAeCLLDH3CZnXdU239vUhKEHmvzI0DYPz83F4
	64C9Twrs2KVRfngIFlBLhXINs9+x4RcK6dBZ4XFo2TQZ0Rkciz8O9LJCi+W+hFdlRoCQJf
	PD9h4vGSonB3E7ECzchtGtZsKpOh+5Q=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cNVzhads;
	spf=pass (imf02.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.5 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Rb1lAaYsW9rnJ0SyiXcY2DZtqCSTwJlV/6VfUz+Y6C4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796735741; v=1; x=1797340541;
 b=cNVzhadsc3wGzEpM2wz6B2fn+u1yH0BU3SQNxe1V/jxTpfQwavMDnJR6q8zLG7ZKnrgVEpWN
 mLzZxsqbBlG2OKzHFhQ/rdmOLjdgguPYzKYA6IREcYmYpc+DuxnPEuCL3d4wzyhLOWfRyTdeotn
 i1K7i0hXJmWsNC8QgBu1t3RU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 95be927b6368054a;
	Tue, 08 Dec 2026 13:15:40 +0000
X-Mizu-Trace-ID: 95be927b6368054a
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 08 Dec 2026 21:15:18 +0800
Subject: [PATCH] mm/hugetlb: always wait for free_hpage_work in
 test_pages_isolated()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrE3S1k/EVcRCa+iIIG2JRNxds
 fwW713gyTF5qJMLHB3seV0iZJqAsd0yEnIfDUqoUipR4bA6tPtIYda4dcFYhUUmjajyQmckIYa
 bo4HPb9q0v/2uJzLhPcF9PxIbBdl2AAAA
X-Change-ID: 20261208-for-hugetlb-patch2-531c0845b3e1
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Ge Yang <yangge1116@126.com>
Cc: hongfu.li@linux.dev, linux-mm@kvack.org, 
 Hongfu Li <lihongfu@kylinos.cn>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796735729; l=1614;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=hWpnaX0aXadIPko1fHmXagTCKyAdA2AMV47muc/y71w=;
 b=QVG+dHrt55jDBiPmEfheoQagPchfxZ7JjT4r9s+gcAq3qNqmxSNcSWqDKgE1HF9xnLOZmlNVG
 nSTyp20QRmYBG++VOdwbIEB6dibqQakQWoFfwvHBU9/OPxqeQ/ofaXg
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Stat-Signature: a1pr583ya7fnkh37mkpfmeuu559rz8qt
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A6B068001C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796735743-351086
X-HE-Meta: U2FsdGVkX1/3yhhGbcTh7LU/iw1rQPMkohtyZMrMOrUkh9OKUKRg1+CNFDKzV10UlElK0E0URnkVJ4GhtrtFCWbPkinzUedM1mOURH0GmaBjQVbAzeBf1V4LQwc4/6UEitP1aEs7OQeq9jZRYPQ6VFMLnceuDSXCgXz7qHQ/vsiPlps7oBxqmwTHc7KlQVt5ChP8B3jr/BndbZ3Ee52v6mhS5ELekc+Q8Nhr5FzuczDb53MQQ+HS+hW9/igXpIi7eech3EAfVOSoGWNH/ZDLR/2F6eB8tKe/8mb9p4SshVrxXJxnJd4lsmB9pwJ6j+d8R6Ip8nF7k7A0beM5wvepxC/HaYUeNFIe+WIgm4HSUUqLkI7GfPkwPMbvHW6ELT4Gqjrif++Ds0Rp2Rg4MB6OIoZnwnkWIj8Y1SagTINKoh/YXTquzPpWBVF5BEQwFW5rDgFQsrRPixugb3i6EmG4KCSWbggz48uxhl/E/GIlKlZNS7aQdnpqQVEU+lcPjWvCrqKb2iRVptYrnpCoYYzjbpiOl22Y3JReNVH2qo8YXSLqoaE8GMaCLplS6M8lD3Oh7ISHzg9JFv6HgR3cFcX1VV5vOWczY830qy3G5eH693anpTqAzhE3CVLg5achunth6YJ5kCSsotndVVAFL5mxjJIURGUntheJ58XyVyGlBb0A1NDt5oh/9GVNVBbmydNFi2W1dUlVnSkuYGHnuf/3wrljF7UzK8/2PZs3jCuz7/gjPQlhziJ4QBMRiAjYErMuNUhtJs9MbwS73INi/zIytpYmElWuGoLv1eYW6YgBrSz1DoykJEPKTel/SN6XaslMVRGGiLpBkL4A26YQe2YWxd184O7Cw9wJCO8fVYV4Xg44tibjjEsYacJa2tWTA6CYUA2fDwEZjCFlT/91sY3KqR91SI/aRCA/IdKFHlweEO2a8V4pCsLutIIHIZkAZ/rhG2YYrkw8M9sHjKu+/v2
 UYz67zBW
 5i0pO9WfhbSsCSC/iV+FyjSDKyRs+maT8jMjKFvI2EdBypoBDdYpqWrE0CtOJHy9VWWsy9+XfGQBlyjrb6PhuxS5G8QZDASKg6z2sJR8s5OjB3PWTXhoOLPXkkZvcIM4QvG5TQUFw6aW74lbyTdg9LDy8l7FOhAcHPJc5ikLuCtsprwEaUAJ1OKsrAPBP15CtWz9hLGW/LEzA/zvwon7uXrJOOrBqCEdwXFSQx2EmjsU8UhX+uub6gMX/94+lBylOnWmxvoxfG3QHlMuEQInwosWkw/JIk1keYlnki1L9XjJwLLjACBK1Bh73Zje/JjIrt3D3vmiK+/kir2Li/ZeGIhAMDCu0Gqp5vHNUxG1CjSr/Z9e5BC8zdvBsP7cavoXRflaS3unKR8BhQQagCb00z1Bl747cTMSIabcdiy7zYEnZArCVjILQGgo8k+MQPHk/fe4U10Na8gnPaA8uxqwu+/7F7ytAapaf1czp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work)
when hpage_freelist is empty, but free_hpage_workfn() calls
llist_del_all() first, which leaves hpage_freelist empty, and only then
walks the detached chain, restoring the vmemmap and freeing each folio
with cond_resched() in between. The list gives no indication that the
work is still in progress: while the worker is walking the detached
chain, hpage_freelist stays empty and the folios are neither in the
hugetlb pool nor in the buddy allocator.

test_pages_isolated() can therefore run in that window, find
PageBuddy(page) == false for the folios that are still being freed,
and fail with a spurious -EBUSY. cma_alloc() then returns NULL although
the memory is already free.

Flush unconditionally; flush_work() returns immediately when the work
is not queued or running.

Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
Cc: stable@vger.kernel.org
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/hugetlb.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..6264a0495a0d 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3058,9 +3058,6 @@ int replace_free_hugepage_folios(unsigned long start_pfn, unsigned long end_pfn)
 
 void wait_for_freed_hugetlb_folios(void)
 {
-	if (llist_empty(&hpage_freelist))
-		return;
-
 	flush_work(&free_hpage_work);
 }
 

---
base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
change-id: 20261208-for-hugetlb-patch2-531c0845b3e1

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>



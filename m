Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15DB3606A33C
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VgCIBEII
Received: by kanga.kvack.org (Postfix)
	id 7AE6A6B05BC; Fri,  4 Dec 2026 20:25:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7856E6B05BD; Fri,  4 Dec 2026 20:25:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 674D06B05BE; Fri,  4 Dec 2026 20:25:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 284D06B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:25:23 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 34CB41C4014
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:23 +0000 (UTC)
X-FDA: 85508186526.15.F48FA84
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6996B40004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:20 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=VgCIBEII;
	spf=pass (imf27.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.133 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433921;
	b=HxiwOBK/AM5ZCrui8V2ThdZEISYCWwAxekH0lb1YlmA42txF41faN0wqo/BUSQ7/ShJZ0N
	VuTl4MnrLGqRaNuJ7VagWzmUYA8e38SHQ47t4kNN7t3hbhQL593/PR8H9z96N9DEYx96VH
	wmShJtAQSDEizK+fDLPo4sOhZ5wf9HM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433921;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yksKetz9UJ/JYQ7oC44ZrBlW6uSJOhuicMHvW8xDMLQ=;
	b=T48FErSxV3td5wAxr64OHLY4FHoCgN12S76MMsM2BwKLq2s5J19AJvAXCjjka0P9p/MQcv
	O2zXrUAX8xi+1HyRPAwqw2KnhlJHAcwm+NG2blTcY4QsjhU6+38GvdDoU5L9/KspE2PnAJ
	UBv9JWEur5eJzgJmKY4AUZS4YAToVlI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=VgCIBEII;
	spf=pass (imf27.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.133 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433917; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=yksKetz9UJ/JYQ7oC44ZrBlW6uSJOhuicMHvW8xDMLQ=;
	b=VgCIBEIIAgZrHEj5O9LGlpoEej0132oiRCsjsE5ybWChICatWKrR+U6nEwUhaRtKdG0DddXqtU5h/GQ2NS8dS6FWPZPMzCGA1v1Ji+KEz68AJ9YX5dB8fmTy/MBJhqoW/CWiWaMXuPIwRunPQy+RyMUnFEorcATiSHN+ewJbd60=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=75;SR=0;TI=SMTPD_---0XGISF8V_1796433912;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISF8V_1796433912 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:25:14 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	akpm@linux-foundation.org,
	rafael@kernel.org
Cc: mark.rutland@arm.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	nikumbh.adi@gmail.com,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	tianruidong@linux.alibaba.com,
	tongweilin@linux.alibaba.com,
	baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shivankg@amd.com,
	wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com,
	ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	ziy@nvidia.com,
	tujinjiang@huawei.com,
	mgorman@techsingularity.net,
	kaitao.cheng@linux.dev,
	chengkaitao@kylinos.cn,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	kees@kernel.org,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	glider@google.com,
	ryabinin.a.a@gmail.com,
	vincenzo.frascino@arm.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-acpi@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linuxppc-dev@lists.ozlabs.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v16 5/9] mm/hwpoison: return -EFAULT when copy fail in copy_mc_[user]_highpage()
Date: Sat,  5 Dec 2026 09:24:30 +0800
Message-ID: <20261205012435.1406255-6-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6996B40004
X-Rspam-User:
X-Stat-Signature: d33hzee8jf55ostq5xhc9nuimby1ihf4
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796433920-600927
X-HE-Meta: U2FsdGVkX1/Q2oX1y5xEyiPrN59MIl2XC3oMA5FUFvSnEJ3v0c0oAjKfnr7tMcnKHspx9ZPnuKbdzybkIETyRMvbuCNGabcKNBwgWaxkNpz1Bzo8sje8L4I9382r/m06wXTw9tDPu6eVGXthYZfoFqRU75xuspw1k6lWsxkJOXFz7vBk85rvNwjyh7AWvoh81cpqmJl5WPUguK+FqAO4jsp5b9hV2MfQqaXopwq+vpV1Yg5gj2pIluMjJlYnLVLfqyKKTRpl/qfIxDmVjV4WOePcAE4CrcFN0GVx9qLi1KGA44ycvVaP2rvSh/FTcJA/QCiA87sXh3O9EZGkthn4WTFDfNTT7WhJoFoPYxH4n3cAERdt/oBzDlsoqC8DU+SqNmyEZvEQH1VqIhPDX0ix6PnzJqzOOC3kh4bYtJBQEolKcf12j/Sz6wqJjkXtuFoVexAnjghOY2TWJ4rcWryoGgRbewZFc0G5tyVNLbztegVQIYe1gDc5JMOg8yh+4mv1WMJBZP8kCbtNTldgGYz50qN9M1OMKMGZFwnEvWxL2VwmL1IjKLtn+kotK4258lYRmXJUiVdExNmsTblupvQzLMtjGampLHkfblR86zjnRA4L+qgRcAgD8D1A25yaiIhelEAy4kBkMgb/AZkoq2w+tGEWtQ5grtdrm7kCX4XmWdEs992DdKLCkd1iokoIoycEJQMis7ad9+eYdWqMoON8pQmhNDh47zS5Aap9juPzA2BRaH7dLF9auLzkPADt13+YPiGtTwAlFNqPcMtlju/AXt2vN669tqND14KucjtHUPVbk2PC4+fvJHofOf8HDD1YDe49xy/b8wf52+dPNZ074S9PC6+eDq6KUE4MptURDoGfpwl4vRNSbNFazRnPBYcI8EIBHHchFTx0PFjzz58AXWrrDItZoVHKuPeGV5oncav4MWETOpl/m7YRpqZt3DsS1uuGJs6UOa1MLW2F4IH
 y6uBU11K
 6zpBf/UTC9bQGHLRHXz3VbPIgPKAFmXslM4k6In58VjofoI++GenPxBbW2ojDQY1DPVDJyufI3d6OOM9IXqvaP9izk2LVuRUVoiMMlvLeb4VGoX4vjDWNwnrlmSDf4972iDxB0wL1lpS7yvdaIBc2xo9XrwStXbyO5siQq7GpQjTYHds8QMVoblnXorvH9eFjBrg8LOcff10BIOUkK+W7fEAnlJ+bZ8xrZ+XuNGjjYTtMI0YglN68WfOlFoM56W1frAmpamlIX7olFhQqSUM6x0IB/48LGfdrKCWux2RtewOx2kLiRXn3GZWAakjhpk8eRbtj6OqhOb9LcxGXf3KpFLjekU9CxjpH6XcX92qSh0LsWnqCnB5w6u6kC7//LLfNXFlNHp6NOej1Zo/fiZFxgu92lWNgg1k/EOWt4mTKyrDacf1dUtJlsMpfUzH9B4laXFBT0lIn0BBw5Kteovwg2HhJy0ie6XqCpV04qRw0wJvs9f9rrD9TFzNPZFw5qToZ2ISqACp2X0QiLuETc1Z9qiDom1M331BHyqVS4TwYgmX2iIypUi2pEsA2UjYLB4q4pg6kDZKBP2+8NV8SJAQZdpFr1TchSCjci8tXDJ7AgU5920ZFtN8zHCUJY8EeUByA0KUW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tong Tiangen <tongtiangen@huawei.com>

Currently, copy_mc_[user]_highpage() returns zero on success, or in case
of failures, the number of bytes that weren't copied.

While tracking the number of not copied works fine for x86 and PPC, There
are some difficulties in doing the same thing on ARM64 because there is no
available caller-saved register in copy_page()(lib/copy_page.S) to save
"bytes not copied", and the following copy_mc_page() will also encounter
the same problem.

Consider the caller of copy_mc_[user]_highpage() cannot do any processing
on the remaining data(The page has hardware errors), they only check if
copy was succeeded or not, make the interface more generic by using an
error code when copy fails (-EFAULT) or return zero on success.

Signed-off-by: Tong Tiangen <tongtiangen@huawei.com>
Reviewed-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Reviewed-by: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Reviewed-by: Shuai Xue <xueshuai@linux.alibaba.com>
Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 include/linux/highmem.h | 8 ++++----
 mm/khugepaged.c         | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index d7aac9de1c8a..685c62c10408 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -428,8 +428,8 @@ static inline void copy_highpage(struct page *to, struct page *from)
 /*
  * If architecture supports machine check exception handling, define the
  * #MC versions of copy_user_highpage and copy_highpage. They copy a memory
- * page with #MC in source page (@from) handled, and return the number
- * of bytes not copied if there was a #MC, otherwise 0 for success.
+ * page with #MC in source page (@from) handled, and return -EFAULT if there
+ * was a #MC, otherwise 0 for success.
  */
 static inline int copy_mc_user_highpage(struct page *to, struct page *from,
 					unsigned long vaddr, struct vm_area_struct *vma)
@@ -448,7 +448,7 @@ static inline int copy_mc_user_highpage(struct page *to, struct page *from,
 	if (ret)
 		memory_failure_queue(page_to_pfn(from), 0);
 
-	return ret;
+	return ret ? -EFAULT : 0;
 }
 
 static inline int copy_mc_highpage(struct page *to, struct page *from)
@@ -467,7 +467,7 @@ static inline int copy_mc_highpage(struct page *to, struct page *from)
 	if (ret)
 		memory_failure_queue(page_to_pfn(from), 0);
 
-	return ret;
+	return ret ? -EFAULT : 0;
 }
 #else
 static inline int copy_mc_user_highpage(struct page *to, struct page *from,
diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 964f78c3856b..4ceb440e242c 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -874,7 +874,7 @@ static enum scan_result __collapse_huge_page_copy(pte_t *pte, struct folio *foli
 			continue;
 		}
 		src_page = pte_page(pteval);
-		if (copy_mc_user_highpage(page, src_page, src_addr, vma) > 0) {
+		if (copy_mc_user_highpage(page, src_page, src_addr, vma)) {
 			result = SCAN_COPY_MC;
 			break;
 		}
@@ -2515,7 +2515,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 		}
 
 		for (i = 0; i < nr_pages; i++) {
-			if (copy_mc_highpage(dst, folio_page(folio, i)) > 0) {
+			if (copy_mc_highpage(dst, folio_page(folio, i))) {
 				result = SCAN_COPY_MC;
 				goto rollback;
 			}
-- 
2.47.3



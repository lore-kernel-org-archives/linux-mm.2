Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56A10606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 02:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=SilAMgG1
Received: by kanga.kvack.org (Postfix)
	id 9FC036B05B2; Fri,  4 Dec 2026 21:19:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D3706B05B3; Fri,  4 Dec 2026 21:19:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89C416B05B5; Fri,  4 Dec 2026 21:19:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 534726B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:19:26 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C192614051A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:19:24 +0000 (UTC)
X-FDA: 85508322648.07.AC0C95F
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	by imf12.hostedemail.com (Postfix) with ESMTP id B5A284000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:19:21 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=SilAMgG1;
	spf=pass (imf12.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.9 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796437163;
	b=w9Inl6SU/9g5LPMINAzz2ICb6aFiY8PEOr3JNBSH1NntLKorGmn7PFTJq1yU8kC9+XgNkc
	P3mY5dUT/BB8//i6cQaG4h3mSdFN4zgyOooDTHOq0DswVicGaPRC9sDGSmRa+JbIrZ+kN1
	ingPD6Oi3ualeNVnK0o651StKblLd+k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796437163;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b5TidbqaGbWoreQYsmfL6mCjM8rFpoHAAN7Yl1SIbcY=;
	b=2pINAgnNfvyCJKb4+v4LeX+3S42OL6PWAaaPzcieH3T5LcoM7qxxAAiX7UwUdQcimZiLl2
	fqATV1GZZNCbhwfnfWOhiFKVrVZUbofBO40UmnvWMc6PfNzBUBeltRca9dPGvucvCjEp2e
	HyfkAoIEiFOPkHF5IvXcFcTFIeW8cfU=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=SilAMgG1;
	spf=pass (imf12.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.9 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=b5
	TidbqaGbWoreQYsmfL6mCjM8rFpoHAAN7Yl1SIbcY=; b=SilAMgG1pWrwK5z2A6
	TdmQDCDDCFk7IixMEwGit1IQdbwbw6NHZX1d44QMUZrfQCqbwERw6XpqrLC1H6O+
	jZ6APsJpLtw91Oa4mz+vszO3Gs2LGI+r+8kesQ5gvw8gGTdWPY4etk8bhCn992eX
	cRtQQwwC5Ea9XZEYVMuCFk8yA=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSkvCgBXVuhbdBNrmzPXDw--.49035S6;
	Sat, 05 Dec 2026 10:18:10 +0800 (CST)
From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Ying Huang <ying.huang@intel.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [PATCH 4/4] mm: swap: allow direct reclaim for synchronous multi-page swapin
Date: Sat,  5 Dec 2026 10:18:03 +0800
Message-ID: <20261205021803.3704464-5-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205021803.3704464-1-zhaonanzhe@xiaomi.com>
References: <20261205021803.3704464-1-zhaonanzhe@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSkvCgBXVuhbdBNrmzPXDw--.49035S6
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyxWrWDAF48XFWrAw4fZrb_yoW8GF4UpF
	ZFg3s3GFy8Wr17GwsrW3W0kFy5G3ykWF15Ja9Fgr1Iv3W3Wr1fuFyDt340qFWUGr93Aa4k
	Zw4DAF4I9Fs0vF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2VbkUUUUU=
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBsQLUpGsTdGKwWAAA3F
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B5A284000A
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: fshchgo64sgwx14okjqjq4tqi9tthgum
X-Rspam: Yes
X-HE-Tag: 1796437161-746681
X-HE-Meta: U2FsdGVkX1+sZCd48YMNLTrYtmlZmDVQx2LkTI2fXH9zFjUkLCjX/Yt8GE4pA7ttinizFjTOl/YfOhzBlbUVD2u25qNOIRK70TLyI2y5ETn1q+XNLFk7FVkJq34/xSWS8WkfcT/ahrw5SZiWZIiNcugSUBwn4hf/5aSUDPLt/hLliP4+q+yGCUuKHTgudFOOAInBxd13tfOrSKiuTrrxKD9Hj/1w5SevWsMN+BIPaGui9mxQANX6AgIvV9v8CX/a0unkWmLrOLUTR+LN5ZL+jeZhxZgOR66MayrSixXv2gxQRvWjwOJ80NBpz1LffSIJanNOleBWtcxgKJ7LCpdBvQJbKu+RJVcz+BInnVlqzZfTCmO3wpT0c8YljEHpXCSPTCkhtHRmIX9hWI7DpK9LfqJ5Qy1wA/WXL3xyzuudRSnzj4vmS2XcWhdIKGnOqXm/ACisZhDJsGVrkcjXMltwHvl0R418V5oZauGzbhjLGe+xZlTJH1KffZzwWrU310VWfyhXF2Yp2a7jvFjOIqHyh+ZMeECLsu8IYNINpIlXyyl3LcG4ZZpJJ6xqRItXCIz3E2Nm33FiCk2oSV+YIKHMqHZVqKsKYlJB06T7Y/19w0H6tuY7aGDeZp4mA9JsrGm5Q2qpWYdLDiYaMOMhuMVQWtOJbbUdqPnfVR7Id35Mc/yV5GXL7jMXLpmKR7bpGP5nzQwh8WjeSVrJmEmv8viBCCI7bnh8+SBrPa1j3hjKEAnt5JjVOipE+4hzOV4GVkZMn0LU7IZAT7BMPDV6DPyCEUEJTZnSSAATUFzfiEzYXNy/5Nip5wNP/tqMJ8MlsN18cde8l4ffvzocdhf/z8PeJPadcafAVE+jDdTKelmqxOdbaKkT+EC8UtTt1/IX0gaKnIYWTQ4/swGGpY3m/u9m9hdyaSMlITsIAToDzNgkxtpgrZByk57TLDpRbI3t0qIdETqHgWIZVTUlYDexP4u
 hL6h0hHd
 wx/RqITalSEMFiwT+NXZMYuhXLgXT6g4FcszBucBRl6XcCrfZ4hH9e4MIIvI5VmNfe0StUY5LsS1KXY10hDQwBQ95te+BGObKO9/kdJAaWASUni8gd7Lt5JQAAY5qMPktvOQAG8NZ9GZyu3o6JpvrHlE+EqnEv51GU1/lXZhXttyab2y0TO3SnxFSr+SgM9J7ROTr2EkJDeW4r3JTpGzDic6+osTVU+3bPYDmrqk20xG8TuLpdCHmEYwD49J9YkTweQghDBQvC08A2KfHbGfmc9O1EH8Zmr24yZHVmPnV5NlFF0qAtyq3hQwRbqidBqn/BkrnapQgVHyrS3sR4IbECh0+Knb6YB8veSE5W+gVJLw+PijKZV0GOr1PV+PTqYT+jgYq9AuH3T+nVs2o5XF759IzNDSfmhthvCW84FNx+2TsL51UC3C6MmRSqJqOhCjp9EbZKH9H0Ki3odSgJ/DOLSlGDx1yj3C3Y8zo7DKwGitRe1MhEKWU19+Gv9sXq1GcL0eX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Synchronous swap devices such as zram complete swap I/O in the faulting
context. With multi-page compression enabled, a 16 KiB block is
stored and decompressed as a single object.

The swapin allocation inherits the VMA's THP gfp mask, which drops
__GFP_DIRECT_RECLAIM for VMAs without MADV_HUGEPAGE. Under memory
pressure, the order-2 allocation fails and falls back to order-0,
requiring the entire 16 KiB block to be decompressed just to swap in
an order-0 page.

Allow direct reclaim for order-2 swapin allocation to improve the
allocation success rate and avoid partial reads.

Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 mm/swap_state.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/swap_state.c b/mm/swap_state.c
index da65d75ceead..0e703dcc4210 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -462,6 +462,13 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 	if (mpol || !vmf) {
 		folio = folio_alloc_mpol(gfp, order, mpol, ilx, numa_node_id());
 	} else {
+		/*
+		 * zsmalloc uses order-2 pages to store compressed data.
+		 * Allow direct reclaim to improve allocation success and
+		 * avoid partial reads.
+		 */
+		if (order == 2)
+			gfp |= __GFP_RECLAIM | __GFP_NORETRY;
 		address = round_down(vmf->address, PAGE_SIZE << order);
 		folio = vma_alloc_folio(gfp, order, vmf->vma, address);
 	}
-- 
2.43.0



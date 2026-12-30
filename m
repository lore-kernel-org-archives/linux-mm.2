Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49B8E606A682
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 02:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ba7BVNP8
Received: by kanga.kvack.org (Postfix)
	id CD8D26B05B3; Tue, 29 Dec 2026 21:53:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA97D6B05B4; Tue, 29 Dec 2026 21:53:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B718D6B05B5; Tue, 29 Dec 2026 21:53:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 965F26B05B3
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:53:33 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0382C1C448D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:53:32 +0000 (UTC)
X-FDA: 85599128706.21.00B783E
Received: from out-21.mta0.migadu.com (out-21.mta0.migadu.com [91.218.175.21])
	by imf03.hostedemail.com (Postfix) with ESMTP id 08D9C20002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:53:30 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ba7BVNP8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.21 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798599211;
	b=oG9jln4QLRmd5Js8An/08MERypR6mUHrdMA1nLB9Lu4BT4hY6i5d6I5z4CGYnBX2lQ0gS6
	8kMkp2p1j9S27mghKOmx/Y5d4f3m3eJsLexGgReieWaPsBAqiZuhwvMCzCOFq16rSySAry
	i8CnSdlXlbKYqyexWWsb7R5H5n15CDY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798599211;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/Ru4re9oaBrkPd4e8NCoRS6oGGu1qgrlYXdFhX+7Ix8=;
	b=O2GmmB/D8Nra9p+HCMQtgTSfeSGV8NA+jmzWJr5HguTfMR6pTuQ7GlDMZIeaSedgE71Gta
	fuBOCAZa6Rcytk1Wz/fn9v6nQfOPTq60n6jRrbVhNgfzxYMcOFpv+rY5/YJshlA/LfTz+O
	qaNk1JSTKY2jCcCSTSnRIHn8ZoUy3ag=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ba7BVNP8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.21 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=PXz1CWG7JYa+MTp+p9ZJ5HOmIDzI/PHqKqXCViSRp20=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798599208; v=1; x=1799204008;
 b=ba7BVNP8bVDm3LXFR4ki49qeCfwtZY+87c9X1deE9AKzZC8r1nRfC8ENv6LoTBNq0dF1i6DU
 BseWVRUImNourY3U4eolvsJMsiFfyVLM/0oIa9K2SLBoY0ue5As68icSMIvcQzPb7u8QEAJL25F
 0TKWkgpBuVpyayVQOE2Dmz8M=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 01b2462b07f66fc3;
	Wed, 30 Dec 2026 02:53:28 +0000
X-Mizu-Trace-ID: 01b2462b07f66fc3
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Wed, 30 Dec 2026 10:53:10 +0800
Subject: [PATCH v3 2/2] mm/filemap: extend VM_SEQ_READ readahead below
 descending faults
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261022-bug-mm-mmap-readahead-descending-v3-2-30401a597474@linux.dev>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
In-Reply-To: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Vishal Moola <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.12.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kt1mbbtg48jhy3o7hi44qbgfqtobcsje
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 08D9C20002
X-HE-Tag: 1798599210-608420
X-HE-Meta: U2FsdGVkX19gmOCS5eHNqT7BQvgV07rX7GASkPqhW+hYuD+JAqlB0lBjpNoaNZdrPfpV6yKKWfE1Yivfr69893SI3H5V9/g28ajsaZBXsPbxXM9cPcvUz4XJVCWHxdZfHyP/SpIt1aExXB3qGPaBfGImDDJIKjQknOf+9PkyHxq7l+Tab+wvoIatedX3Fmz8gpC/J8iBmbCm7ma01Yhdok7YC3dlFGk50H14mWIPKrnHFYHyfXMesJNpX82ZAT5NIbuYh3qJ78TxrafLMuzluTJnj6LFTYIR88ng+6yX67Q0/rnUT3soaviRReHPbcmklY/iYwekx34353SHvxZyAIOq3Zv3s7eiQ0jy15L0Wbou87CWP7z7mOpswsGd0W3dk06QljELqhSO+XZEWFtMJotwM/U5kJOAHI8eubqudyeJ5BMPcO9BFqSpXzAiEvPAeauQhkj45W0HWCx74zUGMz3RoX3huhOJAExkdcdMJIejoht1OfdZ5hK3L507tnC0xCSklgKAKG4wfzA/8OlkbNhJaCrYBXjsZeECUm+wONyjt1BqSNO6eRAZUDbztf+lB7ZOdiDSZyZZr5H3A0sEAtg3rbBiRJF4eHgcsCuv+9SFMiamhLT/u2qbsHtDNC38CiiqbRgCp/GnAXI9go/SPBinU7JiIItVmdulijHj02xFxU5TvhZiOd0Vmk7zJohRmlMw54rWXzVso7fj0hqZEpWgqDIl7CJZRlWFmktWVN8mdm1wyc7sMw08zPZcThpIZodw03WO4DN9GWKD0byYdYvnMXwE/bTQ8dkGHRBFsBJOjGFxAKyZcUQ0s7WcGBLZ61s+SndkKjVp9aGy72vlczBgQNLghewQxQF1/A9cq6/YzmMmiJkkhT1egkuThW85qrhZXxn+HRJ01Ks7nf9oyE8udxnYAbdrPlN1d0Gm3e/zLFtLt28GHjrjyu4kDITv4QbARI98rMPgQT8z8/v
 YL9oPDeF
 DnKjOKZOu1NAom1oaA5hZ6JPUs4TsgVV0DX+BPL8Yq1kwqnebzPB6deWpwv3MZfKu9OHqhBRH9/nV/IjNmqHM9oYOSt+HXy2VyxxUaMDF0PMiWF1o3Te/RNXKCei7A4rp6/y6UojCYpV3ud3GR3v28Cg/OfLp1LxJIq+q1z3kPRdP1sLZfus1mzQ7qbt8zUbj/Wug2R2Zu6mYagQqyOhepn+8YQxK5ZjmWShczPDRb1e79adWknWn8WITqgdJ/wy95lUIDd6KnS0WKzYD1AMmsAwNfdHaqgzSilW1doNRIic5670ipNmFOjTaJsgrq0k0XN4yHCAEvjwYkAx5eV7bHPu3sQ37iMvVO8V2Z3bV8smn1xfD3rtc1n1g+t+bzlAfbnUBi9N24+qUHqat+2Ru5xWaNQNPQCkBNoKhyJX6J37unypvq0mg9vcCLfwXlWXmmctBtZCWRZ430HkN9PcdxpcF4LIs9LDSworc1KRT8NOVJZy4Nt6cbKOfhXknnFIBFS7g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a VM_SEQ_READ mapping, a synchronous fault reads ahead from the
faulting page towards higher offsets through page_cache_sync_ra().

A reader that moves towards lower offsets finds the pages above the
fault already cached, so each of its faults reads a single new page.
page_cache_sync_ra() also looks for a stream only below the fault and
takes it for a small random read.

When the fault hits the last page of an aligned block of up to
VM_READAHEAD_PAGES, the page above is cached and the one below is not,
read the window of ra_pages that ends at the faulting page instead. Raise
the folio order each time a window extends the previous one, as readahead
towards higher offsets does. Leave a congested cgroup to
page_cache_sync_ra(), which then reads only the faulting page.

Reading one byte from each page of a 2 GiB file, last page first, in a
MADV_SEQUENTIAL mapping with a cold page cache and read_ahead_kb 8192
(median of six runs):

                    before     after   change
  time (s)           43.50      0.52   -98.8%
  major faults      524288       288   -99.9%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 mm/filemap.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 39f993845b7e..016c8cf301ac 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3473,8 +3473,36 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 			return fpin;
 
 		if (vma_test(vma, VMA_SEQ_READ_BIT)) {
+			/*
+			 * Expect a stream that runs towards lower offsets to
+			 * fault on the last page of an aligned block. Random
+			 * reads seldom do.
+			 */
+			unsigned long nr = min_t(unsigned long, ra->ra_pages,
+						 VM_READAHEAD_PAGES);
+
+			nr = rounddown_pow_of_two(nr);
 			fpin = maybe_unlock_mmap_for_io(vmf, fpin);
-			page_cache_sync_ra(&ractl, ra->ra_pages);
+			/* A congested cgroup reads only the faulting page */
+			if (blk_cgroup_congested() ||
+			    !IS_ALIGNED(vmf->pgoff + 1, nr) ||
+			    !filemap_descending(mapping, vmf->pgoff, 1)) {
+				page_cache_sync_ra(&ractl, ra->ra_pages);
+				return fpin;
+			}
+			/*
+			 * Read the window that ends at the faulting page, with
+			 * larger folios each time it extends the previous one.
+			 */
+			ra->order = ra->start == vmf->pgoff + 1 ?
+				    ra->order + 2 : 0;
+			ra->start = vmf->pgoff + 1 -
+				    min_t(unsigned long, ra->ra_pages,
+					  vmf->pgoff + 1);
+			ra->size = vmf->pgoff + 1 - ra->start;
+			ra->async_size = 0;
+			ractl._index = ra->start;
+			page_cache_ra_order(&ractl, ra);
 			return fpin;
 		}
 	}

-- 
2.39.5



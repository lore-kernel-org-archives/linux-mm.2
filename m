Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AB8D606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 04:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OVwrDSRJ
Received: by kanga.kvack.org (Postfix)
	id 0DEC06B05B2; Fri, 25 Dec 2026 23:28:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 068F86B05B4; Fri, 25 Dec 2026 23:28:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E97D76B05B2; Fri, 25 Dec 2026 23:28:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B810F6B05B2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 23:28:40 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 35CA6A021D
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 04:28:40 +0000 (UTC)
X-FDA: 85584853200.18.28FE17B
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	by imf07.hostedemail.com (Postfix) with ESMTP id AC41040003
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 04:28:35 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=OVwrDSRJ;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf07.hostedemail.com: domain of chizhiling@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=chizhiling@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798259318;
	b=HBrs6a1ly3t4il+nOrYX+8ICY/yFMvtbiFxf2/Tabu3wFKcs0aAmz1usWPmYkVXctEnOqN
	YkH4V/1UWUPsTS1ueaufjSMl3tYcSNYf4MZmjJVK5SUQsqN512zVtHM/jW0+nQSAnUA95F
	drt+OHw5Tpxa7MsH9FjUzTo6SGCQUds=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798259318;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GS4se5YnzSzTjnu9vEoFIk2sclbuNs2ZYeiZZDv7SsQ=;
	b=Rii2Q67E8WZAxm8FysQOHvUsPqfKdjF6o9NRCh8pQhMNzu1gKTSFCwIO1LXAmZfxGvawfp
	VGakp4Rhm3rTbUH8fMAB95/G0XUGg9f6+90IR/QW3G5+eAc/wGSH9+8jLwE095NeU0GlPJ
	iVUT0fdPEfClsD7Pfjn00HLoHmDHtaA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=OVwrDSRJ;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf07.hostedemail.com: domain of chizhiling@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=chizhiling@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=GS
	4se5YnzSzTjnu9vEoFIk2sclbuNs2ZYeiZZDv7SsQ=; b=OVwrDSRJuw1abfKmuE
	Abb0Od5jivHjlF6p858GzN781GOBa/kO+RAsrv251rpKEIvBfiKk8NbenGAZV1aG
	SpMX4DC8pAu18qvZztHNMJC7atAOfUrc5ZRdI9cjuuVkmutGzkI/xHYXxzMLqSsg
	RQJMvNnneu56G3E+3mvDEZ0aY=
Received: from czl-pc (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHH0NFQi9rcjW2OA--.22350S4;
	Sat, 26 Dec 2026 12:27:51 +0800 (CST)
From: Chi Zhiling <chizhiling@163.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Chi Zhiling <chizhiling@kylinos.cn>
Subject: [RFC PATCH v1 2/2] mm/readahead: use large folios for initial readahead windows
Date: Sat, 26 Dec 2026 12:27:43 +0800
Message-ID: <20261226042743.1976694-3-chizhiling@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226042743.1976694-1-chizhiling@163.com>
References: <20261226042743.1976694-1-chizhiling@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgDHH0NFQi9rcjW2OA--.22350S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFy5XF1rKF4UKw1rJr47Arb_yoWrWFWrpF
	y3Ga1rtrWxJw45ur9rtayDZF4fW3s5Jay3ArWrJa45Zwn3Gr1a9r98X3WUuFyUtr4kZa1x
	Zr4q9rW3AF1Ygr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jztC7UUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC3AdI5WsvQkccewAA3Q
X-Rspamd-Queue-Id: AC41040003
X-Stat-Signature: og3op57n5a4so6wry534u583f58gh51r
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798259315-671670
X-HE-Meta: U2FsdGVkX1+nNbPI+JdEQ/YVCEGGzpFFEzmUG9BO8gb10AA9cblvs6uhEkcc+3nm9+g52XgErYaZRV5alfhOJhXr4X9wwWQ3mBrbax2/6cTYHaI7QYE3egGlcBBdqreGtoT8WiNxgxVHrxHK0LBswPthzEGVRob5/YgjYagDfKwkJtNDNy+WWexNxQrJDlbb/EFPyCxy0DkjpWxwanASDl4urjGi7U7mOQot2Pm2lvj/fpuIFDz+lxW0OXHszYZLJmqlcH76Ihhh3ALxWVkNFY9Wwmn5g18xZcghV76G5pXGlg29TPebyBBFnT2m/ox3Sgfi3dgajrqubzV4VcKSCx7yKG1ijRVP0+xOkaDibLEGoWqs8+gXWmq1PRctL3IwcBGA+eDASSfEma30vjjzkc/iR0YOVrB0hDEKD6ymKywPP3BSk+JtkLS48SPQExViI4h1ETdrsnIAl7X7hQBTWyI2pQZwYjr5Vi+li5sitJ50ElGbbyt1+gVE/sPtu7o1U0bJ0xq4/18SJ6MhpucwWbxpO+JD6z4ucEuRBGBYzi0FvqKkv88iYKAtwzdkDmejAFmm3RIGQLEPOkvTdkyBECIkA6jCBNm4o28DBXyoPDke63ggUWsWOlm76DNlMzghl4PaUEdDoDSiSjIfHoKJFctxpAQmUwJgt/xL8x90LqOBRV9PJcVnnI1J4I3gW57p+yvzEzXzaZ+0ImWUfff0NVCCBkByIsV1ZFl4ZVzFGZZ+/bWVelu92Mt1q/QCB2kY3dpJmVbN5b17a7w9uy+f5yVsf3JYwZnEz21PNhmE/DdxHrSElskjBqGq2BTe+JekG06JmTolQQqtZOlPY8cS8eDfK5zy7FqZ+qX0ldSM1Y0sneF5O2A8BW5MtHrhJ5YX7SmKu7XEkQEZUjxJ4Fq8l9rWqdr4DQGp1yLYdthlHi3yxUHbCUTnTu+Z4MEri2bV0+u/6bB6QiHCNLrGrHl
 JHP8Vfie
 ZbjBF/G14A8SredTd+lQ7YGEh+xdphpBSGgmGjd/cO0gDTLsRQA3QgZxlM3x3/s3Gg8yFPc3vVm1pk5F8ndcjIlOnJjImxi/n5kb1gGaUrAjDmxtdkNrdYRCPQuUaIU1DlQg2JQ36tXdIgIwW2HfN0OeKfoG3hS8L+Y76At4x9EUctUhZ1c6S/+ydsXwGgoFyscgRber+52olk50HFwDLU+rzKII+lDU9AGt2oVpZ/0f2VDjURxIx+b9hnmBqouoAYETDbZDOl01ANX5ejIYbOmU1JTWBaYDqL8n+0lHU4nAaYYffZdEJz09gAxr8V+nGVyBIv6n1cbPjSM4SDLoQlYtg1nWEuZb9SfWVVykTolSv5BntwsW7lkRLFBAhNZcrIXJ3jYsEEViIjTf/rMa1O//86WNQZaZ88dEWDvM+kwDgs8UET0ChsIXoWf+HfynWZWeT17NCnP12LsE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chi Zhiling <chizhiling@kylinos.cn>

page_cache_sync_ra() always sets ra->order to zero, so even large buffered
reads start with order-0 folios.

Add page_cache_sync_ra_order() to accept a folio order hint for initial
synchronous windows, capped at PAGE_ALLOC_COSTLY_ORDER.  Use it from
filemap_get_pages() with filemap_get_order(count), allowing large reads to
use larger folios sooner.  The existing mapping, window-size and alignment
limits still apply.

Keep page_cache_sync_ra() as an order-0 wrapper and leave the random-read
and cache-history paths unchanged.

A cold 4 MiB file was read with one read() call per sample.  Each value is
the median of three runs of 1001 samples on an 8-vCPU, 2 GiB QEMU/KVM guest
with performance debug options disabled:

  Metric          Base           Series         Change
  Latency         2040.46 us     1733.45 us     -15.0%
  Throughput      1960.3 MiB/s   2307.5 MiB/s   +17.7%
  CPU time         761.84 us      493.66 us     -35.2%
  Folio count      1024           128           -87.5%

Co-developed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
---
 mm/filemap.c   |  3 ++-
 mm/internal.h  |  2 ++
 mm/readahead.c | 14 +++++++++++---
 3 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index b74bc1e5015c..be430934fdd2 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2729,7 +2729,8 @@ static int filemap_get_pages(struct kiocb *iocb, size_t count,
 			flags = memalloc_noio_save();
 		if (iocb->ki_flags & IOCB_DONTCACHE)
 			ractl.dropbehind = 1;
-		page_cache_sync_ra(&ractl, last_index - index);
+		page_cache_sync_ra_order(&ractl, last_index - index,
+					 filemap_get_order(count));
 		if (iocb->ki_flags & IOCB_NOWAIT)
 			memalloc_noio_restore(flags);
 		filemap_get_read_batch(mapping, index, last_index - 1, fbatch);
diff --git a/mm/internal.h b/mm/internal.h
index 566cbd2dce48..16c5fc515589 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -616,6 +616,8 @@ int folio_unmap_invalidate(struct address_space *mapping, struct folio *folio,
 			   gfp_t gfp);
 
 void page_cache_ra_order(struct readahead_control *, struct file_ra_state *);
+void page_cache_sync_ra_order(struct readahead_control *ractl,
+			      unsigned long req_count, unsigned int order);
 void force_page_cache_ra(struct readahead_control *, unsigned long nr);
 static inline void force_page_cache_readahead(struct address_space *mapping,
 		struct file *file, pgoff_t index, unsigned long nr_to_read)
diff --git a/mm/readahead.c b/mm/readahead.c
index 0cdc690d77b7..c8c42c12c61b 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -580,8 +580,8 @@ static unsigned long ractl_max_pages(struct readahead_control *ractl,
 	return max_pages;
 }
 
-void page_cache_sync_ra(struct readahead_control *ractl,
-		unsigned long req_count)
+void page_cache_sync_ra_order(struct readahead_control *ractl,
+			      unsigned long req_count, unsigned int order)
 {
 	pgoff_t index = readahead_index(ractl);
 	bool do_forced_ra = ractl->file && (ractl->file->f_mode & FMODE_RANDOM);
@@ -621,6 +621,8 @@ void page_cache_sync_ra(struct readahead_control *ractl,
 		ra->size = get_init_ra_size(req_count, max_pages);
 		ra->async_size = ra->size > req_count ? ra->size - req_count :
 							ra->size >> 1;
+		/* Avoid costly allocations until we see sequential access. */
+		ra->order = min(order, PAGE_ALLOC_COSTLY_ORDER);
 		goto readit;
 	}
 
@@ -649,11 +651,17 @@ void page_cache_sync_ra(struct readahead_control *ractl,
 	ra->start = index;
 	ra->size = min(contig_count + req_count, max_pages);
 	ra->async_size = 1;
-readit:
 	ra->order = 0;
+readit:
 	ractl->_index = ra->start;
 	page_cache_ra_order(ractl, ra);
 }
+
+void page_cache_sync_ra(struct readahead_control *ractl,
+			unsigned long req_count)
+{
+	page_cache_sync_ra_order(ractl, req_count, 0);
+}
 EXPORT_SYMBOL_GPL(page_cache_sync_ra);
 
 void page_cache_async_ra(struct readahead_control *ractl,
-- 
2.53.0



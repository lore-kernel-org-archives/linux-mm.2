Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABCFF606A680
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 02:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bGn5t7ev
Received: by kanga.kvack.org (Postfix)
	id 733056B05B7; Fri,  4 Dec 2026 21:32:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 70A4A6B05BA; Fri,  4 Dec 2026 21:32:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 620FC6B05BB; Fri,  4 Dec 2026 21:32:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EA92F6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:32:19 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6E0A31C3FC0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:32:19 +0000 (UTC)
X-FDA: 85508355198.11.CC22DCF
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7333740006
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:32:16 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=bGn5t7ev;
	spf=pass (imf07.hostedemail.com: domain of nzzhao@126.com designates 117.135.210.9 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796437937;
	b=AYUxn5VqYN2F+tMEVBrG7LYtzDHRuAiUw6FzqIAO77B6eCXHMWGN6Ci0iixwP+x5de1Il4
	JnoL4iltIEEv6u/HTD8tAoBhB6XEDVLD46y2E6CuvI+huiq8/ml4R6Q/7Tc1+5QClBUFcS
	r0OJRD3EJXF0cUP73SI4dFHB2tAfZ8c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796437937;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b5TidbqaGbWoreQYsmfL6mCjM8rFpoHAAN7Yl1SIbcY=;
	b=CEEnzeyRDQZfRVq/VKw4W/a/Iifk/rMdR5W8g8//LyMSaPHTM0b5J6x6vF57qRWT24dDKZ
	Gec1VzRkJwYji1rTdu4n/15G7nXtWubasxylsmzaOmMWjpVXmWbcHLbcaA3etfAzBtokvh
	GBKOXDl1BmNhyrkqjFxs0XmsIxTAPKU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=bGn5t7ev;
	spf=pass (imf07.hostedemail.com: domain of nzzhao@126.com designates 117.135.210.9 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=b5
	TidbqaGbWoreQYsmfL6mCjM8rFpoHAAN7Yl1SIbcY=; b=bGn5t7ev3tjnDxInyu
	lhTRzGGdMumZlYePKVKENQMAwuw2/HronfqsjGQPb5sNWTbAqeaXCJuu6P9SwEot
	vz8A3CeceXN2Tk2N/6KXvjP03t9ah991cvA31X/Hpy+Qq1Xb/GA8b2gPyxsjRo/7
	pr+f788OLiOB/nxPBC4tYMQfg=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3v6xHdxNrePtREQ--.51032S6;
	Sat, 05 Dec 2026 10:30:41 +0800 (CST)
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
Subject: [RESEND RFC PATCH v5 4/4] mm: swap: allow direct reclaim for synchronous multi-page swapin
Date: Sat,  5 Dec 2026 10:30:24 +0800
Message-ID: <20261205023024.3718932-5-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v6xHdxNrePtREQ--.51032S6
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyxWrWDAF48XFWrAw4fZrb_yoW8GF4UpF
	ZFg3s3GFy8Wr17GwsrW3W0kFy5G3ykWF15Ja9Fgr1Iv3W3Wr1fuFyDt340qFWUGr93Aa4k
	Zw4DAF4I9Fs0vF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7L0nUUUUU=
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBohKRYWsTd1K0fAAA3V
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7333740006
X-Rspam-User:
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: xip8mp9t3j9cz68bbw3mr6fw4eexagsr
X-Rspam: Yes
X-HE-Tag: 1796437936-972053
X-HE-Meta: U2FsdGVkX18Ziz3ots5WeG1K6ITBJuKT6aTmiJIgQCljT7AgKAfv1uTwHBD99QfZ3wcfTwREkDfrQYzMPEetpH1mlk9aKD6V/zQj3P6mBS/hZkHuL3/3kVVNpA3bS0E0f/aaR5I67E65vwISCJgLto8d2DGbTLPe9iYVyPSsQcIogT/p8eSZNFfuDwX+uevwe+zfcmuPjOZtggkt0DWmDtMyDBbxyJJ3se8HddUL7eLBHB3xB8tHvzNPUM74WhGCkXATve+wUB14iIlxl62GaKE8oPW1eOrbAv6nmOSFcsopTRsRCi/lXCMuI8nhBjk0DxLTKSjntvSW0LHSDUliVUp6bi0eTKTCPH52fbLLoNllmNA4RxVFCrcyiuBtMmb84NcYYhDRIPx+tQ+1gOCl0xwa0t22+083gqI7S+HoOxEly04d0eVrMS0NFxFsZuC3UEJWAbU6AC1Y9cBU/LL+K06A0KcJBp5MWdHhE4S4925uI3HdwO0IMHmSh5pwncnyB4WfrnzgL+g4jmkIRQgohYnKKbJMv7317tYaYFy0aJ0MH7UQtlye68AmabcPanWy8ChE0al4vvAQJQTyQOmgAafH9RPMLA2uddvjOmUOzNsZhg+7yBew8dvR34ze2XNHzZgUVH1ywrDdh9LIN5vgacEPDVCR/8SzYcHUpZBVqPKPH+TnEZO++CNFIc6kJpSVYFXYKFemK81poaTTR4aIe6UhYc0/6FjyaCJd9hMg1GBYyNt9ZSJLwtkuHvtKQ+5A49Ls5+iV56xFwLZUDmX8VKNfi88ECbOF+OBdgfpy9PbhuMYmurnI0XHkhiiZ4tevBDyHuh69b3Y9gu4k/j7+v1hjAIxoPTJpiRChHVt5e9DmhLtyMlmn9Wbp/Qnq7dcFvgAXTMbOi4blN5oLRDaSsjM3US9zk36Pra2ZJbJAr5m/kEWlB++MeYnCeBEBtDq0grUXYOKaHUNT6wu88OE
 kCP8elYx
 ELgeVqPK0NkjL50XD9Z8Xduh3vlH8Ey8smDCrHl5XGxfwVukM9qqfh4AvQrA+9lSn5Pv13L0RkXlgATBnIRqtDMkGTbKhPpgt7nXdG4H4wrrWrBgbDvIf4KXnR7n6qnQAVGyH+TNbhn7hmQfcmc8Rf08iIqagG60ufQilda0Ua4UcObi7gpYw8gsJ2bHQ+lJDVF+djjVdrFNcOAvf95OpAhESqW3ufKYXNo8xHQ3toyJvF33BZu4HSnO0oKJKr9mGkG4P3sXMXGUkEzUfTzn5tyjOoJtkqDcQWIY/EhuSar22Iq5cpQ4nJHgdc4hsDwPQJCs07wsrzKmRo03+BQnuXaGrjF5VV4FwUPIJDnQ+vLudC+pRj5d0qC+PXnxHh7FuOvfI37v8y+yYVRRyOdzmFvJ6nhWUpjFu1GZtqnTuNJSBI23WHVrdD4/t12ZEGWJ3KBu+4z8eB8MvQwBVjrEYH8Al0Pg89xUTIe7oNU9rBhXIK1NOuH9ilN1CCP3nN+tcZRue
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



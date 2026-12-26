Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85992606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 04:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=K7AywGv0
Received: by kanga.kvack.org (Postfix)
	id 28CF26B05B0; Fri, 25 Dec 2026 23:28:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23F546B05B2; Fri, 25 Dec 2026 23:28:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12C7B6B05B3; Fri, 25 Dec 2026 23:28:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E5ECC6B05B0
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 23:28:39 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4A3CF160212
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 04:28:39 +0000 (UTC)
X-FDA: 85584853158.24.CB5844C
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	by imf15.hostedemail.com (Postfix) with ESMTP id 135CCA000B
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 04:28:35 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=K7AywGv0;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf15.hostedemail.com: domain of chizhiling@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=chizhiling@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798259317;
	b=qHtTpoLNsmZPZ9AjpP4/ymQbuYEIsFlDkUSP/K1zdb8TglKOxK/h2FiuSPVZTirberGTio
	SYGkuHOvbHcBnxrx2V6UmwA+FQuUdix7qUwbysDFch0frK4imsUiJCFhTSpi2JGojcbkM3
	9srN9kk/t6UCRkHDAbtW0BH+FyO3QAQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798259317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BQ2k/XsgfG2ni0NfLgyTOCN8rzCVZZFQZvHE09HqRJI=;
	b=p/md/IYc3KrIYLuFmh49QFlutC8xYthxp5z08EpYlsjwFT0yyoSkGEEKITMm2Hzn+pd3Wv
	SYFAMOuQjxsl1+k0sTn5vnTjh9R9+vVXuUIdZoTrIOYB6yUSBXdi6h+B/rVy33BbQkEsH6
	rxkHF/wySSw7WToNRQUE89VG6LW7iLw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=K7AywGv0;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf15.hostedemail.com: domain of chizhiling@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=chizhiling@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=BQ
	2k/XsgfG2ni0NfLgyTOCN8rzCVZZFQZvHE09HqRJI=; b=K7AywGv0uZoR8ETDi1
	lpQbVOiw+KhV1qDJmAag4a2NL76HIHalNVMetP+HHv/IPrz6vN/kJ/ub715bDxIH
	pubu4ykn1hOTQlJPRoBPVFznYhKtPCmDhIjzHUm6BKt9raTn/+aJKsa0zr0y3Ii5
	4Iba/O6SU5v8HwTkzVNRYMIxc=
Received: from czl-pc (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHH0NFQi9rcjW2OA--.22350S3;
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
Subject: [RFC PATCH v1 1/2] mm/readahead: keep async readahead marker out of preceding folio
Date: Sat, 26 Dec 2026 12:27:42 +0800
Message-ID: <20261226042743.1976694-2-chizhiling@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226042743.1976694-1-chizhiling@163.com>
References: <20261226042743.1976694-1-chizhiling@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgDHH0NFQi9rcjW2OA--.22350S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrWDAw48ZFWfKry3Zr1fWFg_yoW8Wr13pF
	43Gan3KFWxWr4xAwsrJFW0yrWfW3ykJF45AFZ7Ary7Cwn8JFZI9r9rXw109a4xtw43Z3W8
	Zr4YvryagFsrArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5qXQUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC3AdI5WsvQkcceAAA3T
X-Stat-Signature: ubkx1tfktmibk9t6bc7mxgiupygemi16
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 135CCA000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1798259315-496287
X-HE-Meta: U2FsdGVkX19hB7aQpIjpvj1+nEVZJjEU1xIjzrouV44oVG+bn5xPV3tT2uUzfzFeXrKWDg3eawC2qQnw3Z1ohwtaFvGJ/YXVxsKAo/mGb48VWv1IumQZ5Z/ceikOs0FhML8haC/FByGy2slnIU/wdEFko9HkCOglNE7Ei6eRROg1P1AKQpiEU38SE+TH77VXElXXPR3vA9ONxKKz2hpQmgd+jxtwJYqvBNsrIEri4+QtAoY7peYxEH9Bgcwkq48RS/sKYu4nV8HRe++2092wp/y0vTDMU1CzF03Uh6WVMOP/sAWdZuPmOQ3USMnif7iPHHdSseF7XjTEzqrOgw0Aaofo4dULNwwaELHA/KXrpqFjdykKOkDZzLytgU4zci8auVa74cUJ3+3R2Kh2oH3rIoGCDfepkMUbgq0fDQTcMm7lAnriW+RindWzeaZZefPZ/Ef6546QYjBg5lVenoEBi6Ha0Mg9VNNP2zpMewVJR3HGipNchZYUQ0ivHpgG5J/SK6yijAugRrzeqFzQsbYxIqd6v60tHmTpOC5P7y/wg4jhHc3iS8VxUM9XTJUjexMU/ztfrhLOkNPTsvy6m5xIeXmdWRaoqTwyv2vU5ykUwbU3qyeUb2y1G+pgWviFizezzpXPV5wnhlZJdl7c7d8kS2Jcd9t7tblpYeksBhh9GxvjlswPwN0vjoym9aiewavbkndPjE+PNwI32TZMHqXOnqMRiBj/6cKMVcC8scLANCpW3cckwYOZKDvkH/G1pugWoQEF6M7EUphBaLVYwyfA1Lnm1hceazuC0OTjG1+NX9vKlsRLGWOQ2Td7trEAdo6bHwkdPbKq9H3ykradzs2drop3/reeNFFjz3GecsRKvyzmHU0Xd1rrmICNiSn0xbpkTdNpyW8brKWkabs0jN3jHlIhVW8hPtCU3cLh9IGRy8mbk6rtJBNms943la96KpRk/HlLA48TBqvvlZ54vmx
 D3iAmLJy
 E4h9z5FLlHCy4f1mNylKcRA3/gUj2/T75WgvMCBHisd3qiWjg0CJnx0/c2k/qFjZs74MRs3Ayh44OOf+5izRUtoxJE7AqFIe+ByiskVe9VljfgPCuECKB+R3ptyTOe90prZhJrTkVGLkzVJAyCCxWOHIlL8bjegBqyHpJRtXZN3t7b9FcPrAhHPTQOv5X2ZwHTjTmkGICRSICx+idsc/fjq0m6k5FYPbu7+2FXN/3IW8DYpPVcukkTaXpyAe9vuXTUzOIjITM47Q2hrEhHDl5VZvAR22Q9pu7UNggUBUkx40aCu42m6ZTX88wsxI2kIkijsPaSGm44/5jU/ibgP8I3rPGkxGHOojPUR0opOolXPY61q2LwIa3NrI3MF3ESZm/JvCubcFo0HybS9Y9mztR+NE+x874q8mpGqj0e/mUB9UUqARvJDh7Npvbe+tldYKzDnFrUV84avkT6oMC/GkaNuLF8w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chi Zhiling <chizhiling@kylinos.cn>

ra_alloc_folio() rounds the async readahead marker down to the folio order,
so a folio that starts before the first asynchronous page may be marked and
trigger the next readahead window early.

End folios at mark - 1 and start a new folio at the marker.  This keeps
PG_readahead off preceding folios without preventing large folios
elsewhere.  The normal asynchronous sequential path already has the marker
at the window start and is unaffected.

Co-developed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
---
 mm/readahead.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/mm/readahead.c b/mm/readahead.c
index 6e5563290287..0cdc690d77b7 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -525,12 +525,18 @@ void page_cache_ra_order(struct readahead_control *ractl,
 
 	while (index <= limit) {
 		unsigned int order = new_order;
+		pgoff_t end = limit;
 
 		/* Align with smaller pages if needed */
 		if (index & ((1UL << order) - 1))
 			order = __ffs(index);
-		/* Don't allocate pages past EOF */
-		while (order > min_order && index + (1UL << order) - 1 > limit)
+		/*
+		 * Keep the first async page out of the preceding folio.
+		 * Otherwise reading that folio starts the next window early.
+		 */
+		if (index < mark && mark <= limit)
+			end = mark - 1;
+		while (order > min_order && index + (1UL << order) - 1 > end)
 			order--;
 		err = ra_alloc_folio(ractl, index, mark, order, gfp);
 		if (err)
-- 
2.53.0



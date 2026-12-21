Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B13E606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=SjUsSsq8
Received: by kanga.kvack.org (Postfix)
	id 3C2286B05B1; Sun, 20 Dec 2026 21:16:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 398F46B05B3; Sun, 20 Dec 2026 21:16:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2AEB16B05B4; Sun, 20 Dec 2026 21:16:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EAD776B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:16:56 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4DFA681344
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:16:56 +0000 (UTC)
X-FDA: 85566377232.27.74A4575
Received: from mta21.hihonor.com (mta21.hihonor.com [81.70.160.142])
	by imf23.hostedemail.com (Postfix) with ESMTP id 82AD114000E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:16:53 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=SjUsSsq8;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf23.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797819414;
	b=RRDItFWT4W7IJGzOTHkDwx1m3UbqvabE+7sQDinxqnGu23BheFYavImqbkLekSHVJSCOzn
	XDOZrWB0GXBSD/i/ZqKlUgRq4z7oBwMFbQZU8ZtPgcp/H8NNd3KLjOVbuPTCyCc3PmGyMV
	lYxt/wr2mM+aUj6GurOdXVTou/1neGo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797819414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GZLQL4YcOnhbsKcL/exEvXBg1M7+7Wn6WrO+CiPih7g=;
	b=sZ2MDvesacDWwzH0NY30c0yHFFymrOALN2UBH9sTZj2tyDAqOb2XAqiX8r5xIKIk+qJept
	CtcKSk40js/H8RFqDhK4TptYqrIiFZ/j23A68kTLgZXvye7Iiok+V/gyiGiyOscMGqv1dh
	25ZA/2d/5Q+a9/44xnfy7VcdFqXh3xg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=SjUsSsq8;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf23.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=GZLQL4YcOnhbsKcL/exEvXBg1M7+7Wn6WrO+CiPih7g=;
	b=SjUsSsq8fRNGJQYuNq4+zKSodtYdDNg8aK3wyrOT6KVQRP7lMuGinTvwwqRiuB/kC+QNOgc29
	4TJuBnASqLWCdLg/DwbJalnIAUsaHcxGB1ivTn6wewXreuZTmobhkt99HF7Tw/gDeYE49q1HSfL
	CkkSX2uzCk3DJQJaa+1TcKU=
Received: from TW006-1.hihonor.com (unknown [10.77.215.153])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jt22B5RdbzYl2QL;
	Mon, 21 Dec 2026 10:16:50 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW006-1.hihonor.com
 (10.77.215.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:16:50 +0800
Received: from hihonor.com (10.148.22.188) by TA012-1.hihonor.com
 (10.77.199.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:16:38 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>
CC: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng
	<qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
	<axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, "Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, Matthew Wilcox <willy@infradead.org>, Jan Kara
	<jack@suse.cz>, Hugh Dickins <hughd@google.com>, Johannes Weiner
	<hannes@cmpxchg.org>, Ji Zhang <zhangji1@honor.com>, Tao Wang
	<tao.wangtao@honor.com>, Kunli Lin <linkunli@honor.com>, <linux-mm@kvack.org>
Subject: [PATCH v3 1/2] mm/shmem: use folio_inc_lru_refs_fast() for SGP_WRITE folios
Date: Mon, 21 Dec 2026 10:16:43 +0800
Message-ID: <20261221021644.2890982-2-wangzicheng@honor.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221021644.2890982-1-wangzicheng@honor.com>
References: <20261221021644.2890982-1-wangzicheng@honor.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TW005.hihonor.com (10.72.0.123) To TA012-1.hihonor.com
 (10.77.199.132)
X-Stat-Signature: hkb4gzf3k4ohha3ou11hijku5sa8hr5i
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 82AD114000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797819413-737621
X-HE-Meta: U2FsdGVkX18HpYtHAHVsj1HktPNi5fKC5PE+B+tykSln6+u5TFHNeHPv6rX8WLmJfQUcQ5r4P1imAgy3v9UK7IAQZ/BIlxd5QEL/CUtX9cl2drXa+ZttRbXxxytCvZSKakXWpJnerSztwodEiCbYdEEC83qI6vH+nwNXv1UBiqOp4/a7jQYhIhKjNIL3NnJtDlGYwI4EHJg3vDyDKXE27gc3D6c/np1h/KK3Bv+jbIHeYgbcW8Z9bh3tMZqxaIs8akzCYXrgWdaWDjTNX2HZ+fbVHRc39tiXeAq2d4bykYmokUh67XOghEkuLrISjfIELH96JEktGc4xkuwOYfyvwcZuCFT7QBXIRFPlDfc7BXIz6SqQzEf7iSBvaImGngeV909sQIfPM49yG2mA+vAIpifgjg4FYsM7mws8vTJeI0zBLNT5AYmIkKef0WXYBWQzoIEko5pKwDhwCHwYysqxGAxFi7Pqx6RzmNt3ChAspOi7qFkOPFhT0D5Dr/l34hkeKWRefXrIYO/DuXnvo5lD9irBRgPA6F489xzuQCPR9asaJSU3Ip6QAx5+q55jNFpFvXCMtnA4ygj1FlmMBAEXEKc9wa/zsmCbooP35hh5dZCWqvREmY9j+CKSmrcmHikBljpw190/DSeVO5142DfoPCyAiaIrR3yzt3mF49LMGFh6ZiPcQPhR2RM1N3DpSa1kB91RxnmZuFHlAuHbKw8ZshJtLjVajSt62ALxuoCnB7dMT7jPT5nuczjbI/wG6wjR2YlnPS8EArQay7hvqLfLVrBUptnwmIomXf9zKPkB5qgbSws8SJrqblzHckYlbdnPvGB/v1VyAs8PlHpEleVPPQ923+6moHO+hcnMQsdKpZb6IO6zPHhYojpFPNl3nMagHe05XtdTf/6U9QI5tATTyIcORx4BrHn38lkXH7446o0Bxv2DD8A+21cSjEGytLjXaTKf4gIyGxL0DAfzGPm
 cuCT/KBZ
 BGQ1PeUDUW3jvBoiX53aX2+OoXxhsPWcQCYkGcWwUNPggsbFCvCCpMbLGs/YkOIX16N3o0E+4bOKHnC4xZBaGY0jtbqq5ypIn07N60CGWto5IbbNpY/qpcxrsGQMyZdgZgx1OrbLw0t/hIItAlaI9Dn+KWUAa2axOygV4Do3FAdrHhyytW5RItkmvTLBEvDLkNgQkiqs4TnoMdAk9Zsjmz1g/YdSTteJJKo0l+DuEkRaqEVNMwzJXTqa4WXnGvZW1e3UWjhOSZSPvHMACPU+AnQMSmXSqQ+jfDplCjANDz45cTRhTyAT9Skd8V1RVj8IjLVCOcAY/4dnhgsZybIcfBbfkbHIsbEMa+Ux+ph9+qbXg4Jl5Z6lueGSG7j0+AhW/YhS+kh53oqdliM/2mM5x5H8Zdg+JufC/8wN6zQRW4h+VIL9pSzRf32gxsMHfe6VyLfIDFiPAgnfLakxOVzJKvh5BArkZnJGFbBC5uA1vD4B4RKeknY5dFmt4NowIFSSPYAiUpKIfTuBj1wucmeLxDt9MaLs7uMs4zvwg8HrDAuPNt2EsUNBoSOxhIqbS2U5HF9cZoYy0MSIEcd0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_get_folio_gfp() marks a freshly allocated SGP_WRITE folio
referenced with folio_set_referenced().  Under MGLRU that bit is bit 0
of the folio LRU refs count, and shmem_alloc_and_add_folio() has already
passed the folio to folio_add_lru() by then, so the raw set bypasses the
refs count.

folio_inc_lru_refs_fast() raises refs from 0 to LRU_REFS_REFERENCED
without promoting and without touching the lruvec.  The folio is new
here, so its refs are 0 and the result is the same.

Signed-off-by: Zicheng Wang <wangzicheng@honor.com>
---
 mm/shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index eba2a22af9a0..ea824ae5c513 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2826,8 +2826,9 @@ static int shmem_get_folio_gfp(struct inode *inode, pgoff_t index,
 alloced:
 	alloced = true;
 
+	/* folio_add_lru() may have already put the folio on a gen list */
 	if (sgp == SGP_WRITE)
-		folio_set_referenced(folio);
+		folio_inc_lru_refs_fast(folio);
 	/*
 	 * Let SGP_FALLOC use the SGP_WRITE optimization on a new folio.
 	 */
-- 
2.43.0



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 533C1606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=SjUsSsq8
Received: by kanga.kvack.org (Postfix)
	id 5A8606B05C9; Thu, 17 Dec 2026 08:37:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57FCC6B05CA; Thu, 17 Dec 2026 08:37:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41FF26B05CC; Thu, 17 Dec 2026 08:37:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CE9DD6B05C9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:37:12 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3BC2CC0303
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:37:12 +0000 (UTC)
X-FDA: 85553576304.04.DFFFED7
Received: from mta21.hihonor.com (mta21.hihonor.com [81.70.160.142])
	by imf28.hostedemail.com (Postfix) with ESMTP id 1F156C000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:37:09 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=SjUsSsq8;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf28.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797514630;
	b=AQndbA2Lp6odQliaRLRBXiAujUJL7h1Up46vfCzrOFDHL5CaTvfsguxVia6hOWT5kF0tQw
	ARvnO+OtrMHxtAWtDgV46ayadRbAuEWno83/G/BZJKy6gu4sxblZ8SWECOpNRtcU4f9ipo
	rp+XuxoXyso/jNFUI4XmzcJOisEBfHE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GZLQL4YcOnhbsKcL/exEvXBg1M7+7Wn6WrO+CiPih7g=;
	b=PWijZgkWJApOo6+zV6ELhbZmEEtM+14wb+k1gXZlkMY1n1YVOv10XCK9nuDbHyOVa2UzPN
	Pm/dgEcxy4+6EQDKCljqqexBpuQMPTKpdiPHPMd42/MceF07LftF0AwOqlxJJ8uQSf5xRw
	+8zxrOWfr+VHy3IlWrkmq/QDu5EMUYw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=SjUsSsq8;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf28.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=GZLQL4YcOnhbsKcL/exEvXBg1M7+7Wn6WrO+CiPih7g=;
	b=SjUsSsq8fRNGJQYuNq4+zKSodtYdDNg8aK3wyrOT6KVQRP7lMuGinTvwwqRiuB/kC+QNOgc29
	4TJuBnASqLWCdLg/DwbJalnIAUsaHcxGB1ivTn6wewXreuZTmobhkt99HF7Tw/gDeYE49q1HSfL
	CkkSX2uzCk3DJQJaa+1TcKU=
Received: from TW006-1.hihonor.com (unknown [10.77.215.153])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jqsJy14djzYky7M;
	Thu, 17 Dec 2026 21:37:06 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW006-1.hihonor.com
 (10.77.215.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 21:37:05 +0800
Received: from hihonor.com (10.148.22.188) by TA012-1.hihonor.com
 (10.77.199.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 21:36:54 +0800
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
Subject: [PATCH v2 1/2] mm/shmem: use folio_inc_lru_refs_fast() for SGP_WRITE folios
Date: Thu, 17 Dec 2026 21:36:59 +0800
Message-ID: <20261217133700.659986-2-wangzicheng@honor.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217133700.659986-1-wangzicheng@honor.com>
References: <20261215094233.2328761-1-wangzicheng@honor.com>
 <20261217133700.659986-1-wangzicheng@honor.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TW001.hihonor.com (10.77.229.151) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ybjcnt8r6py6dnbcps1fhe46hc8e59ud
X-Rspamd-Queue-Id: 1F156C000D
X-HE-Tag: 1797514629-791018
X-HE-Meta: U2FsdGVkX1+VxgEq//Ii5nLXehcKvBpym4pUVcXWXfW+D582+AEmRz4QOtlXinOzwZ2481403hl1GgEQmxgozybtH5uKHKvLPhnTzK1rssi7QNZyDSs6cSJ+ruPcHJhxai9KS9a7Mn8rYlbypS7KdJzKrY13e9trTgYkvv1XkoRiugBI1omONj/d8yeIpbyy80KHcGRXoDkFV5ffH3C5QVKVevBc6QPVc7SskQPDBDF9fAHb4XRow5qRdZn2knueQySyfZN7BcHYV3pmtCOhP9najkGQYXvqYzz17T5C0lHja6PrxHA3fbedUMdNFM3O55p7WSXTTlZaQdEPA2gafuuDYzGOTCamlJMvazOqawMeJ6x9qpgfeTb/TQz+cEOg3NGMaXfRrVOnFJEFvWHn1P6M++71FwdVvJFYC7/NQ6CU9kQDxuVxsokdHDnRTDt/RF0eH0B7b9WubpjhqSkcj0cR5zmv3TOEGzQSXpbbHHEMmtAJAK1QFIliKzvylPywhth5aEiZ2mtsFl4xdo7AQMNk0pOlqwAp+oGoTFLijfyq/3sZ+GTnkIEcIvN2jChxYEFL+FKWDgShk/70beJBLzxscgOEVLLnAuaf4BtB7+FPyunnNpr7lS0jJAPoYk76E2D0FC+y0aqtM6tu1RhovgCGVYW0x8tXTnH90zp6ZHordud0f2BwYDlR8C1qjVfNioOnr624Bw+EwnxIL+RmfBWkLoEYo2I5pvFYbb5dZdPlYcN9631VSmAyee1yhbMlXFLSwAQVMGvovbYmrzZ193GdJNZdiIiFfdkmyVWR0Qb+MBBsEqVa4ZjI5zM9hMFsHJBAgUsk/hz/rv56K6lP9yh+x+iYUuymVzxw5hF6gvEKEhhVWJ+DeCEg2nNEFlUz9Qz9JXQslwvMC9B+rlnk4BvFwQTY0wvNYJQlRo0ICi6js4Fj93ynvQQCvBpfOXk8h8sHcAiA6a+B8Y6o2fc
 F+7GfZiB
 0vC11hdB4SuQTOyWeC6XMDP1divLMD4tzqSvsWNU8mniVac8sNPP8DDSWLUirREZfkraXBzsUXv3QPMzCx9i14xs1CtD7sE+OO60va/6vUtb12gA/aKaUZwWQ7Y0KovSpFIqQxj/7hqTt9CpvfGi3xCaUW3kbirTr0oLVZjLTiK67kApzZ/1jxaxGfE0fgxRrCAmMasjNxKs3zT+1z6a59lIERsjN6ckhwkgwHJCLTylY+bRCOcjsPJPCFGVCTJEQgtjiPEp/3jy9eoP0E6WDKQUdOBNWa0+FG94gWp1vWVCv/nrXUMl0r1AFjZj95FvzNXMw3XKzs7GwkP0oPyCRF2oSOR3wCVjv93Xn9IUjq9RU1I1OBQ7vpW+IkOwtmu+lypf6myT5usd8BhpekEC475ja8o5/JSP5PAXRTrraA30CVoZP1lPfwQsZNnSftDFVkw0jn+5kT6vbE5o3qmAhtvv4beHq8EYLRLTXVaAvwwzQCqs+eCG5NMTw4lEdoYfCVf9lTg/gpXxiIrUqpIXnd6HS7A5i7a0wH8YWUKGqH0plfHZYP9Rwgw4dwenb2OTPW0+B6QTwMx0QxmI=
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



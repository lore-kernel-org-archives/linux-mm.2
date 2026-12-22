Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97105606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3p9muQ/
Received: by kanga.kvack.org (Postfix)
	id 30D216B05C3; Mon, 21 Dec 2026 22:17:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26F436B05C4; Mon, 21 Dec 2026 22:17:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09BD26B05C5; Mon, 21 Dec 2026 22:17:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DC2896B05C3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:34 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2A442C01C0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:34 +0000 (UTC)
X-FDA: 85570158828.30.E1116EC
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9A6CE14000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:32 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="E3p9muQ/";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf23.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909452;
	b=PFRWSH+lY6wtJ4L1VXCY30JH2GJ5VGNqnffslcJH6TSN3CyUSqyeC6q9V517vOuOLz+WiK
	2OniFPUsyszrRiDIXj+jXt5qZFDYNi6AlIapcDxsqW5lOQKmKmBNwpCA9/SuyQ7txTxhnL
	y3kgDebk6jT4zA6+FZ79x4g41JMoFpk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909452;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QIDsCKHnk1Gfn2bkY59CAlIbsd5H1V/WdboxYS4pDaQ=;
	b=A/WKVfOpk3+a2ID2pwfWajUiQV3uSAt+O8ykbXXe5VIwBmys61eZ9Iy0vHTVo3QN0kb/rZ
	C7T9sbfMonOFvhmkhyd8Qk0qCjF9oNVOu+5mB6HuPoDsBEGrUzRaWuwfvSSal8L051uFnR
	0nmLy866G2f1Cu1GkjQGTS8LSI+Szdc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="E3p9muQ/";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf23.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=QIDsCKHnk1Gfn2bkY59CAlIbsd5H1V/WdboxYS4pDaQ=; b=E3p9muQ/cH28MqErFq1HH3SvJe
	+D+mVu4oor1DDhEx7C303NS23ezZb7ogLZ0pWLKMdA/FTeuUZjop2r6H15xF5otHXs6m9FD8DipZS
	+jnB7QbDqSwNAZtJH0EvlbIIJGBc8ixtifnv/1ZnbFhD7Y8IAh2WqIwmNbILzBaopeRRgxoc8zMYM
	LnKLU+HOjY/yKyljDyrTOseb9WjoF8oyCC0VcZ8JnZdeYZEk9m+2ilLn+cTljzErtB3ft+xvYH91E
	IkH38yEGx4yXRMf9enftG8wUS0bUIyYjlQcQrAdgySOjebJ2rnfM2MFxLl2gDr21dOOVIzXeNupNp
	3eQ7jooA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNX-00000009YTX-1sWD;
	Tue, 22 Dec 2026 03:17:31 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 17/45] mm: initialise VMA_ITERATOR() mas.last to match vma_iter_init()
Date: Mon, 21 Dec 2026 22:16:09 -0500
Message-ID: <20261222031645.121343-18-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: cxwz681yf4p854hopah6jsme1ahisc51
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9A6CE14000A
X-HE-Tag: 1797909452-649289
X-HE-Meta: U2FsdGVkX19uDhOiR/JwwhkYVZHQd6pHf8AuzdKsJn5edqbbTKYUTDL7ppMzJZFpSvMyxWxZy9OaVhhdAFyKdUOBds4MkvCvgr7wS3xJZoHUfNNY96prBtvFPyR3rpD3GD/D4rLAJYk7mtppAmrcMtlgIxDMUhZcJ5oSpMMaogD6Y8GEJx6Q0jS1K2Yr5730Xfg6D44Snu+oBFB6KphtjlHVQCo+seGfnpJNYTrWSALRBRg06ivsUXwc8ArIfAeX6ii++W/AVUGQ+rns6pMo46Cn8HK2y655ofthxuAfIpFxxe8PzjO/uaCcxA31ssOOaYPsTQgVoJ4GorfT73YFlFUzyf0Y7BR1hOLUh1AxYLOMzidAeScySZpt2Q+OIrQUn8Zc2+9Lh8PexoMFqYsabFRN0S1gXQexPGC29MYXJeQMagkAmNF145Ue1qyu7g5hS0uhnWP5miwwaTdbj9YQ5bU5yJ7jF/9CgpUNgZv2K5nJt86zO9SxvBgCvW+ClQH3QMrvO7SqaaYiErDnwCpPRscJ08keHepLNkmIQ5gIXEyvkR1SnqmMt9kH8jJMV5bwk2nG51bSg2KcRsd4zFmWF4YCrpRWN+tr0EcyRBa3tk0wjF4c3kiPTNYrdU/9x6Da8qf18n2Ug0OjOUIYB975YhsQoyFOHi/cn8wMufgRO1uOFcQUsgnmklLe5/7MOcMO9668mi6dtZbjXDs28o2cIU5bybCN87xXlCmZFdxgIe9gTd1+zXVg+wwpUsq6gWb87/RJS/GIFh0W4eBtN6GDRHBjVvsdyj9E3vuayQtLVI5j9k/B1LUKrArXLrT9tFE+5/RO0BJpVzNP/0NF1sjuXPVfhZc7u6MJs+Cpx5Su5U5AN7QwFB1zlIKp/2oVThfLUT9+RcpQx5g89bh6/j90UnHhyRWLJyMj4b9YqK3zgXONZF82jk+FD0Fgvds4X2CkFrKw7V9yMMsElYhRbIE
 nWRamxv2
 Opk58bJNzQp3u/wjqO24hGN6lTRTxwDLxgap3kVVL5YP4n7uwJA0hKdwfwvoOQ07WOXSc7FLh/jIa2NNfUtkyaczobxaq4TbGybfLABwKw9E/7MtDaq2WoNVcQ20w4dr8tY3qkjLavk8mMWPh+T3kob2vWyX9baUtwHWzmXXtMoln0wPX6F1xXfdA1b8PgiHp0QSnoIrkBmlWftHSzo/dLlbcRR+Tl4JArVM8LEgXTDyU1bs3HvwAIPhHn8RA0mUsnrBjFtNIois8LtmFqEiGEQQlvw8ZV+mIgCqmZSfAQMwuLIE3VGak9n2CVJpbzbFKGppJY2CtukKQl/sHBbItewvz2GdxylUhoJLrWv2KlmSOXSYmShu1V4a+k6IyxZICqyxZaFMlfjrSskxsAgBsUaDhWilBwkliSaVGqoaCmddp/Ok3dxpoy4Apy+cB8zwmLuQrcr8bDMkaJ5Xbwe5u4LVkOTQYxjGqe+hp/bjuwubN07HphgIG144uvrKqOyZmLwydnvT+4LOe9rA7ZWGjtOuU0fzrbTItiqjEqVY4MmLOAvGolVAN2axMdUCr257sILXZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VMA_ITERATOR() left .last as 0.  Calling vma_iter_next_range_limit() on a
fresh stack iterator hits a zero-width window unless vma_iter_set() ran
first.

Initialise .last to __addr in VMA_ITERATOR().

Fixes: f39af05949a4 ("mm: add VMA iterator")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/mm_types.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index cd742c4dc5f39..b747b3c9a6421 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1591,6 +1591,7 @@ struct vma_iterator {
 		.mas = {						\
 			.tree = &(__mm)->mm_mt,				\
 			.index = __addr,				\
+			.last = __addr,					\
 			.node = NULL,					\
 			.status = ma_start,				\
 		},							\
-- 
2.47.3



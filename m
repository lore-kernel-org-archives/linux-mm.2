Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 795F9606A689
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8GfgLfq
Received: by kanga.kvack.org (Postfix)
	id 0C3996B05BB; Mon,  7 Dec 2026 13:25:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09B676B05BC; Mon,  7 Dec 2026 13:25:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA5D46B05BD; Mon,  7 Dec 2026 13:25:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 888C96B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:25:05 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0DDF2C0A76
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:25:05 +0000 (UTC)
X-FDA: 85518013770.01.19EC8DC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0452A100011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:25:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q8GfgLfq;
	spf=pass (imf05.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667903;
	b=6qH2TaMUHOk7LFOQ+1V9ZUp90FVsOx236pLTR8eUAcooU6uNJVxCLg+khokeU7snoFxZU+
	ZJX+ZT3m3JuFEcW2ECDBgITwakZHCfdBqdbfpppoZAmQxJjT6iYBDHWlVwaMCqwI9ARknq
	Q5cxl31za9adPmWA5hC2IG9xlNHz8dQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667903;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Z5gl8hkOhf5Hd71DDkwosdLPHR8DgIyk5O0s21QoW4=;
	b=4ZNwEDtIn1mTXez1BKsxN2WkMm80/CdioAES6+8/Upo7U2kQxu9ZkL7H374pJs5hCesvyQ
	0J6eRgIiCo0D28XyMGklex00NLV+y3zKLFTYuhQGM7gZA85qpIqUfKqBhyTeGFpKPwom5S
	XSKtbixAIoFExl8JRZWoSTuikNnRkmk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q8GfgLfq;
	spf=pass (imf05.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 597A141FA4;
	Mon,  7 Dec 2026 18:25:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04021F00936;
	Mon,  7 Dec 2026 18:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667902;
	bh=0Z5gl8hkOhf5Hd71DDkwosdLPHR8DgIyk5O0s21QoW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q8GfgLfqoF9EpoYS+8Tz26LfLFOjvOOdDH+prdzx/uYBQrT0ONufmiRoW7UKJ52Zp
	 e6ARcUCeUrdTexeUZqaY7UlGilBhzW4YoEyfabthO3Hjq8G/fP4475vP5V7wh6Bk1u
	 f+X1ZzI0MiJ+55eYt52iqy9Zs0exYYs9xjKIjWbk8D8xj8p2gac2KrXVvNHpoMJCmq
	 5aduDT5pE0RmpT4Pl0Nbezl5RMEb+BsLc9EzpNV5zPCIHjmSQZVtNWWRhvWADeZObx
	 GA7HJS2/LYhRv/zL8TBBWx8/T1lsMSQnNbKcI1plBAf3p7GvRILq6fctztP8iKtNUx
	 1xtemm7LzOsxQ==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.ams.internal (Postfix) with ESMTP id DC56D1980050;
	Mon,  7 Dec 2026 13:24:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 13:24:59 -0500
X-ME-Sender: <xms:-fkWa4li4iFkns3RPE-v-q6qnMDMDRCGwJzzpOnuaPqnfJJiKQFSzA>
    <xme:-fkWa8_-lZDSXqhHJ7MDAh8ow6zA0F0KHtae-zZYmmY_KoGzCKmSGEmbnLz63idVU
    z6LlzrTg7uzxpuuXvq0MgeU6ecQDrciG6DmiMOpv3y7oGUxeUVkVAzo>
X-ME-Received: <xmr:-fkWa5lPcTg8UbEgHv9DrpI53azY9_PgNedyav20AyTV1ACKW1HZbQZu1os>
X-ME-Proxy-Cause: dmFkZTGr/KDGB6HQEnBfrcFtrAC0MsOuApo/DVTAJjy7cLwPHpg0hsRyjP/tztOWnXUqEP
    O7l8atitwFylP81vYPmYSJe4EpFdBRbb596eoN+2tRKpzW454mdVHCqPsw3Q3Do3zCoS28
    LUTSbLsSzf/QxEGgjohgLPzmSgUgsFkbp6pHdnROsfuV41eBtrUxx2dbeq2GzmIFkcB78O
    3T9cudjgBjkZmjZyo8Gt7CYSO9FfppDmtxuSZ5v3QP76tnfdAjVKIhqdmwNudIqm4BpjLP
    dej5dzFOrUPk9mDoyIVrTJWvUiVQH5RTj4BaTqpt/54HeFX/lPbA61Uud49yqyOW5MvhYu
    DIycYaqx6Rd4azP7nc92XYECr72KbiXo9BHS1vXamaP2mBZVZDPOrQvxcCA0Y8wblInXNY
    CB0/2v7rkSABh9mgWPLLKa8ZbFq0KfSiKq8zaz/gOrwCHSBzDZCn5eoxYFXh6c8FFyvzG+
    wC1ppPwl3s9/yRpRJiXaMF64e0hixtRsKHAKaEG39s9rFeaOc6p8gxjdwE81Wa0VfLOuub
    x3XMZgzOSQTRD26+LRNIKa7qE2ZLWfFDr+AaQtckbZAOYpq0qOAZpl5p3aUxphnY1EaI0v
    iKFX2AJWKVFWr8NkcRoOXwUPSoatJQSxuVRqNTDoFtv/uzzH9lfeaBzMCTgQ
X-ME-Proxy: <xmx:-fkWa6miGhjzZ1lYebGj4NQ7pH4f4Yzws_SbmB1QqZZPU7r8dcjTyQ>
    <xmx:-fkWa9tmSo_11IZ1igcdoLell2pc8opnsn7WFmhtB0UC3x8gLNTWNQ>
    <xmx:-fkWa0J0DqAklcUJEI3xD0kqX4S3_n8fJFbt8Z-2Bc_fkFJjfEvkGw>
    <xmx:-fkWayi25d4MaHZFlDoawBhtCjOSezAcJjYwnyIHTSpGImAXdFWUzg>
    <xmx:-fkWaws4wmFWd4BJP7ROrFpvmTyu1-qjtJIbEVEtK7C_vC9OrdQ5qjrF>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:24:56 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	Dev Jain <dev.jain@arm.com>,
	Rik van Riel <riel@surriel.com>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Harry Yoo <harry@kernel.org>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Mel Gorman <mgorman@techsingularity.net>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH 3/4] mm: page_alloc: move change_pageblock_range() up
Date: Mon,  7 Dec 2026 10:24:38 -0800
Message-ID: <20261207182441.2810512-4-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0452A100011
X-Rspamd-Server: rspam03
X-Stat-Signature: kfnfxg1t1zctfuzpntsyoenipjm6r5kc
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796667902-224822
X-HE-Meta: U2FsdGVkX1/Z/JA2WNLZUO7OoyNeOonLWd28/Am0Hit8KKn7dDql6g0NG8iwB69zSLw7cK5ZDKXREbzM9kwwmsWqdwgSkrE6QRrNkmWnSm49gYqGdPyiHzI1wTjzVhjjXF+ijg5Cy+bNuGQaqLygEOAdaxXiNMIQlvPuvFofbD5mI5Ibmp3/2PwL4zegbQ1XzsffMA/goGtb9h4BOJdA3/bhrRoHNpU+/LceJWWybcD7zN5p4HVxkjiJbQw08GiOBUTvzb36ykDdlfTAhoYmr2MD9dFPutiqy7DFrOSpRwrmCAAAFc0q+jCXtV0fa0QxlOxsvEL2QigWAX4VAYeRTv42jLoOf2or9CxIfFcn6OwiDR1ig1sm6KmMfxcWRBtFdL3gKJL3aN32e/kGe+o6omMAso695zMBNJuvSyk8EWOhNmQXe6C9QRDpQqzU9ADJsLqxlmyEppcXunWsW1l4uDPLxnNJ+n0UkYQBrqv3GbS3HOqUmHaPKT4s1yaiXrQltoIPd8wKyKdw2d/klZ7Nnlkbl6UfwmFoF+Mtig1f9FytxWEdOyvaRVdt0asZMNlFC1va7CxMsyshILNKJHj0L9BTbdx2xlkiZ13SDgXRBXdH/fWUvnPIAUjv4SvK4Km0bwC1Kp9V6NAj1KDfvBB0s8ex9KuSFdn9rIi1/usuUpDo9GW457oQtsIu6/WvWNr/ctJjWb8+RrG/OeX98yAnWjLwgSh0DyFfkBLAqzQ45wQAjwln4jK8l00bZPOjjp2cT1DA3+f6Si8AFhrmJp1hWwe7ROXgjeOnY9FhutLpvDo3gl+GpqgNp+Adn4X6a0Tp0xK3Pbu/Z3KcFyYhOT+2jbAXN5OCQ1JKmvmJ/NFaVcgUmBVYoe/afHd9ihZLv6Sb3SoqcUXzPDdCiro+uoRHwS7QeEX9/dDuxF5QjOPuUJs2GLeeJV+37MWulY80ddM0teEw48hi+aXJe9YSWcl
 5CVCUywZ
 D7Jz9WnRksWdrxTEDKI0ikkGGF7S+E3zMxDL+4tK/axigJv9NAkdCq1OhMpnV2Lkl3FwHU/85XPVPL7nwoWVBX7R0TQF9XOz5H13BPBTHXHo5MIKlJ3KDgLr9KY8EtA7b9nxt9DOh6BY0nz4btS8wfpcfgTQzH6Pnhr0vurZd2M7Za9EF5zbC191T/PHHkApcHRKOaZVUqxVUrAbpy9x4000MftDliR5p3MMHDftUdtjXc3OTxSX2bQ/HsZUpCubxjwgMY1XoXcgLMHf+Jo2LhJh0vsH7cUKxLLIzVMtp9PnXa7jldkCiZV56xPVLD9XlUpaDuHARZYji4f0811R9XwTcteUGLqJJPSalfEsfmKkxnO00YiR9hwNeBrphoNX5tSY1bXLGqIwQOpqeENVYWmNCbbXHaMOYY9kF1gjrxpdkkfyOIdhRIP1xzWMfk6851dk3VMefCXFBt/wyk7BJQF7x+h3Jiuw7YV+aOixUmDGkE3gEa4HtY2OBjyigVmtWaCXADXZL/c+5msz36iY5YrcVZy+VJIakRLon
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move change_pageblock_range() next to set_pageblock_migratetype(), above
compaction_capture().  No functional change.

Preparation for converting a whole block taken by compaction_capture().

Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 mm/page_alloc.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 0bc2c81fe8f8..bcd984d4ef70 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -545,6 +545,17 @@ static void set_pageblock_migratetype(struct page *page,
 				  PAGEBLOCK_MIGRATETYPE_MASK | PAGEBLOCK_ISO_MASK);
 }
 
+static void change_pageblock_range(struct page *pageblock_page,
+				   int start_order, int migratetype)
+{
+	int nr_pageblocks = 1 << (start_order - pageblock_order);
+
+	while (nr_pageblocks--) {
+		set_pageblock_migratetype(pageblock_page, migratetype);
+		pageblock_page += pageblock_nr_pages;
+	}
+}
+
 void __meminit init_pageblock_migratetype(struct page *page,
 					  enum migratetype migratetype,
 					  bool isolate)
@@ -910,17 +921,6 @@ buddy_merge_likely(unsigned long pfn, unsigned long buddy_pfn,
 			NULL) != NULL;
 }
 
-static void change_pageblock_range(struct page *pageblock_page,
-				   int start_order, int migratetype)
-{
-	int nr_pageblocks = 1 << (start_order - pageblock_order);
-
-	while (nr_pageblocks--) {
-		set_pageblock_migratetype(pageblock_page, migratetype);
-		pageblock_page += pageblock_nr_pages;
-	}
-}
-
 /*
  * Freeing function for a buddy system allocator.
  *
-- 
2.54.0



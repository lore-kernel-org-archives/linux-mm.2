Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92EE8606A69E
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emzvoCsO
Received: by kanga.kvack.org (Postfix)
	id 6B7C06B05BD; Mon,  7 Dec 2026 13:25:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68F246B05BE; Mon,  7 Dec 2026 13:25:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A4806B05BF; Mon,  7 Dec 2026 13:25:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DA83A6B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:25:10 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4483D1C455B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:25:10 +0000 (UTC)
X-FDA: 85518013980.16.DA1B36A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 325A11A0014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:25:08 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=emzvoCsO;
	spf=pass (imf19.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667908;
	b=FMmfKfoHfo2Vbuhy8zXb9ehjPGG2hK/31IRDgvUWY8fRwqRbC2W5HuAaIPjn9fSMbzrBun
	JzQj2Dhf7IE3Q+iI7vlOgVWYvROXIVGMbxyosOgQePtXmuuXFHHSLkxMhFPCQGPGqj3Wwi
	pJAyODMd4ogQRXI95dRH/QeT39M0et8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GpTSUdj20FovK0occ/Q2q9g8z86JTcODrwLKaF+v280=;
	b=RnmbASfNEEkdVFvupXovxhVnzmMl3QkdcmnBbMgmoqkOkJ+poY19vlyEk2Sc4epBhuDNj0
	3wXwhzqB8SkvK/2haOsF8j1b2ozAvzv1Imx2nigc8IfjamTzNoCnf13sol5H6WGOpMjl2a
	60V5mYIiGwfKyn8SmHrVdBIrIC9/f/w=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=emzvoCsO;
	spf=pass (imf19.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7AB6F412D2;
	Mon,  7 Dec 2026 18:25:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0DE1F00936;
	Mon,  7 Dec 2026 18:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667907;
	bh=GpTSUdj20FovK0occ/Q2q9g8z86JTcODrwLKaF+v280=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=emzvoCsOyS4C9k41PhWqk5elbZnOIqMfTYfKiIvTRk8NC6omHKPOqy/qbUCqc6gMo
	 ka6ItOVDku3ng8RNTzwqZBavxWrkvjZ8zjovj4qs13/i6ej8Wrn40LOyMfHvR58hKb
	 jnB4BJn1rxTXVxdhELZ/aCzA+mEsDVOarEkVWg9vIPq1GlcLQaoJQSZ/SWxGXD1Jow
	 zxjJl7ji7hXESxSreTBwiXS0jOHYfIk16X6IAoKH9NZgTaq/fFmYEIzm4ItmQyn2H/
	 TxN0TV+QIk7pESmV1R9xQr/tVLgDnB0iiyayxy7SXadcM45eLJPWGPpjpHw83zkNn7
	 BFf2lw4eglF2w==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id 74664198004A;
	Mon,  7 Dec 2026 13:25:03 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 13:25:05 -0500
X-ME-Sender: <xms:_fkWa6ZUAsougB6Bi8WyFRIa737CgZnxy3JCUkOjaw_rQi_aBaBwCg>
    <xme:_fkWa8pmyTwA9OuoduG__FDU6liuarfWJVCPR5IfT5XwDwDgoO7dkmljTPh38KOsJ
    9z_MgQGEmRVklAGgqMpyuVhuLJXhVItta_86YWdhE3ZfTHCxbM0Pbo>
X-ME-Received: <xmr:_fkWa3w0sdwNgKQP1lUoo3441EyLtCLy0lZW5xsHF7UCT5es9HNg1V_XiYY>
X-ME-Proxy-Cause: dmFkZTGr/KDGB6HQEnBfrcFtrAC0MsOuApo/DVTAJjy7cLwPHpg0hsRyjP/tztOWnXUqEP
    O7l8atitwFylP81vYPmYSJe4EpFdBRbb596eoN+2tRKpzW454mdVHCqPsw3Q3Do3zCoS28
    LUTSbLsSzf/QxEGgjohgLPzmSgUgsFkbp6pHdnROsfuV41eBtrUxx2dbeq2GzmIFkcB78O
    3T9cudjgBjkZmjZyo8Gt7CYSO9FfppDmtxuSZ5v3QP76tnfdAjVKIhqdmwNudIqm4BpjLP
    dej5dzFOrUPk9mDoyIVrTJWvUiVQH5RTj4BaTqpt/54HeFX/lPbA61Uud49yqyOW5MvhNS
    amkwDAphc9D+YyL9GHqVvWX+vBLwlxW+CWzXMTs/m0nc+xHSa6cCVmPJ64wzHV9LK23JqV
    T8iYCYLdzBJjIJ8lZQ3XAL+A9lGmyMBBRCJHgb90wvNPPHWrm1K69ho10MNFMw6FUwNxO8
    D9XhOlrB95h28e2x4ys8SW/08TTmtzMMmd6eLlxaQGJ8A2wAFASsKlBHLZHsrE53leBNGR
    /P6oywmOOWvbsWmbA5ly6hglw7XmaR8N7xYljP2RxsuiDDsCMahpZSKXqV52vRB3Qk2Gz9
    2XVSU8FCGosEReNLtV5h8ZBRASrFjBtTO8Bj/9SFF031B9in1BKhy2dFurmw
X-ME-Proxy: <xmx:_fkWa0KYvJOK0ZjU4o5gBtihkFnwoj59AriqkkKWt41yiwGEOLFaYQ>
    <xmx:_fkWa55oPCSoNmYmlf8B8a1ECFAavVQsCelXdaVHLI5wdBVyGZa2rQ>
    <xmx:_fkWayzOYQVU-8C-AkEqWCEx8klglIoozJDIHCaA9talQkRyjrK8tQ>
    <xmx:_fkWa783hGsBz__XZi1ghHZdZXu7v9xKOO3bqPJjr90bXrCo8wO1qw>
    <xmx:_vkWa2FA6Oq5ojtsbImNjdD8EQmi6Y0hB8TC6byCklr6poe0DNHelFOx>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:25:00 -0500 (EST)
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
Subject: [PATCH 4/4] mm: page_alloc: convert a whole block taken by compaction_capture()
Date: Mon,  7 Dec 2026 10:24:39 -0800
Message-ID: <20261207182441.2810512-5-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 325A11A0014
X-Rspamd-Server: rspam03
X-Stat-Signature: ay6wzzi5f473y6csyt6ktc6ut7mrpicz
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796667908-729634
X-HE-Meta: U2FsdGVkX1+SGp2FoGjmobjCzWoDgOXdjyxZPFr8M8NFcay49Mrkrq9doKkzXaEm3q0NChXpsS6itkc/Rp3j7omTFqa+TF4C9EVLwCQmx2L+KBKyjGNtlwa08T/HOd+nEQo15kxYcDcoWZ+6I45EToF/LpGe6/lTnWG+Ds/DLawi8zWUR9LxjDhhRkVJn7SxWYCrJ//nbwybzrnOiD5ZNvPRTgPrJ9hMWf+z0fWKYjfp6namDt44ErllZPi66xAcPT658lC5Y2rdj1GSgl4r8EIhbMntBEnCmlABOIoAB1w+jb6wXOYg7YAwYVOn6QrNJJNKE4T21z51at3ZR5h8vgTAdcH7AszyUDhr86m4wJw9vJlGAD0GDyRm3byuuyK+/vONV+yMP9J6pzeS2uwZbg/l7EX6SvCi9AggDyFkL0fX/WRMcz2yHk00b4odBSKqfHtlTNzLbShgu5OybCYKlHWUn7JklRdfJZ6Z+viDPqnBKrl2Y2Xk5zH9IRC9+lqOMVoPJx66YoOtt0KeO2Nn7bv7YHAovTEsXf5EtR1VoWHmgUqcPRhLQ0kdIr2HNDOOApo8YN7zJTEfySPK6O2yrsmnkjEqV1SgUqlMZHB+iIGSg3/fuvp0oLGGKf/fQznLO5nskiE2WyebvPUGmi+sGwxNz9Nj45RKDKTFDVFEVcyMJHnG/3jWmGwufyL3OxnIlDUKOcr3D7TEv0lR+Vv2JHFmx4txn3vz38IhUo5Yl5F1GaNKQ47dq5RTFg3JwiIqf9nyInlbVDm53uX7tTE6Qfmwd43AeRKcIOi1GmG5dPGFfyLgVAFZNMM4GKXwQ7TdaNbZa+qoSshd/c/WjNXeh/THqyRI1MBojehSsV4cW1ld0tAYnIkDe/meIkwJG9Q2+5SzmOR99yo+mcKAemaMTRRZ5qBn0A+tq6scWsA1HuTaMtrNk2gfLEQU3jWcGYPQuhdVVxfqXkvTNswaMxG
 7M4FtpuP
 V3Er9me1PDxRwPWUvzBXhaCb5Emcjqc03bzuoQAAdbF5N9n2UeVlOsNZrdwmePxEdDgUPYtwTtOM/vtv6SxpaWokW8t+HUbD8KMYTzHoMbZlW7iCcnhmW1RFPl2Dc5u6HstjW08jALKxsOS3M74kB3ha0bCMZipUP7HJEGR4j7Tsig2EDwMm2brnihG1KgTL9lgtz5BCWWAirc45nWPlB2Frpa7a5OTFc/BD8rHC08caHfV5CEaX4eSF6BfFvUAQ3gs+ZWDivailBXoHZ75kQWheVCMC4yFk2nXywCNZvQXmAD/QrB8ehBZBJMEXu/qW6vFZcaCls9Jgba4RADzchzFk1goPR46P81Yzd9Lay7lKVeE0cvbpM41Ubrt2B7LjGhmZzLo1AJlh2cNafnLtNOVQldE2s4hsQci9QpvlID+nZ33ss9WbUeKQDoiVGF7cD3c9otOKiRiYg4A34R72mdx7RUjFur3yr849LjQ21Uaa5bTGztdoYKXPGfVW/mzdwuytzrlyw9W60pc0f0xgMKbnGeUOviX5wHQt/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the freelists give a whole free block to a request of another
migratetype, try_to_claim_block() converts the block to the request's
type.  compaction_capture() hands out such a block without converting
it.

That is harmless while the allocation is freed whole.  A partial free
puts the pages on the old type's freelist.  A THP that captured a whole
unmovable block and is then partially unmapped returns its pages to the
unmovable freelist.  Unmovable allocations fill them next to the THP's
remaining movable pages, and the block can no longer be compacted into a
huge page.

On a full 16G VM with slab churn and defrag_mode, THP faults capture one
to six whole unmovable or reclaimable blocks a minute.  They take 67 to
171 such blocks a minute from the freelists, which convert them.

Convert the block as the freelists do, for any pair of types.
HIGHATOMIC, CMA and isolated blocks are never captured, so they are
never converted.

Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 mm/page_alloc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index bcd984d4ef70..be4f1c07b5c2 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -774,6 +774,14 @@ compaction_capture(struct capture_control *capc, struct page *page,
 		trace_mm_page_alloc_extfrag(page, capc->order, order,
 					    capc->migratetype, migratetype);
 
+	/*
+	 * The freelists convert a whole block they hand to another
+	 * migratetype, see try_to_claim_block(). Do the same, so that
+	 * pages freed from it later go to the right freelist.
+	 */
+	if (order >= pageblock_order && migratetype != capc->migratetype)
+		change_pageblock_range(page, order, capc->migratetype);
+
 	capc->page = page;
 	return true;
 }
-- 
2.54.0



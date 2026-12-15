Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09B56606A32E
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ms7ASrp1
Received: by kanga.kvack.org (Postfix)
	id 04D9A6B05B6; Tue, 15 Dec 2026 05:30:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F410D6B05B7; Tue, 15 Dec 2026 05:30:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7C866B05B8; Tue, 15 Dec 2026 05:30:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C68956B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:30:29 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4F5561A0952
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:29 +0000 (UTC)
X-FDA: 85545848178.10.E6522B7
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	by imf07.hostedemail.com (Postfix) with ESMTP id 6006840007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:27 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Ms7ASrp1;
	spf=pass (imf07.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797330627;
	b=SPEY5aJUzyWVWOgap50TY/OBiHYqv9X+/sz5cpMNo08A6c/Ij2TmnYQhB4E3BWyAxx8p2J
	nv8PJqlesgev3mVvDUpv5+rDLCa0oTGPl6TIszzZRphbECyyuOXdr1F23GW3XMow0AhX1Z
	lEPVI7teMdQj+sTwfhUJYCHc2LBU1DQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797330627;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+POdvgKsQSCwgR87d3RSVe+ApylXPzvJ27VikK1Sz/o=;
	b=NQMxq5tJCOr4WokbGIex4KYv2nSzSvCLReMyrjPkeoEt8C42lB4LtP7xr7+xPnHxRAxDLj
	inJ6zFjDCBMrjOdWbVUte6hztChsVpeUELNpjSYJ8pbTTgt4YjxDyKlaWvISOoXTzu6+Nf
	Y9/tP6O5zxJDCJLXkrJju5CqQ71HKaI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Ms7ASrp1;
	spf=pass (imf07.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=vL23sqZyKVj4gObHrbe4wG7xDtthogvS5D/IJObrPcE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330626; v=1; x=1797935426;
 b=Ms7ASrp1biytbnyVw/y76bScQTEomhNBrmzICtGWNYMAEcTZbU9AGYmGNKxilY9JbO0T1/Q4
 wS9hAPIgYs0TIcuAvrJ6Y5nZ9D1X0+bhs6szCmvcgqWJl8wvx6h53lgSpEfC/MzPLv75Jen8xSo
 czK3OMFiUuoJy+TwiOjaOYas=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id bcef110fc7e4eff5;
	Tue, 15 Dec 2026 10:30:23 +0000
X-Mizu-Trace-ID: bcef110fc7e4eff5
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: ziy@nvidia.com,
	david@kernel.org
Cc: hughd@google.com,
	kas@kernel.org,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	oleg@redhat.com,
	songliubraving@fb.com,
	hannes@cmpxchg.org
Subject: [RFC PATCH 2/2] mm/khugepaged: fix loss of mlock in try_collapse_pte_mapped_thp()
Date: Tue, 15 Dec 2026 18:29:55 +0800
Message-ID: <20261215102955.60951-3-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261215102955.60951-1-lance.yang@linux.dev>
References: <20261215102955.60951-1-lance.yang@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6006840007
X-Rspam-User:
X-Stat-Signature: 7ta4htcy3imn4d71ccrn7rbtjxpe1yrb
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797330627-549135
X-HE-Meta: U2FsdGVkX1/d3PvDmYQq+onXLhRMft9d5+5h0Pr2XpNPB1JBnqEKct7i/fp/vMauq+9jANrbLXiabgFRHuN+HlRQ3m2C/5WDTwcMS8UUgIUMp5s8BFxq2kdw5nFBfIo82u6pWz+EQ2sDQJhsKmpI71LmBG+Q+SGnr4wZQzVZMlAATEagvSqvjDjKSTrGBGNRzGjExaD0BxG+1m+hY0r9fd9DtKc6xW9yFIOgyOIwYw8OMkcN3y8gaSvwV9ANnA2iDgt1xdGDBl8ySNTTjG87OrahOUgJphgR9f6NvGPWhsHFVvDCxoB8XaHlqflPEGKWZtYSviRt1wwp4B5V/N24u64Db1C1PWrHzq5Ao2ZF/+wR0usLJFiRFrw7UjRLs3ZCg14Yy+wHa1+ZlY1JdhIp3UdvLlx5ELEOlaErTiKnEQUiMt4j4TH/rz/2QS1fMJnfT1OifRKjS5JsXEbIV/ePUTxgqh3+amVE935KsLnrOs95xBk014zBDwYDScPhV3q5e1Wum7AZUFwCltNuEafyaOHyeHXg1BfVyyYP9d1b7Ri1fmWsVB10bjy46Eep/y2VZIz1lEucadvQUzSyOhjia4lAjl+jIsyrNGmOpfNpAXFEDo/XjhIGx7W0AAkpnAPnKZB/Ktnuzxc0rpDc7BKeNxn60+G3WSR6AgJRXKg+HsbFQFqyUm/+J/Ci1WZM6DwJgbTJYdhEER66JKWLr04x3mNmlwQJRW3+Kpo0CCefvoV39i6PzUUdVj3ZR/pavR15qRjxlMvGsqWzqH8HANi4oylfGjhvfmVMmIIkwBPzh4LxzMblj8pEpAhyLKrnFEfvo3v4ahBhX6tK4y80GkqIbQuzYRZ3GZrqF0SW+mBgGhsoUDi7m9TPUirXEFwUEl8TsFBcnSjw5LjtfV9AaMl3AJbLew9zY43p+Qfl6Td1KPCmkRoE1KBlBbbBohXU1VHmAQJG3VAqKg3HZdtqHTL
 kgteqhbK
 hma1iKfwO4rQR/CyhA/JVHl/YCgh6JmTrn3zlGoVovV7k/ZOrD8cwRnugfdkrdT2YCLm61DfRtr9FIcR3iT5xudcSTVtJpeArOKUGojweLRFGXlNrZy19f3578+hOsblsvSlvVdDL/RAzXZJc7kRHXJEgXK6b3F48M2aQKDCqgvwHyxuKLIj3lpiOpk1bMHVEhYFu+67pFBcqzkdSvmhq476Z3kLCOwZD7EhwQtOks2nVznQFhcDWj4NRioQUiFokSLMkxrGRPTmfmNml9hz45mayf1pzTRJLyXJ8Yvat06iHhVycln0F0IX2FQdbTnVg/yn1zTxmVtRAS9P+l0FYlCx4NpzSSJX+DCg5kOVGbLVoTcltzk4T8+Du5SYpPszLYL8Bu5MVUHhtXl9MI3Tl5v9v49/fWID60zVA087S8KhnO9Yj4BUEJDFqzrobun6TruoQrdIGlsRi3+jI2XtOqykEefhOwQoWktCMa5L7b8ArFaU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the page cache already contains a PMD-sized folio,
try_collapse_pte_mapped_thp() clears the PTEs mapping it before retracting
the PTE page table.

With install_pmd == false (khugepaged and uprobe removal), we don't install
a PMD and leave the range unmapped until the next fault. Even with
install_pmd == true (MADV_COLLAPSE), we can still fail after clearing some
or all PTEs, for example on a concurrent PTE change or in set_huge_pmd().
If those PTEs were in an mlocked VMA, dropping them can leave the folio
unmlocked so memory reclaim can evict or swap it out.

Let's abort during the initial PTE walk as soon as we see a present PTE
in an mlocked VMA, before clearing any PTEs. An empty PTE page table
can still be collapsed to a PMD.

Fixes: 27e1f8273113 ("khugepaged: enable collapse pmd for pte-mapped THP")
Signed-off-by: Lance Yang <lance.yang@linux.dev>
---
 mm/khugepaged.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 278ae2ce2b5a..1e82e1a376d4 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1929,6 +1929,13 @@ static enum scan_result try_collapse_pte_mapped_thp(struct mm_struct *mm, unsign
 			goto abort;
 		}
 
+		/*
+		 * Don't clear present PTEs in an mlocked VMA: we might not
+		 * install a PMD (or fail to do so), losing mlock protection.
+		 */
+		if (vma_test_any_mask(vma, VMA_LOCKED_MASK))
+			goto abort;
+
 		page = vm_normal_page(vma, addr, ptent);
 		if (WARN_ON_ONCE(page && is_zone_device_page(page)))
 			page = NULL;
-- 
2.49.0



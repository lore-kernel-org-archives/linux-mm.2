Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D71D606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=blsysGHn
Received: by kanga.kvack.org (Postfix)
	id B1A246B05C7; Mon, 14 Dec 2026 11:42:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF2206B05C8; Mon, 14 Dec 2026 11:42:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E0046B05C9; Mon, 14 Dec 2026 11:42:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7A5136B05C7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:51 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 13FAF1A0896
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:51 +0000 (UTC)
X-FDA: 85543157742.10.54FBE47
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id 6B0DA100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:49 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=blsysGHn;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf14.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266569;
	b=SPjcFLuQH7lSR2PyB53A0QGfF1OOTBjdz4CKUgmoOPa2r3pdYZRtxPwrWyuQ2MuIeBH6FL
	/zr47STaWG1M+EjTpEjbNI7J/qIaV+LtW4lA84kzFdvE+JHKuCDmwB/nHHc6xE29N+Kl+n
	i2ZPlWgWRd7RcWpC2Kjo0om4NO/7mVQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266569;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p4hI9ITDnSWdYctlJTNURO8mgtHYy68kWmoZjQ59Djo=;
	b=yiTqzJtsCb8Mz1arezov7Qag7VlapsZ9ISp7Iv02k74ZYYu92pzweBGacztgkPMJXPl3BC
	qcnNCkQE8j6R58/mEx9Vw5uavBHE4M6FHtKZB/VAY4zxD4rD901XicEItwEaheIxGc3Ksg
	VwXeh4E11ABpq+2p0d7pGFPWZWM9m6U=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=blsysGHn;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf14.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C1FCE1476;
	Mon, 14 Dec 2026 08:42:45 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0F5113F628;
	Mon, 14 Dec 2026 08:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266568; bh=i2cltmateJWSW0NaoNqPzlOOtq3O8T/JzYtR8BfXnDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=blsysGHnP8vJrz0PSXqcC1t6RUQxeoohdnTMVypprb26Vy2hAaZMHydXhzag36FGE
	 g6mOWIR+2UuzniR2zSaGHBzl5JptmW0ZXtsQnN0FHdY9yPvH0DmpbWwyB4Nf8xEB/J
	 MFzzZrzfFf5YXGWxMT2G6bZE3r8ZjQXYo8Q0bcTw=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org
Subject: [PATCH v1 13/14] mm: Document the TLB invalidation requirement for set_ptes()
Date: Mon, 14 Dec 2026 16:41:53 +0000
Message-ID: <20261214164156.176202-14-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pn3hbxg1ej1y5e67omz4p9bqbbjfmw6b
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6B0DA100012
X-HE-Tag: 1797266569-5549
X-HE-Meta: U2FsdGVkX18+P/N2L+hohjo8Jffumvkn/lVq00ceICq9tEe2ImzdVGqLmHnlZSEYvelOZciecBrWSggCZMbi7toupP7W1MNeupwS0Aazfosk7I9zHobI/zAgNhQshpIhkIuGsFKZKQR67F0EE2Rjoorg+ghV2Wlx03HjfYpHpxHGLQOk8tOIcAvw8ZAL6/lw/n4w7ARpalGu6WOPu2XQx+pVcJ2FB08TytU57Q5e78hX8cUDlCqkcmGX+iFNZnCO7rpphjqul4vAv0QLkRIVrt2l40z4Nkz7c91F4ZJaw3qBJOfovJ3PNPrFhlA47GFiszQzpOP5/XjkfbXNZtVRJUIltksB4YqfhfkPZiONsUMnM764abRTOrL4D5v/dnw4YbkfqtDYItUauMqVKiWhMfxC+L0dVacTncwkpBC9+WmVl2lciVa5MI27x0EFLgl8b3vtVDcillzhnSfqfO6NEY2YaLqVlrxRaa+MKBmeBjbW9SF17lOvfmoOYx29XbhNYIJJ17Y4HyyJadjTDxDjV5/2HzwXsD4dMXHzQxCvFi+Ts2OHM6IQcYY4eV0encKiuXUGkLVmNPCdAAE0tuGvyb5HFMTi6AxnMOBk+cQ6AGDFzHASKh2jtVClmT8bA0AFqYCovGd5pwE96Yj0u2X/2mioojHxQPstJR3+23orcHJm2m0N+hXHPwrx/J2d21nCJLlP7xEAtV0HSSGta8Q2/g2JZiNoTxNDqbl7PRgAfTJTL5razO2l4zq6y6g85MvzI+q0Vi5LM7lWYu9yMzoUdfnwCGP7nBITmRXKnGRYmg5wqb27vGvDBlKX4z2CSpmSXNRf2gPNRc6b8kaosFjQMlsKwLuMRFI19wyLSD89QtBTVsDq1wk2HwHVfwY3JqXuAzKkSOGyE0KsTCr86vcyqECWEgM9wAIN12gQktkfQBmt1bIVwFvWQZ7ypKi/bcKBdIC9FDnw60sb7ZfRaZq
 KlwFRtKp
 Ua2VOtVH+yRsgwp0cwpJtWEH3ndYlQ0+5WUflCcYF3wQxWumHixh6QWbG2MUrqh8aeNJnQl2JBQm0uWGknnZAAuxGAnQ0Z69bfTQyHmQfbHc9Z23cBREIL0CRi5pgJutpovgwBA3HP/4GzEhg5p87pqGW1AVaI1HHSCw3Zze2EaVNHSQt6nBDOcahfMztGSQqRxkRisH/hEVCTgvaHBcoOUeLK4jPoLSWuz7GbJYycIyIFmW22WF8tVceTps0ZYsBHnKOZjAYSnFcOsP0fcs/Yj4EpyYBblKw3eyzy62k3gOKCD+af9FvjwDPw4TieRLrXha42Jlos9nNjPX89xMzh3tjq/5ipCAq8WhNUTbYu+4/d8ZC4Ka8Ajx2bNRafa2+WBlQ0Bo8XGNweysClrRuAWnGwg3oc5WLL+yZcrXxtn3oQMwmRnBvzpl1wN0l7NxLDLcTaMNJWRfVdS+OxyuIclMTL8BLS/XRlZ2L8sVJw+MemziYuZ+Qotdpq5hsadqzEBnuemeT/AQq9RM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Non-present entries can still have cached translations. Document the
caller's responsibility to complete the required TLB invalidation before
installing a replacement on architectures that require
break-before-make.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/mm/contpte.c | 5 ++---
 include/linux/pgtable.h | 4 +++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/mm/contpte.c b/arch/arm64/mm/contpte.c
index fc5ee8c0dd04..bf31c5a03b85 100644
--- a/arch/arm64/mm/contpte.c
+++ b/arch/arm64/mm/contpte.c
@@ -453,9 +453,8 @@ void contpte_set_ptes(struct mm_struct *mm, unsigned long addr,
 	pgprot_t prot;
 
 	/*
-	 * The set_ptes() spec guarantees that when nr > 1, the initial state of
-	 * all ptes is not-present. Therefore we never need to unfold or
-	 * otherwise invalidate a range before we set the new ptes.
+	 * The destination PTEs must be non-present. The caller handles any
+	 * TLB invalidation required before installing the new layout.
 	 *
 	 * For present-invalid PTEs, preserve PTE_CONT for whole blocks so later
 	 * updates can invalidate any stale contiguous TLB entries. Create new
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 231567806650..7193790f4362 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -450,7 +450,9 @@ static inline pte_t pte_advance_pfn(pte_t pte, unsigned long nr)
  *
  * When nr==1, initial state of pte may be present or not present, and new state
  * may be present or not present. When nr>1, initial state of all ptes must be
- * not present, and new state must be present.
+ * not present, and new state must be present. On architectures that require
+ * break-before-make, the caller must ensure that any TLB invalidation required
+ * for the replacement has completed before calling set_ptes().
  *
  * May be overridden by the architecture, or the architecture can define
  * set_pte() and PFN_PTE_SHIFT.
-- 
2.43.0



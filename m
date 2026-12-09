Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D502E606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kC9M1VxM
Received: by kanga.kvack.org (Postfix)
	id B53D26B05BC; Wed,  9 Dec 2026 13:33:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2B0C6B05BD; Wed,  9 Dec 2026 13:33:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F2276B05BE; Wed,  9 Dec 2026 13:33:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7FE786B05BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:08 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D26A3A04EA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:07 +0000 (UTC)
X-FDA: 85525291614.20.56437A4
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf11.hostedemail.com (Postfix) with ESMTP id 01D904001F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:05 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=kC9M1VxM;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf11.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841186;
	b=nHtGuBrmASHm9oLpQhyAyKKPUrZS+haBc/ckwcsfFYGDws2bAczdwFtQ6b01Wic7JiO6w6
	bsvCRyXnE/Agwsv08wd/Z5V6zm5pZIN9X0XApyY2OM+3Ii7okNhi+Ff1TePiz27NDeAZvu
	h0QPjlIPrPZTJi/Bx0ug+KVyWmSQp6g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841186;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LXUmz3FzUBiR/ChxiShPO0Lbj4Xw1y2rfX+0C84jwQs=;
	b=ddtSHtB72OkM6BkaX2bD9AfCZ1oUjAWLyKRhPhbPbck+6EU2BIruH4hYb1rFs5PxdieTIG
	iASznlljo9ojD3/z4BfvgTmd9rGFOPAXDVnfZD12/BSr4SeabgWNILt5KQhXTHkonP0AjB
	+OJcAXaWDIUf7HSICg0DBzhe0cUyNaU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=kC9M1VxM;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf11.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=LXUmz3FzUBiR/ChxiShPO0Lbj4Xw1y2rfX+0C84jwQs=; b=kC9M1VxM3xtkKKv6oMOxJNbd3h
	5eMcv2bdhr4458WFbLPCCNxMmis6TvvZXLBn7DBCfKrRiXCKROaS1R7l5NdZ+5NiQfg+i+Kp0gJb6
	njnOtXJUr1Qq26JRPxjuzioiLivEVcFLtao+IvZ8adX2/tNWZlEShazhLIKJf/duTvzSrCXyrHNyu
	8drpkBXAz+XPhkzTNROmpmbqOTUV16K5Dg6tA04AIt9rZGT3iUAZjWxiLqI9vpzueV6rABlnuRuab
	kSKmp5nIjggoPxEebYkrrC8uAVoztlT632VoNVhXGm/+jYP8663g5YcnSxR8JjbyxwVVB8GCuC5Cz
	qdH0SjPg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTN-0000000CyKA-1Ohv;
	Wed, 09 Dec 2026 18:33:01 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Hirotaka Yamagata <hiro@pisnp.net>
Cc: ljs@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-api@vger.kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	arnd@arndb.de,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	cgroups@vger.kernel.org,
	jstultz@google.com,
	minchan@kernel.org,
	raging@google.com,
	ishitatsuyuki@google.com,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [RFC PATCH 3/5] docs/proc: say what MADV_UNFREE does to LazyFree in smaps
Date: Wed,  9 Dec 2026 13:32:26 -0500
Message-ID: <20261209183228.1312235-4-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: obqj9dtigkieumhmn46gq3z9mtk8bf88
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 01D904001F
X-HE-Tag: 1796841185-873377
X-HE-Meta: U2FsdGVkX192wLC9alkhPkTXJ5eMl8NaNfW4B6PAZT8O2tWKhrjyhT728BT8efxAgexs6RHx7hz8nhKKE4DSWw2kLsppDcLNXm7HISv21XTQ7+n2gVetUm7tAvHhQwwa2WBS0zCq6uh2sTlAiz+Qjs7ORgBEwKKdyd+9on3uXf45wHRw8YN2se7dTomOwK5DkkD3qa+IC1k3wlG14YBYy1JM4y1+gUzXNNp56GNw0UVEt7DwuoHQVShz2yb6bYxUQgyFVcX+odNygnEfqJmGxQWwY3pZ3QdXzJp+/t/H9k+jtaO3D+3BYNGe/YV7PE1XMEQ2asum6yo0dIS5ZZhg7UDDHpuPxfQWfmHpbct8yFkH4+b16eRRoK2nWg3MA0wdzHk780r1EWIysOdO0gO1vLD7zFCu4m8KDIuxInHdvGsv3hYGIRKI5sYI/PPyApZOl3VkICfKNZ8rDuo0TxbzksqCqX9YnIjvJyb8x2ikks/rCxNbZH6PuQ2hjqnDE9ST56kl13amRu+JlFTe8dbF78YsW+Sob3aPELaLIiL0tG/1Cf41hk1KrV+m7uVkDiqKYdbAbiqOozpPr8QPf7yAVytsaIHxuM20AEoIMlSBW/vZJYWfBwXSjMyV+oiSENlZW24ClQEEmAa+VlGoMAehjjjrN8t0LDynLMi/9fddIHz5+uZSL77l1KXgq8JwwXrakOVLhiq7sbyjnmnQIcX1VJ3QCnxETW908+gqf+CEU6TiHz3OdJ54LlJge1az8XFma6OGbPECmmUAT+F3N7/Eu54ApkM2/7xMOMLiC9pRP9z3VDPpKLBlIGSQhSE2pXPUHp7mIMvKFF95FZBvUcOTrjEGP4D1nVSWHZ1YwKHkkAuY6px0oUgs1dDEBS20ViI9yKfN1nVlbnjjKIrYGqI5d1+he7WhWTSRxnJumUb0C6s13Lce3BfEQd9KxnpSykZ4lJTdZf71PJxtqfbPzpv
 S0oCcKi3
 vd66KDDpvUPAnDIANPl3VbGWOGTEVIa1//vZLQTyirEjL4HQLolRaM5qpsmCo05hvk5Y5YczTAzVMi2LrY6tE7ift6AftgAuFbnpxDa8rMpBoYKsUpT5NG9RXClKiwXpjIPT8G/f3tT+ogBhX+klFkpPzbLvGw/t6Vfcs8XyBqydzUUmtNmQ3g1RPLaR6Or5J3ddN7+kGcnINmD3xCPYaD44dvP+/xsN7cP919SZin85zKiHWq/l6Ezjgus/sFcQFkgzBSAOAiBX3A6vGiUE9Nmf7I1Qdeil6dNTy3ciPgUPDsHYjZJICV18aLmBqKNN00yVB6dWjHNG41zIgHtGAEhmXfGGd4gtITsYQ2DY366Q3W94Qg7rzYsg01hYgWFQd0XoubtgV0RU93Es9CJH7hspNEm0ce/P5DQcGkAtI3UbzZgri7mWezcQV2Nzc8l6fD3FCOg4xTKv9nu1cq8RcaE0/wKwIMA6vbf1mLmikOxBZ9gy8bEYoIiGdXKhRj5RoAgI1Al6upDA5TeIXVa4kkQtOLRRSScEVyBc0gHW5h0STmt1MCtcjqrRJqCNd98llYvpw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Memory taken back with MADV_UNFREE is no longer counted in LazyFree, the
same as memory that was written to again.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 Documentation/filesystems/proc.rst | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index 8696359b06498..b2857f88a7e40 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -537,7 +537,9 @@ are not included, only actual KSM pages.
 
 "LazyFree" shows the amount of memory which is marked by madvise(MADV_FREE).
 The memory isn't freed immediately with madvise(). It's freed in memory
-pressure if the memory is clean. Please note that the printed value might
+pressure if the memory is clean. Memory that was written to again, or taken
+back with madvise(MADV_UNFREE), is no longer counted: it will not be freed.
+Please note that the printed value might
 be lower than the real value due to optimizations used in the current
 implementation. If this is not desirable please file a bug report.
 
-- 
2.47.3



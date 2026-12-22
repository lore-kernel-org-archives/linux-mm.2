Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F014606A6AD
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=R/0M624r
Received: by kanga.kvack.org (Postfix)
	id 745956B05B3; Tue, 22 Dec 2026 11:11:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F2986B05B4; Tue, 22 Dec 2026 11:11:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62F686B05B5; Tue, 22 Dec 2026 11:11:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 453956B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:11:16 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A618E1C5652
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:14 +0000 (UTC)
X-FDA: 85572108468.11.E549F56
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id BC83880019
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:12 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="R/0M624r";
	spf=pass (imf02.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797955873;
	b=02caMIymlhsh35IGwg1ltlsx/ChP+RFMjk+keZ4ar5pHCFtk9u42RKA4oBP/LPrd/qB/6t
	sQdBpIP/QySt2jBtOMxKrGrLgEsbzOM2menWsUQ2bdxzXSxVlN/VFIWgW0o6LcL8Wt3kUn
	Hw1nKYEfuCIlVMau6zCs2IO0oUMnfwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797955873;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NDGR9yYBLQlKqo4mV9eGQbTALkprmCaB64dCEpyaEck=;
	b=NkqPMNE2F5W6gbOas7uBpUi4l1y9QMB6bdut6orfYovJRfcJvUveJenN9X+Hn0+RW0SfKe
	HErr4Hpqx8govDbQpr63NY2TCV89UF3hMBo0+Nc/2GWuticupRc6AFHwq4HbdxVmcxSYQk
	GOjK2/p+P9Mcc9BFsPRXUxMu/YfNqUw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="R/0M624r";
	spf=pass (imf02.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 91632152B;
	Tue, 22 Dec 2026 08:11:09 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F3EF93F628;
	Tue, 22 Dec 2026 08:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955872; bh=8hUQwmMdLUIrbnrHKWP5pBPMNeyuTaQGc3cNxK//B/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=R/0M624rwbmsZl0Wq22BposH6AnOdpHAKCUw0cABUZJP3A4zgl+qHYu1zyuiNbkXk
	 0EWfvd1zQIGObRJ70sh507QWApMOyCRHENfSukfZOJQj3h0UXqHCkeRcC010/UcnE5
	 oMGRAtCRm5nrhK+pKdeNxrCokSQMiGsV547OLqHc=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/5] mm: kmemleak: hold scan_mutex while freeing the kmemleak objects
Date: Tue, 22 Dec 2026 16:10:54 +0000
Message-ID: <20261222161059.2390225-4-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222161059.2390225-1-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BC83880019
X-Rspam-User:
X-Stat-Signature: akmgrccitn7ckfers4391hqaqbryix66
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797955872-256632
X-HE-Meta: U2FsdGVkX18wo6HFbknTKqI1QF/BL5qM7UucxgWssTmxPDLgLyzHPS8DWZMTZ1IMjc16+ygnpDEe9V297aAcitB1w4FU7ly1nqhbbOTCTvWh8SvNPBljkDDk1I4oAUR4RBXviThk6lJp4Uu5Z4VTuFGo2BC8kYoOCTW/3mtDeVAUZiexzGhHUgsL48mfD3R+WmrLJta8ap/RSpGyzF1U/shYEDeSXvNVJqdKgVq1Gw9f0fCMq7MCvvrKh6WPyttsYgcxfFc/AQhs3Xg/1iSBJiFZlueGTisijdZjlbVM7AGgJqpz0JFH86ZAO5rBuODINEAtlnPfQXqiB9hvT6a6roj6P/Jegh7N8nLDzTRcBg1kYMMld/8KHHv/WnZYGyTjryboXqkxOQhaj88AYvX4npXMpd+8jd1HXJSAH3PQmFk9m+RhRGomQVM0M0oZ4d/Zsz3o5Iufk5DHt/HMXf5ZvCrVgjEezAdca95ZWCMoFZZ5W7Y7avDmZT0A1SXdRmVeZCFq8cX8Wzp3LJehyguGciKiV9SALgUqlyKcQqw69eGPwutyHRSHZ1W592NY7SL1SWVNKBrq7EiVY8Ia8n3mCITPIAXaE3cSwCuatNEklSPKnTFuA8ZlbDdGXoWb75qvxaCruw+zdGshSADMHzRLxD26B6WaC433a+NuWP9kUxnh6ogEdJ7fJdKxVBGgIi4HD5hNnujaGDMMncsVQk3JZDs8dnu9sP7E5h2UspL7HuY0U6MGAvwUUjIkhzy01pL6E0KzZXOner5fXgrsTprgieJnAzZC/ZvgLGB7kMDxEoRLx2DzizfUgcVKEGYiDm+rVPGUaEwgXuzt1NXiB00b7cogHfRcsx3UMp94QGuFzDZ7OEd+gtnr54PeTMbUqjaTfwLVbTlrhZpcL+EJ623EMvRGT/tqO/Sq8D+QTg6taZvPZXcz9D9Igv3oChHGzVP/SigwqO4T1e/rqCzVala
 kj3fNlyK
 umbZcocX9pZfasubeOXUq6MSckmOQ0ohe0LHdbMC100/0KC3tIAEdMExYHxrlujoirTraFm0uSAVLQLGRPTDePstMFRfzqOwCFkih8h+5FdWlCHw619iWAMTqQ5H66q2avigPuZ16UkdSOZewLJSOisWv/5nbEBsdOpn0pwWZuyf570xKHqpczcaOJMWI9FTmqDx/2XW8Hq0iVndQW0PFO8pNX2cfFLu7dCvrotasWUwq+qSodKhWE3BNLQmDmxc+oSCiO+IcYNTFov/5feU8kz2zGLPL7X2WPkqv2QYlId/DAD3fBoghiKM6Y3Omdxtm6cLMV6fvuLEBzHxUVuxQjFIuhr5VIjW0tEZqcq3Hr2nBGNlzz1gKqYzmB1958XwXHr3iQ0A6s4+awl7ZESkicFboJWWo+mNBhBFNjQJlavfxfxU0bPFNCCIcJcm+toBPtBwPg5//uzbyfGceeJE1+uCOYl7Emaevo0sqf6vqWQ90jbZ+34Akp9GcFTxj0T7aQDxoUwMcaLzIjs5excpZP1v8rp0ToOWJesUXPHgHn4J21AmCGQuW+1orACCIZbBL52fG56H+2qtGxIlc0Lffc246rX4k7CRsY216y6Rfyg8YShEGOZtn7mM3uQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Weilin Tong <tongweilin@linux.alibaba.com>

If kmemleak is disabled before kmemleak_init() initialises object_cache,
put_object() frees the objects directly rather than via call_rcu() and
mem_pool_free() reuses object->object_list. A /sys/kernel/debug/kmemleak
reader walking object_list while kmemleak_do_cleanup() frees the objects
can end up following mem_pool_free_list.

Keep scan_mutex, also taken by the readers, held until the objects have
been freed.

Fixes: c5665868183f ("mm: kmemleak: use the memory pool for early allocations")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d77f60bf-0c5d-45b7-9d6d-ed6028762c74
Link: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com
Signed-off-by: Weilin Tong <tongweilin@linux.alibaba.com>
[catalin.marinas@arm.com: rewrote the commit log and the comment]
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 14bdc35b0cd9..62fb469ac941 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -2614,12 +2614,13 @@ static void kmemleak_do_cleanup(struct work_struct *work)
 	 * function.
 	 */
 	WRITE_ONCE(kmemleak_free_enabled, 0);
-	mutex_unlock(&scan_mutex);
 
+	/* scan_mutex prevents the report readers from walking the freed objects */
 	if (!kmemleak_found_leaks)
 		__kmemleak_do_cleanup();
 	else
 		pr_info("Kmemleak disabled without freeing internal data. Reclaim the memory with \"echo clear > /sys/kernel/debug/kmemleak\".\n");
+	mutex_unlock(&scan_mutex);
 }
 
 static DECLARE_WORK(cleanup_work, kmemleak_do_cleanup);


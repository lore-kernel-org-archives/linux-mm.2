Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2F27606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qHO61Mwy
Received: by kanga.kvack.org (Postfix)
	id 8928D6B05B9; Wed,  2 Dec 2026 20:22:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81C386B05BA; Wed,  2 Dec 2026 20:22:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BC766B05BC; Wed,  2 Dec 2026 20:22:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4BAEC6B05B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:41 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C53FDA80A4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:40 +0000 (UTC)
X-FDA: 85500922080.26.129CFC9
Received: from mta1.migadu.com (out-224.mta1.migadu.com [95.215.58.224])
	by imf10.hostedemail.com (Postfix) with ESMTP id CF2A5C000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:38 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qHO61Mwy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.224 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260959;
	b=5EOvPSZ5wnsL06UG9vyIxtgQiuCr3lXyWU9xNREGmeD/Shq1RMhM0+XpQPD7cPvLhofd82
	dpAbf6TMbP4zK+10kn3/KKqZR2t+OXLFsMgT4PyMpVI4HGbr7e/hjNO+j5R0xVCUWnoxk8
	e01euWIoFjPYHBI7D0UacCMwIikJpQY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260959;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gmIaBR0td/EhuNIeJKPg1iHEmgYZ11GhzCA8oIi1lJo=;
	b=Gi9RExheR0p904r5jhADuNyh4SxTCLMbNdsUy4RGaz4dS/9dx3ZY3nWwfcP6aDdBXgQLDI
	/wQH+amotUN78scNhUyO90tKJLqN057Sq3jwzC7frZhKdSYB1ZJPGeZn1VRqY5ZHe+nHrJ
	CzyMa/Y2W64u/xHlS7XtYfXYN842r/4=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qHO61Mwy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.224 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TFzeMqjTskDEqZGtAkbPZoVbIKNQHAYmIB13X0q+FqI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260957; v=1; x=1796865757;
 b=qHO61Mwyh0Rj1soY9EwS8u17TAB5yQ4Yq2M8H6etMf96dOymCQ9BHJ70Kvxi/GJTDiiuKAC2
 Iw3I6WHce7rAjzzts5x5WDqBLrLnSROSfD0dSqQCmZcONEqXvrx3FzXCfsiz9GYE/7ZjiaLG6/I
 C+y5Yospm1fnPcJ5cyj/3Ry8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 31bd011d7c14917c;
	Thu, 03 Dec 2026 01:22:37 +0000
X-Mizu-Trace-ID: 31bd011d7c14917c
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Thu, 03 Dec 2026 09:22:15 +0800
Subject: [PATCH 4/8] mm/vmalloc: simplify is_vn_id_valid predicate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vmalloc_cleanup_1-v1-4-6ebde19040f4@linux.dev>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Stat-Signature: 1wcmtuc77skwxs1nfd7q6txe38po3eiz
X-Rspamd-Queue-Id: CF2A5C000D
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796260958-798056
X-HE-Meta: U2FsdGVkX180e8BUymXEB1vEC8N1XJMLRBun92vyQkDEbOFPvDjGkCKadjlpWwAxyZobEwy/nGTlJZphQBp0Q+m+TtMh18QKWtGgjAKovfw2wa3PH1cXqtCkYUFkSnm25RvBgjMt+gp+R3pYx1hO6iS1xzYrpJYPCyFhFEnCfT/7HT4gCOszpMYmPLLGciUzVSeFD1cil5w7/b7MFMJHnOMt9XiVkwkYjYWuNFqpNQ3WHTrRuM0NsybjNcCplUfG60ZbntbX11jyKsic9SexfTAJ18eux5neES8YeaBAerWU9X285TUnqrmn4PqOOnT6bXQJ5qu/jXXE+IpzpRtyXhBGZGri9CuT0IYPYdUk0bzbpwhdeSaJ/OYM2jJiAFsYn2vRtk+Si3UwDpq5vnvI3f+G/f3okPUPP7seoUkoB7a1KnCPb/Ph2ZxGmUoIwxGyVzm9ZVqcVAjXI1m+ofdCIQFbSrrH6TjlSoVuEL3Vz5UaIl9+gL27IZR744o+roM3v4MCOhwmqQw58IMyGQtMrPqqTaaICQ0gc1FZFipxY6WGW14Iy63/fG5bSn3QCql1oN6F1XUzc/1bNp1gv3lHfDupTHet3HSh3AefbZrgkV4oxPtRAbRNSrKwmVgBIr/Q+kSeMc4FomloCeZ3ZLoxa6QQxGJHetFm+xixqXwkKuVdBEl1mcPb4n2V6vlbR2Bwtyg1nVchfs1h/Ykxr+KrN/qsycxXdPAbh8IiAfOH4hOWGFIXWVpK1rAl1FdJ2FhaopGil+WZYSGcjrVveY1LthFK/LpqD1cTehClQ2YgVVnujKmGrJM+T3Le3BhDsNqPY4KG1GTf0HrTfLh81cPWAHBE2jG+N7/5RLGT8RcG9VQtNAWknVkKeP5uKNuvl0BLm2vl+2eCApFivDWUolh2PAxoQeEsKJoyKEMkPMDpepY2YA2dH3SSMPDLOWc9ZFhqpq8g4Z/dpapiVR8R9DS
 UUzFVDxo
 SfyCHq+oROK10a6kajJr9NLu4dU1Aeg0g7SLOVPrhI+99Ad+P+FlUV0ids00ojUboosYmeLyrClJzhvjXCaLLWajxRQTLBbTROihEcmSCOqJtAgWyZLuq4jI7ZRbNMTfBGSkAsqjX/32VmN5JY7EsxYDIn29mGy5YWCTz62IJ36H10I1pWpGMIRGg5Az6q2hNB7WgdsRezlQ7oHAgcjU2awg2pV7bnFqY1DEQR59w+wXN4d/SRF5t+RMWgfll5ek8HCqU2U1C75GD/hmOdE7+aS90lCgx3AA5kt+iiGe8HuykD3HR2rk/eIBh/fLVGC5SZaE9dnymbscNPkE+u3XyLgf59BZYitgBTa3ZfijIq0MamY8bidYeXtxeov88ltNErGt56bX43JlDMv+g1iIOJqakE3RCv38K9/XMooYz57lHRRZbqxBjgAdPgzEqY3+7r6MKzoxBj1bda+6qEOanYx9eGBMMgveiF+eYvNEbhfpqiXmVPsrrP44Vdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Collapse the if/return pattern into a direct boolean expression.
No functional change.

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index ed4c4f7054c3..d076ef22b84a 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -1100,10 +1100,7 @@ decode_vn_id(unsigned int val)
 static bool
 is_vn_id_valid(unsigned int node_id)
 {
-	if (node_id < nr_vmap_nodes)
-		return true;
-
-	return false;
+	return node_id < nr_vmap_nodes;
 }
 
 static __always_inline unsigned long

-- 
2.25.1



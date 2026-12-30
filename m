Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07BD2606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 07:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lEEiV02T
Received: by kanga.kvack.org (Postfix)
	id 1E8E76B05B1; Wed, 30 Dec 2026 02:40:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A1BB6B05B2; Wed, 30 Dec 2026 02:40:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B0326B05B3; Wed, 30 Dec 2026 02:40:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E51C56B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:40:27 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6F4A21A0AE7
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:40:27 +0000 (UTC)
X-FDA: 85599851694.04.5337C95
Received: from out-191.mta1.migadu.com (out-191.mta1.migadu.com [95.215.58.191])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2BB442000F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:40:23 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lEEiV02T;
	spf=pass (imf13.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.191 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798616425;
	b=uTO0ciRG6TMRWGEiX2hgJ10zcwFapYl21jOgcs2E6U+sr0ZP4FwwEovltUUA5CgLimr81T
	VaSoM5qR+NHqLDnjIH5Ngq0EnQPs3WWthI1I0Q9IIyDDxIDAUCmVRddAZ1iSl8R4SJy5oA
	WNO+bHffLAeW/zcBThniEpyW8wk3fPQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798616425;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=zyL6xXEomc1LpdGLZ4c6ohbfQo1gbvNceDiAreSGyJA=;
	b=BL/qx5DpnxXszp24zOTd28ELJkRCK0lcDDCTbrM6+Hvqsy+zf/l4UkHRepVNsCwxTqwzSV
	tTHgWWzU3Z4I/vf+F4f8QFsD8kKzxOuvIXmYShCh2Wmhr5vn7Dn7cRjGmnUVIez1/NwiYs
	9NzzHWGhh3EeLMoJMdscHCGvBgGkynM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lEEiV02T;
	spf=pass (imf13.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.191 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=/37IHKL/TvSMtu1agVDbY4e9Ukq0D/P8hhTQqcjDcgk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798616422; v=1; x=1799221222;
 b=lEEiV02TPTCQH3Evt5ue+QSik46vIVKrT5qQWb9S3kdMhAYlL4R5gAJZB239bc5IX0+o6ty0
 TEjaCVTNLc45CTsIUBlhGhnxNlCHEebWWQcDs73VDSbgjwh7hQPPsTG8Ycp253hlsblE1LWGMmZ
 tERKr601vhcTMZq8/Jl2ACUQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 257954a73da9230e;
	Wed, 30 Dec 2026 07:40:21 +0000
X-Mizu-Trace-ID: 257954a73da9230e
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: David Hildenbrand <david@kernel.org>,
	Xu Xin <xu.xin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Stefan Roesch <shr@devkernel.io>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH] mm/ksm: initialize cpu_time baseline on first scan-time advisor run
Date: Wed, 30 Dec 2026 15:40:10 +0800
Message-ID: <20261230074010.93307-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2BB442000F
X-Stat-Signature: icqupgc7iuuw8i5qq8xd4gz1ir9i7rqq
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798616423-596758
X-HE-Meta: U2FsdGVkX1/SfOAJnLLOuk465zuBPqcjyTnSAWXzwHIgjPVCUbXhMrHv51/RKhFvK1b1N2EJCPp85avOiOYLcrgF39EiqJEKSvNWYpUskMXdJLCn2lOwc0/HkNqhI7j8dOHIqZ86YCzpe1EGswckH6GlWAJkOaFo7xZypD5RD/cUORpfdDzF3yRsHe3s17kHXDVB5JHLCbvI7v/irZhXfd1+vBFMwjmJtK+9KhkBT7+lmusEm5ospWJQfVF8cOsOlRLmKQYdoDakjxlTPaIG/VSaPFNGTyhAH0fWtUEEP5CNBJew9YFNI3hdterF9KdpduhrlUv/7zRrG5vZNl4Py19fSGuqCuJrlz8j9BhaplsyOQXqwqskVQGaVPyx6Rarug5zLrqTPHS0K8FC8OVi2zfh5HTtgYniMiDuH+bBnfVej9ttIsGwAH6FohQbbtbex2n+pPag1VEUfc4dGn/vQrIT4O5voXdCToBUewjsOZCQt6ERUVBrAnlgmLFJlPcjNwHAuhTFFU3gSqcA0fDTf09+/Q+ytfLCDPIaNIlzRLFD3OzZ79FqAGaJpeZYJScdXBpWixNhfUC9X5zRpCIZyKX2f6TAaVzVJREpR2uoNA365kwwwdiY3wBLYIvkVAAvrqsEPpgnVxDMdySNtmtRA2ypHZWfmgFVuHh+QirMr9dkW4GG4yR9F4oHp1dTOeH62ovD6sH/kIWP5bcqtx3MQdTNOacCjh82EobS2yV51QKkvBkh8b3Igcnbh1ymQNlNuNk/cmiRrnkvAqdBa8JDjGsW90JTMqy93hjaycknzFKkwmA3KaQia+jEWkWlGR5n1m5uBGosURmrm9yJlmRzXWOMHI/BIhw0JaYC9t59beWtX1eqncP77t97r7xa01m7hvyo0qAdQk2AxuRs8UOGwMhRjqPP0Obt9S9uz4aNG9EVrgV9NVFIFgFNVWAqirFlU3FFs6LH6vpOMeWWw/C
 li1jsjdR
 tRPl43Bye+rgov4dRCOca3KR7C1e81ZSGwagamIW0C4En1x7Qnh3kSKbboyNAge0sKR2lJgoasvd7Av76/sgCHuv7UOFmISP+IZq7bf236BnPp64EnM2IgxnjKOW0iPeRSUEyQviogtmLz2fY7HVAIiF5Sk36iTHmJJ9sMd65CCEcpe2kHGPX33ahX0X80Yz/HJrggloDx8yrH+LW05j1TtdAFeuvozwuOpM/0UNs4GOaCkFn8H04cR5wosdRhf8em2J4QGT6MvrPitV6ptDBBBShOj4UVVmsmH5sesrfEr59v/AjWQRGJGwHakHm7MGp0rzlidMtOWaZ3AFpT40mxR0nRHXjbTNRwnf8+QIJoL7Ar0tsUyA+l1+Gx89slnzNQrZT5wvzQRY598GZv+xiYiywo4vhKojFICRcK/DHEzNrlXU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

The scan-time advisor computes ksmd's per-scan CPU cost as the delta
between two task_sched_runtime(current) samples. set_advisor_defaults()
zeroes advisor_ctx when the advisor is (re)enabled, but
advisor_start_scan() only sets start_scan, leaving cpu_time at 0.

Since the advisor defaults to NONE and is usually enabled at runtime, if
ksmd has already run for some time the first scan_time_advisor() call
computes cpu_time_diff = total_runtime - 0, not the per-cycle increment.
The inflated delta drives cpu_percent far above 100, collapsing
per_page_cost to 1 and squeezing ksm_thread_pages_to_scan down to
KSM_ADVISOR_MIN_CPU (10) from its initial 500. The second iteration
recovers a correct delta, but the tiny batch size combined with the
EWMA smoothing of 'change' makes the scan rate oscillate for several
cycles before converging.

Initialize advisor_ctx.cpu_time to the current runtime on the first scan
after (re)enabling, guarded by !advisor_ctx.cpu_time to match the
zeroing semantics of set_advisor_defaults().

Fixes: 4e5fa4f5eff66 ("mm/ksm: add ksm advisor")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/ksm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index cfa700425418b..9e2950b835b9a 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -365,8 +365,11 @@ static void set_advisor_defaults(void)
 
 static inline void advisor_start_scan(void)
 {
-	if (ksm_advisor == KSM_ADVISOR_SCAN_TIME)
+	if (ksm_advisor == KSM_ADVISOR_SCAN_TIME) {
 		advisor_ctx.start_scan = ktime_get();
+		if (!advisor_ctx.cpu_time)
+			advisor_ctx.cpu_time = task_sched_runtime(current);
+	}
 }
 
 /*
-- 
2.53.0



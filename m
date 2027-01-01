Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E82D3606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 10:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Y4IuxwWA
Received: by kanga.kvack.org (Postfix)
	id C7D466B05B0; Fri,  1 Jan 2027 05:22:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C2D766B05B1; Fri,  1 Jan 2027 05:22:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B43416B05B2; Fri,  1 Jan 2027 05:22:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 89D786B05B0
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 05:22:08 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C0E5780420
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 10:22:07 +0000 (UTC)
X-FDA: 85607516694.22.8C9785C
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4EFD4180002
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 10:22:03 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=Y4IuxwWA;
	spf=pass (imf16.hostedemail.com: domain of 1045704958@qq.com designates 162.62.57.64 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798798925;
	b=EzbBCON3ftp3WFaHO5n4Rd6trIfOS0Dorf28G1W4SRLJK3+w3sK46pX/z1LocTu45o7Z+z
	ya0u9WS2ICZLCX9S9VOaIRDPeii5LZZJoy6QQgQPcuET4h6TVoGL9JMoSkTPuDpO2Vo/Qn
	vHh3kOITHnaxSj8e6FKyFVIyIgKdiC4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798798925;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=TbQ5t+15G0h1HNvh97qiyD1jjYcY7RMrK6wJtwwtEqU=;
	b=WH08f0aKoc/kq8JmHTDMW9e2VP6G8TDIwXR8Jk5jW76Fnx+lt4iUfb6rU/F395X7qpnK4x
	exK8sRIzciQJBB5XakcYusng5BECE4EpOXOb47JpMhswbv5KaZ8kMjC3S4kgUcGOeDY/r2
	mEyeG1iSPGx3ShSGjvMO1gye39Bbb7Q=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=Y4IuxwWA;
	spf=pass (imf16.hostedemail.com: domain of 1045704958@qq.com designates 162.62.57.64 as permitted sender) smtp.mailfrom=1045704958@qq.com;
	dmarc=pass (policy=quarantine) header.from=qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798798921; bh=TbQ5t+15G0h1HNvh97qiyD1jjYcY7RMrK6wJtwwtEqU=;
	h=From:To:Cc:Subject:Date;
	b=Y4IuxwWAPqWjbw2nGBmHtbFP1XtdHnqSIFRHT77Rscb1WTGHLW8kpdiGPTHyT9XMV
	 vHs6HGiXothPBtYmCExVVkwoluX7C/pAskLToj8L28HSKvReRpx/D80fpD20JZlUMc
	 DkL8r17rSCRPsU8KLFkBGkTc2i3CEoPug4A0xT1M=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 5750BEA4; Fri, 01 Jan 2027 18:21:53 +0800
X-QQ-mid: xmsmtpt1798798913tpu10493k
Message-ID: <tencent_4F8A01210C781834AA96C8532C7713DDA707@qq.com>
X-QQ-XMAILINFO: NQJsl5QovJ//pTsuYYh0nVgm55ooD3fz5AvWeWsUdwh8tDcBJ1Xx0U82xZlEI1
	 XHkHpCyl0SAstm4AJP7NYttAJSCgG6xyUKjPe3C6OBQNGL/4LEWHpybIjdV4K1d1TudCdWlT8LEa
	 uhuJXnkgHT8kib6+dS4eSBHWJzZt+WPcJ3X0WFucdAxM9BLaEcP+5HPWYlnSYM5qWyoVScB5JM8m
	 GaOHh6PylVLCHEAHIhxMd04sfvp4miqH3DjiggiHXc17vsM5Yiz+hkGunn6C59xriamE7AR4OQXZ
	 pDDgG8Nxcf7wGc2QinfaUbjebKW4DWGdwMZTSCLAydkKlAMHZEkGXDXnDos+KiUy68rn6ckFP+dC
	 M44aCNCzlKnpVvZA01CwafCZGlnAfNFlvp2FDTUr/q8UykvPBQARtitv0ARa9IW1cjsbyiFCRdVK
	 he2+sw8QVHFCXSR3O2B5XtWT5AD9efTuYCMhVHm3yu0yjVAS0swAC+m3b2qGIcRIHAKJLXI/tmlD
	 CS6nHFFNBeht46t0gA4n2MO+wXZZGBrc4UZGbNN2tOJmt8KWmduz/VB14cW8LHWFkrtfstB+pMff
	 PtiTmUjwwSkHfAMWJVUSJPDrimp2CAPELyKlpW6tgE/LANl2AEx1FjPwr9zRjAh6PoiAbI60WG6M
	 iYHlDaqhsVk1o5OIGInoYCJciOlVqt/W7o2eWUOqSnA9h3QpiP8SFlKWOd+wKZD1IlNNrY+ax+Gt
	 D+TFtYI73GkP3vybgvvDEDYCscd8cbODcrvjzqT57fEzqWvT0YSiyvorMT/D9Xb0byr7bsZFe90a
	 jX7X0C1/QceBkhYNM8XbN+2jk1Qqke92bn4SCP+TBvsHIWlIi2TS+kHirzPGv4/59YFebpaq56OU
	 A4X+DPPPHkXVFa6dpJZnjXecm8NReiJFVJQQsFgKP6A2VP9dO67fXPzV++aCMp55H/LVGVwBEMcz
	 5NtwBNDNSLg7TQYrP00eZL+5FhrGvuDIVey4Uo5nKpT6ZLk5NhMWw03b1bLc9FpwxOmqa+9CyPR2
	 Zh0cMIXFYVjdxM7qL8ly1BqtHbGPSBfF3lvo4VXkdtrOtin4FaS9Xcffz8V8xgibhTYVmfNecWQQ
	 yPP8+PTYdIWapsatwgI6V0cRPiOw==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jingyi Sun <1045704958@qq.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH v2] mm/slub: use div64_ul() in slab_debugfs_show()
Date: Fri,  1 Jan 2027 18:21:50 +0800
X-OQ-MSGID: <20270101102150.601-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 4EFD4180002
X-Rspamd-Server: rspam03
X-Stat-Signature: k39p8phnywfapqyx61b9kezh5mrdsxdo
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798798923-56196
X-HE-Meta: U2FsdGVkX1++V2ZdTeqAYqrFtMSbCHAi2iNoUVBk7G4c6Liaeyvy5Y1+jLo/fKFB6XEhulYXKNUH4JO7DUTA1Bzfx8121tGte8b32Z2l0IKmIUvK4wVqtVAH+ag7YmeEPJBncvq1KTflDs2zKiH80iwPqxVmLh288rcbjh2sAMDOWkvE1ZkyRFs9Tki+8bM14YL82HEDk/ZQHNWDCjbanfoqgRGsFBrybLiVdhLqKCn/NBLfApikV7UNpVPxECCETNYR2wGellEjIn6ERItwXQfd2S0kPGtWr7VYMRNaARPIOoTXMMUp7KGsGiV/PMRtn3YWbV0NYOhZhaMp2XinEad07G01yjaH+ekbF32PtxCXg4PH1j8/cgS39LEeCbxqok2JXNJC+/fy40uGGo4R7yN+72xcCVE/Tg6PcBtvDIIKulPs4hFIpr8PcHMJtFcOjY6sbvhF94QT2gfFrChaUUfQf676NahqXKyESpB1l4paFmzvxHsxXwoFT7IeFrctpmV2tddV5CzO3eQeL7x/MUtmg4yUwp73EylenRA8VGoW1yDy+8LGXiiPVL3OW4SbF0UsUwWnPv8wbsrlP7ctp380RlzUyDPBjOXqc0JagKmL3F2PsEXpXwP1L1jvVExV5xCqm2A9Ezoz0P5Y+OmLfrAq4UN2i3PYFZiFkRE60gV0N+irCTQonGnki1S8c4sN05LA0DGoptco0NCkytmx9zvwE6x4qpDkGra6qfvaIQ6nBP6p8mzXFft3Y93HdDzaIiakKWwXUrYkuoY1GRD8s8xn9t6GCGkFaSFNIjbuKXSLQ5TN45XazJFmJlnMVa0OgkGNfKnW2D8ZiyGcqbX0ejtH0kkK0o+UQlNxuZhpuzosJJ0C4pZOOWCu2itptOpctlQZdKbW/ADIHWmiUwp9CcVnl8znAy3j64b1NdKvCvd5cGLszvJfGhbe9vY9sMFDyuAksyC9UAmZSRmm3Fg
 bGvpYYvE
 TZzTkkOOSbkZQESGCbJrMcZeWJXZw3uAFw8SHR5SsrHLNT2YxvwpLjLZmDRfjSTruPv6wyGwFqnAnyNYaA4AtwOCs9toA3y7LrXccBLx+Q0lPm3OWgD4yWR4kn7PMY93zuDdQ+Gz77Cv0eX9VJlllgFhjq/0jVc5P/vrld1oHfMGIE7vCkKuUvbzZGrM5jDN81q8s85rdSV1Glt1NEwffdLMu6YHKszvvxGm10Ap28AgPvURh9AERE2rvGW+AiadPaWq0KrF1O+IbPebtDOIxYJDnn6fqwSPw9AYDnaZ/iAfK2rgKVAmSCB10Eq6CQbDKtT8TduuY+2PU/B6bNcP/2B/1FoXu+Lax/8aM717dVn1q3ERzxYx4XxI7gFJ4s/QMZwo9f0UqY8ya8kWNi9OKuIS9dI+I6rvSYSDKAWiJYJcSoEpbP6R1/fJDHq8yev9wy/DswbKIavyFWXYeN+3KmR1NQIuk7vIXbGS+ROF5KHO4t06MBzqPkB2mhX937mulEIAenBnXk2V6V/dFQlXobGGQtTTq5qiyFeHeW9J9JCo9Q6X2mMAO6tKyeH3mqpTgbana7f6i/rgZi1BkIE/rxMq4KVK/M0fT8fJjvnQ7qc4HGY4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In struct location, count is unsigned long, yet slab_debugfs_show()
passes l->count as the 32-bit u32 divisor argument of div_u64():

	div_u64(l->sum_time, l->count)

On 64-bit large-memory systems with SLUB tracking enabled, if a single
call site accumulates >= 2^32 objects, truncating l->count to u32 prints
an incorrect average object age and triggers a divide-by-zero exception
when l->count is a multiple of 2^32.

Use div64_ul() instead, which performs native 64-bit division on 64-bit
architectures, expands directly to div_u64() on 32-bit architectures
with no extra cost, and returns u64 matching the existing %llu format
specifier.

Discovered by a deterministic static analysis scan for 64-bit divisors
passed to div_u64(), validated by code inspection, and compile-tested on
x86_64, arm64, and 32-bit ARM. Not dynamically triggered with >= 2^32
tracked slab objects.

Fixes: f8bd2258e2d5 ("remove div_long_long_rem")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Reviewed-by: Hao Li <hao.li@linux.dev>
---
Changes in v2:
- Update the Fixes: tag to f8bd2258e2d5 ("remove div_long_long_rem") as
  pointed out by Hao Li.
- Collect Reviewed-by: Hao Li <hao.li@linux.dev>.

v1: https://lore.kernel.org/linux-mm/20261229044629.23978-1-1045704958@qq.com/

 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index b7ed6a8..daa9529 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -10100,7 +10100,7 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
 
 		if (l->sum_time != l->min_time) {
 			seq_printf(seq, " age=%ld/%llu/%ld",
-				l->min_time, div_u64(l->sum_time, l->count),
+				l->min_time, div64_ul(l->sum_time, l->count),
 				l->max_time);
 		} else
 			seq_printf(seq, " age=%ld", l->min_time);
-- 
2.43.0



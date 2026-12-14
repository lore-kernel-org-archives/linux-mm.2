Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69D30606A680
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ha/MChqC
Received: by kanga.kvack.org (Postfix)
	id AEC196B05C1; Mon, 14 Dec 2026 03:17:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9CA36B05C5; Mon, 14 Dec 2026 03:17:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8532B6B05C1; Mon, 14 Dec 2026 03:17:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 51E046B05C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:17:02 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BC2391202B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:17:01 +0000 (UTC)
X-FDA: 85541883042.17.5EDED9B
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	by imf29.hostedemail.com (Postfix) with ESMTP id CBE7B120013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:57 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="Ha/MChqC";
	spf=pass (imf29.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236220;
	b=1PWJLGJMk+GHq8qaveaDFkejHHpP2+qR16Zz68eDrhyePdQZYa6IbxRliWdLMQmhquUSSG
	E7Clfbx14FhSELKcJ/8IlETNF2Q7GsuKcDLWYzSOHeCmb2r9W3/NtiaZBSVMdm4vKZCDmh
	ynY845qLrCC7/p4xibpYxFaOGFvr1ts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236220;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gw4R5kquwVo6hoMTJfgVGufEl/xedUMxcopLvXSY0NA=;
	b=zg2QRW16yYz4YS3zWHmMgIBNMDcTqjT1kM2MJASnrZTu626iEULNm+RfsF1EoZMWJAaibi
	tWHKRGjPZv/tIJ7pKUecrexnCZFehXnTcwIxnGDXmrgomShynDdzhnnJyZXZFcB8xbfU2o
	2kdarWTWjcUcHh9LwMjRnFTcDjYOrSE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="Ha/MChqC";
	spf=pass (imf29.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Gw
	4R5kquwVo6hoMTJfgVGufEl/xedUMxcopLvXSY0NA=; b=Ha/MChqCv9p6jMH5Vm
	sh4jnyVyMTu0OmCZDoSg37csNlaKMap8ljBoPvTWslAxVve9vTvGBuSR+DWA7G2j
	ws/jRCfDYHxK9x2HN7bS+lNpyRQYwey9jUZr847UcMGf30ckn9sqQCPM473PTQHP
	FI1oKafDDXcaU5Efv8JU1Qr5I=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S7;
	Mon, 14 Dec 2026 16:16:46 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 5/5] mm/damon/core: fix 32-bit overflow in probe_hits weighted average
Date: Mon, 14 Dec 2026 16:16:43 +0800
Message-Id: <20261214081643.3788770-6-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214081643.3788770-1-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S7
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyxCr18JF18CFW5tF13Jwb_yoW8JFyDpF
	n3t34YqF43KFy7Za48Aa45Xr1FyrW3GrnxZFZakw17J3Z8Ww1j9FyxKa1Ykw1kJrZ2vaya
	vr97WryDGF92vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jsTmhUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w5HWmsfpe7SQwAA3a
X-Rspam-User:
X-Rspamd-Queue-Id: CBE7B120013
X-Rspamd-Server: rspam03
X-Stat-Signature: z957y87coakzuk1c5h4o9sfgufxr168p
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797236217-536822
X-HE-Meta: U2FsdGVkX1+ao9Iyeq3brY83mQGtDw7X7XVOr19usjgvXpR5TJOGj3dRKf91nQclTS2sO/ldPb8eHOi/N2MibRmOpDyNq2+ARH/G3lZq/Qbu62h4xdLsRF1sJs/VCA1terI97BziGXw+uXGeLWmpWYmfVGmZeDKd3ua5EX+HwOutbHP/O0M0rYiXJyMqT8BZ1d2QXVdjcV1F8xApn1JTS2FIHTSGHcd37oKC792aCU1nyLVjwmgT0tSWisJD/eETqlnIRE/JmdIdsDe+1fXMz6cjdB+LrEKFdyvMJBaZ0sZ7rD1rj7nCboHUQKAUgviVhJmPl0WJsKrgugE4hTgunmXVj1lVgy1p35d6YHIvBo/785Vze0UcFKTQm1O6XUKaJ6lxHJarpjWRMHUrjjKK4KM6vek/7k9d2Ae0Fosa76qowIqNAwc+rVwDcys+Y8tvbLptei5W+aulhaoN8sRc0urExdhCKQ3gk6asu0LHpABgOUokq7BnJOAxQJQx7XWG/gR374Qpwm39/ydGRjO6ZILGL2FpZ5mSokAFgjYOFcIK1T52JlCNRFUGPwfOeVjJKcFjQnoApz3OWoM6jET3Rep3dCTJW9N9NOdnWOLtUfLx5zkCI9vxwKM9DKC64dXGv8G/hgPNPZnvC2RwBwhGf+rOsBXE0W/qyX7HhP0IvBf42dNaQ6a4mPh2fS40LI9IDhB2Zgh4ARXOo4NF+FA3XOSv1yzb9AP/kx6F205hhc2ii5iC585Kp0IuNEFspJiXHARRo9L77dCHVTuOc/Kireo3RFMddg3GZ++lmW22ewG6VCbKytgO0NfXbw5lqcQS8Iapp5lwzAc45O7Nr/+v3tfk0pPVmDMQuExpz7wC65K1mD2wkyRJGVlYBR9Pe+siTv3obl0vI+GuSlH8eM9Uhg5KIDI+e41g+PPCavbJC/nTKmkPETiZqc/vjhT/1AT78pKURjVLFd6wPpeB1C2
 JTrVZcvI
 DpbcoFkZZRn9dFKokt0h0Qxq0H0f+IWFxJEmP4nn/tFG9WnOUmLZxG4Q9yecy9Pt7F3Q+Yjn15Q2bc5f37eVThWraw/I+v64CVzLMm7HSKdPiNRl8iMrV7xsyEL+lLUPHQ9GogrGfasZcg3U/c6TLAMR4LE7PSt1uvoRfi5k6NbLvR24R+TZGusyRc7FJgPEO1HD+RC0yBx3ACf6gPGPdsJ58Kr7AKaVaADOeWFc3Zm1pOqgiFXHet2a1nhggNJ8kHgkDmTOXaD8aKkPNdE32PWDQq1tvpWChAfaUMAYtHYBKG4q2m2WnWx2vSq4g/C2nn22uDI/QXrFraZXKkQ7wTWiypBYNgPGYzwTtMokOmGnFMQCiN2KYgtMl7GpuQj+qlXP9+G4d5qzIhtL8LzHYg+aCSeR6OnYXPFHa5bzgxsc14Le2OzzBYMJCAlwZfdxCJQ/yfkHWSVmPqemqARX1TCMzBmcEAJx0GpMQhMoFJ7+HiPUWs7ZCyhZOYQRmFlyIPIll
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_merge_two_regions() computes the size-weighted average of the
probe_hits of the two regions being merged.  probe_hits is an unsigned
char, but the multiplication with the region size is done in unsigned
long, so on 32-bit systems the product overflows once a region is larger
than about 17 MB when probe_hits is at its maximum of 255.

The merged region then has wrong probe hit counts for the DAMOS filters
to work on.

Use div64_u64() with u64 intermediates for the calculation.

Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 51917d8c1e78..c4d06f6fc78b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3724,8 +3724,8 @@ static void damon_merge_two_regions(struct damon_ctx *ctx,
 
 	i = 0;
 	damon_for_each_probe(p, ctx) {
-		l->probe_hits[i] = (l->probe_hits[i] * sz_l + r->probe_hits[i]
-				* sz_r) / (sz_l + sz_r);
+		l->probe_hits[i] = div64_u64((u64)l->probe_hits[i] * sz_l +
+				(u64)r->probe_hits[i] * sz_r, sz_l + sz_r);
 		++i;
 	}
 	damon_verify_merge_two_regions(l, r);
-- 
2.25.1



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F105606A330
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 04:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ILn/Adhh
Received: by kanga.kvack.org (Postfix)
	id 9D7D36B05B0; Mon, 28 Dec 2026 23:46:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 988296B05B2; Mon, 28 Dec 2026 23:46:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C3F26B05B3; Mon, 28 Dec 2026 23:46:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 38A956B05B0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:46:48 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A9047C08C7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:46:47 +0000 (UTC)
X-FDA: 85595785254.29.564C44C
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	by imf23.hostedemail.com (Postfix) with ESMTP id D68A9140005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:46:44 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b="ILn/Adhh";
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf23.hostedemail.com: domain of 1045704958@qq.com designates 162.62.57.252 as permitted sender) smtp.mailfrom=1045704958@qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798519606;
	b=jYQ3kCiIFh1pp1QH7xwukLlIGJhB86LnBOYSBpETmGJxOojZAsmkRmHlY2XppE26g9Q/z6
	JH2NBqb/7e/Mu5jIeYU9GsRshUcNzVSjzUlNbBTl4pRcH8+7G2z45v0zbaFwEbNzr6swzy
	YzB/gx4hV6KiSCcm7VDFwyz0Z4URxvU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798519606;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=wgTec4CYIcWfuhnr2e/f8Bsm+5IWznjbKpxKY6goxXc=;
	b=A6n54fFo3Pn66fXjdD9ajwrfactZTv/Js8VV0GDQVK6FDgwz4eZseGJ7BpAHlObFOBFryF
	6RRuUMiznYUVoGfojnPYnhnbrQdjaGqL4L9neWkd3nEdY690Oi0/Ll1yCGT3zrB6id7f2r
	lKb4pB14OVN69d67MKD71SG99rPULmE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b="ILn/Adhh";
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf23.hostedemail.com: domain of 1045704958@qq.com designates 162.62.57.252 as permitted sender) smtp.mailfrom=1045704958@qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798519601; bh=wgTec4CYIcWfuhnr2e/f8Bsm+5IWznjbKpxKY6goxXc=;
	h=From:To:Cc:Subject:Date;
	b=ILn/Adhh2IWEHJQaE7V0wHAWL4cfIgsoOl4skxs0KF+YmqW52c3STA0SCpW3XxMC8
	 YTmGcE/gzMm5yVNos9cyetDRBtpe+G5Dq/N6db6qZaQ2aqU4C+WGibFQqY8DoYn7Ac
	 to9Ag+YrKo84Wk9PpFROdHdqqrPh9e/CpfnITzs4=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BA605094; Tue, 29 Dec 2026 12:46:38 +0800
X-QQ-mid: xmsmtpt1798519598trw6srrid
Message-ID: <tencent_9CBA4F1536425BF01C68AC2D07A760EE9908@qq.com>
X-QQ-XMAILINFO: MyuUxGYaDVWVzAQmLIjprBwuAEXR2OuUrVaO4rwqxItNbMaTka4+IQAR7RO43P
	 0FX/nmD1b5F9+KI6dR1emFj+z7UUCHDezD6Epof2I5FLI/aXIWDIA5ITDmcs4hgobBEWrgMaP+sR
	 tdSEIqpK4iFVdRB8mb68R212aK8Ad6XmCL4yqAhK6CMJ8V9xySDEcfHzO7ys9ot+WuV2k2XmYceb
	 58otil+zMgiEhull4pI3CIr/Bz1TKUlrS3HyqSnOJig4bEIlIVZLXb/GhSbnYiCzqAweDQitGTHQ
	 hac9Wi89rdXp+LYAmPXQaK3sCn7uuj43Sd92vFWRL4nicEqmDLj3CDPLG1N2vXEYm4oWeldOP203
	 csTG83x78TB1F/5bnIoaKS9atMIXIob1vJsfJCwWnxJacM7n62g4XxIWSmhf6BAZWY9Li/ziRmTh
	 Z6CYhFF679w/sZInYEU4YwVEoOFETC1y+MWhfDtWwobSxQ16llj7QpTUWzflSPugdwsrRrrWAaA3
	 mQXGK6nTQXSZ5Y8VsALzMclB4epAeZo+lFJJuGLDJK621d0dIjCfckjjdDbuBN2PrbBTTH/sNOuG
	 A3sDi15IL6jEiUlhU25rDvqf7xRKlTLCDSaD8SzOKUTum1SQPktv4iqmLLwEAglFQQqikTtoKifp
	 DwPMQiZDqwFry/SWTXM87/9aN8ywqqIQ0YwrNMkSAxYfIbhQHlHQ1Gp2yyb+O4f1tzvIDJg04i5k
	 JS3AY6teZKQRrSESEaSxuePbBr+kYSvgh75AF7h9vapRknQX6XflDMlpS99cbZMiYITHQ6gEEe1R
	 7kaK+srZse7Jy1NIHkD47POQTBUIByACBQWLCnWfJaTGDYpwBn4VL1b7dPR+gpMIWjQej9iqJjK3
	 YuiclTcbQlDlLrohfyXaAs/RCTfnUu9Qj2OLxjGpDgvPdaaRHIWwdc0dWgnCtZ7fpB4mTivVLuFh
	 ie95hxVtM6Og3SmaAhnzsi7kDmfId04qeSI8IJLgRPStPdpTcvnd1BzvH64kAMPifNrqx55tTHpd
	 aLPFWsS+HaubbuymNNegyV6E1g5Fzn9mK1SkX0pKeuHvmBxjskZH1mceF2jj324IlFFCjZh+3RiW
	 nvkV3d3/LyNe8CyfBEiqf0sOfYbQi5g9Vd3Asq23/tGbOUCpvpvh9R/v0lVQ==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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
Subject: [PATCH] mm/slub: use div64_ul() in slab_debugfs_show()
Date: Tue, 29 Dec 2026 12:46:29 +0800
X-OQ-MSGID: <20261229044629.23978-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: hpg3pdtpgbisimm8iykhyxq7hybg4iqf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D68A9140005
X-HE-Tag: 1798519604-45096
X-HE-Meta: U2FsdGVkX1+cR+v5Vk8KOI4QXQA5aBeqk37LbeDjqd8uegh1JOvHsFWhxu1WjGiCjJxZJ3P/rsSv0ZuiD4xl83PstFHApMw6o5pQhAmzYntQqTXoDI/hMMZWp49bXKSzA96IayoSDG3E0wqfnvzUoLV/EHR5djUDFy0Nu//lVEXXXPfHn+yyv3OWGa04ld1b+GQo3xsL5BHl5YHSZvJz5ZhPh2XJaLMgkEVxaoxFz4Ldh4hpzXCue/f0x7fxDegH6g3cNxn9Pdp/yU8eEqmubb+Yqo9dV0MKOFi0EkvMCAyR+Jsk3b9EP+q+B8lHi+JB2fVLL9IAbyTGbxzOx30qFOWSc2zFbf4q+qOTgWrgtwA47/nK+YxX1kQI19U3pxDgkuGYaTVlVqpuykCnzRZZWM6s8lWn4r+eaE4t+0x3Zp5qqf5FdPfgEQJRdM/8kswXxXi4pQCYKMLXr8qvGqc5zd2cuyAFHfluJS2181zlElRFe/VpcpjzAwrYTq7nazhpuoVxfgDhvsTZ6xVTSXKfAzFjZcF8xb/2SyXO4eoowXN+FIs/ji+pP4HKf9z8dGEm1y2OhaQQwF3Us9e5ubXyWv9CKA3XwJNZPwBlf2N/Fjh7gPPKSdl7PXtmlGfis/sKVhLyp3YGpN8r+zKVcrN93esFJSjhaiM+ZviojGQvPZpLr+2tG0GF9nY6FdIm1mkZjtndRHAJZp3tV8pJZRbmCalpPI+WT2DHuHUSm1MBRdO3K1I5cjpJqNvgUjfKdmick57XacHEOktaFlucD5+BBlBB29xbr4PIyUZRBenhTbznkiKzGsykk6vx5IJyrb0fk1N0vsBL1wZjB7hed5wRoPv6REXpO+rPYlgJ5g1UCK31ErVerPHK+X2g3bmb1srkMRV1hkdDHW2RPw/CWfaVrgkHIQV8ZBgC5cartEzGUywZLUeF8wgX7sKMdbbG79s9fu1d44OSV3qBIBFxxtB
 pIsBwXHl
 2l8QVP0v/Pjljk8EvJEEftZpGR51YorOpCZoJUW49tGBY8/kV835KCq1n/2j2fTMxS5Da+BU2kdSuOW4H0dHqLh897odMehw4PwfRe/EakQpnD7yGNGMqfC9O4zJMiinE+yWgXldkHyxAgaY7AYmorzUoDdbxutjeRC6cb4n7KesnLMG5UYF+gYW8ZMA64PnwI69wenlcUXOVhr2WHABda+CRD7y9BwKw5dYaR93gzclSfWEsgczDA23X0Clvim6PqFgnLpXLEBLo2fAL71P4on/1g5TC7IbmwKKv00rTplpY6pKWTsvxpwbRIsMtUnGVRftvxA2D2h4rNamGz/kAT8XtydZuyeWBNRfcAzEtdYH1eRfdSAvnc3W0nLV2ZTWmAgSfizXojEF2cE1FI1y9htU/Yo+Rqk95E/cimh/xTgV7DM7FzB0ew5YQh+CelxQx0iGjqlyG8Y/vRIE=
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

Fixes: 64dd68497be7 ("mm: slub: move sysfs slab alloc/free interfaces to debugfs")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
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



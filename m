Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DF01606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QxhZbLwQ
Received: by kanga.kvack.org (Postfix)
	id D3CB46B05B7; Fri,  4 Dec 2026 02:18:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEDA96B05B8; Fri,  4 Dec 2026 02:18:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDC866B05B9; Fri,  4 Dec 2026 02:18:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A369B6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:41 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 12397402B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:18:41 +0000 (UTC)
X-FDA: 85505448042.16.094004F
Received: from mta1.migadu.com (out-58.mta1.migadu.com [95.215.58.58])
	by imf14.hostedemail.com (Postfix) with ESMTP id 149E3100011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:18:38 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=QxhZbLwQ;
	spf=pass (imf14.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.58 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796368719;
	b=6Pob6fd9aMyZ/Eew05a3thj5wfFdL/L52QsWZlggg8LgHT0DlAcgCvWOUprYSHwRhNbNvh
	frxQ9FWjaCtiGq81BWwfsfkJfAIWyjPD/39cjYAaMOWjlvPTktpdhl46fzyhJyUURedojz
	PVE8Yn82IWgy0KR3FCHB3BPci+tziqo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796368719;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WHoY7mhENB5TthDD/i8TsjOG7iZdHdnNakhOQ8R+rKg=;
	b=ZXsbQI83PDtbzLE7ufCPMJaEFPqN/5h4U1OiMVhqwRRhJtpqlDviIM8kc+zyoz4W99ritH
	bN6tDAbWI+g60iHWDowjYpvdrI1qyvpQg77Tca1JAORtqAMeuvCBRm0cO0YdD1ln1BTM+o
	URVL9yh1MqByw4NQtu6mWPwRDyyw1jI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=QxhZbLwQ;
	spf=pass (imf14.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.58 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=3vE8okHXtDDLrODZghVOFzgtOkz2MIHu7YJzJQ8vUz8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796368717; v=1; x=1796973517;
 b=QxhZbLwQ/5J2I3MBnQH937AwgSmjYbpG2gQaC3CefdaqiIaS5eyJhjz5WfxvGY5yxr0f5W/B
 cs18zC6dN4DTodEvJR/PmC1L5mHER6gB95hgffBsk4Tky59kD/CxVJ5A/Ut9vbJvfSUrkrLEOvs
 ZsNvtBuQXs143u3EPqkEQblQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d6bb96cb85d08a3a;
	Fri, 04 Dec 2026 07:18:37 +0000
X-Mizu-Trace-ID: d6bb96cb85d08a3a
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>,
	zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	stable@vger.kernel.org,
	Song Hu <husong@kylinos.cn>
Subject: [PATCH v2 2/2] mm: memcg: fix memory.high throttle lost to u64 overflow
Date: Fri,  4 Dec 2026 15:18:20 +0800
Message-ID: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796367145.git.zhuhui@kylinos.cn>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: accuktg7muhjkxq8y65ucwx4abi1r1n7
X-Rspam-User:
X-Rspamd-Queue-Id: 149E3100011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796368718-761179
X-HE-Meta: U2FsdGVkX1+WxzbZlV9OY0bRI+dYNggMKWuTvUeG7Cn/Rnzm4JV4JS49V3ExLAhnyS4PgHqKxLdccs0fIqGovyVe3AhuC3U3khGy0TilFZmZP0A1A/oabcku6S9gwvsY+aKbnh/Vnls8KtXqrcjtY4C3H7hhAYRxSOIFpqp3sl1FrvPrORgga4DzReC+Q30ids6IYC4r5GRUvHd7ddMJY5NB3yspLqbFzuduFl9tNC2KgWvLUaLCzd74gMiRmmsCqCqExe7DeFPJIIcz/A6krJOUPqUh5dMkVToyfHWTXpH827npH/UXDMdi5jAiSdQ/oHHvnD5m+O9DzYC6kCLKEhKBEdzMM5qaiiQNVvBiFFYeaM0e1koOyc64bCtxr+XKBtEba1LQ6bKjzVLQvZYghPYq6JiwjcPuNCoQyK/voUDH1Ycz7KOKHE7p5xKnNY2/jX8OmXrwqNXUp35KF5dSh618XpGqHOpTLfgPhpQKFKZ9zZVIWwNOSRqpa1x1nj4caLT/knquf6oh5tMTOvPTReUsbKbYL0bSxTsEsB0HeiLIKZAoU48xa3f/Gnu0YaFIDOfW45GEDAma+K7+brb2U5OsYHccVsO3mcRB1Bx1MvD6fr2Zp/4jpTv74cWs2BdD0uOVv4aAqSn+MNiOVWapRNjPFKeYQotMPZ+2s2EqGHFE/BslLAWJf1jtdsxCXd/8K6sKGmzv3gYAXoKTzpeTStFHxfK0G/+QpfIRqeywALwYwPpv/pjEcQefSYsCtaWq6CL0/n2TqMPasSGJZFhbrUnxokA0+WfLjSLnRl5q6jCcvjjUiar3q32Z6ZD70eR8L9CFak4jC0B2rxUfpRhTAQK3T5zTTGVqmrD4SBNAqFUjpj6sSS0vmuIKfgn9p/IjWIxxpKup1eTdDSTZD7q9kYPjWxJuyGqr4eNPI6V403rHk12xkHdhZ7Hu9pjAfUI5T9MjlXa6GM7nFmt1MrQ
 e9DGvvqD
 5l5kGGNwUYevfD3rY6C2Cg0UoeOPzL67IouqiyQB3U8+B08eed25J0kBP0pJbl8H0JDDKWsBz7NH+1d5ZJ0A7lyy+cadwLhGrmiRYhT5eukSFPSvIZNggceVnx/VJuNDBmmLDSEcjlbrZAHiRSB7vAJ/+3Crr8fnZmRwYABWy36r230P+JZbkEZHFL2E2aGYZSuEQ4nRFvShz1d1eJ25Qt9tK6h+A3UZYFoZEdqXGaf3XTBLNaDc+rSMwIc3t1PddrLTwY1za+ddn5daZw/jSal6D8B6HHXB2c32eAukbnr9UrXS5WyODRYhCylCSdq20/2gL+k9/S7duRx3xN67LyBKKK5iWA/CEbsHS8T9sQNR2uvIiD4pJScfBjNZMwvJ2CgsRxH5suj8VNLYZHrPSK+Su/iO/cF4U10bBKuebI9pl435fDdGuIXAOCDuAhJyq7mQP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

calculate_high_delay() squares max_overage and scales it by HZ in u64.
max_overage is the ratio ((usage - high) << 20) / high, and memory.high has
no lower bound, so the product wraps once a cgroup is about 130x over its
limit (at HZ=1000). The wrapped value is arbitrary and can be exactly zero:
with memory.high set to one page and usage at 2049 pages, max_overage is
2^31, the product wraps to zero and the penalty comes out 0 jiffies instead
of the 2 seconds the formula calls for. The caller then takes its
"penalty_jiffies <= HZ / 100" exit, skipping both the throttle and the
reclaim retry loop.

Use check_mul_overflow() for the two multiplications and return
MEMCG_MAX_HIGH_DELAY_JIFFIES when either of them wraps. An overflow means
the exact product is at least 2^64, so the delay is past its cap even when
nr_pages is a single page, and the caller clamps to the same value anyway.

Song Hu reported this and proposed check_mul_overflow(). Zhang Jiao posted
an earlier fix using an overage cap; per Johannes Weiner's review this
version uses check_mul_overflow() instead.

Fixes: 0e4b01df8659 ("mm, memcg: throttle allocators when failing reclaim over memory.high")
Link: https://lore.kernel.org/all/20260818012115.65838-1-husong@kylinos.cn/
Link: https://lore.kernel.org/all/20261029073857.974-1-zhangjiao2@cmss.chinamobile.com/
Cc: stable@vger.kernel.org
Co-developed-by: Song Hu <husong@kylinos.cn>
Signed-off-by: Song Hu <husong@kylinos.cn>
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 2625107a1096..85b6654e254f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2589,7 +2589,11 @@ static u64 calculate_high_delay(unsigned int nr_pages,
 	 * its crazy behaviour, so we exponentially increase the delay based on
 	 * overage amount.
 	 */
-	penalty_jiffies = max_overage * max_overage * HZ;
+	/* An overflow puts the delay far past the cap the caller applies. */
+	if (check_mul_overflow(max_overage, max_overage, &penalty_jiffies) ||
+	    check_mul_overflow(penalty_jiffies, (u64)HZ, &penalty_jiffies))
+		return MEMCG_MAX_HIGH_DELAY_JIFFIES;
+
 	penalty_jiffies >>= MEMCG_DELAY_PRECISION_SHIFT;
 	penalty_jiffies >>= MEMCG_DELAY_SCALING_SHIFT;
 
-- 
2.53.0



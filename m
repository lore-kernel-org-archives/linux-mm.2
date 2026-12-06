Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69303606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKn+Oxco
Received: by kanga.kvack.org (Postfix)
	id 783B96B05B4; Sun,  6 Dec 2026 13:12:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 734BD6B05B5; Sun,  6 Dec 2026 13:12:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64AAD6B05B6; Sun,  6 Dec 2026 13:12:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 473866B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:12:27 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C28561A03E1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:12:26 +0000 (UTC)
X-FDA: 85514353092.14.F783F07
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 353C7C000D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:12:25 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fKn+Oxco;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796580745;
	b=J2HKEc8VWhHiivWJ05d4pqOqdH2im1JdiiXUiI0hRLHvplBL/WNQpOVVHOoeB9fvX8k8rm
	J2RHhousqT/W6fWUE1hqatyQ7A6f7uqwGELyb/j6Niif1mTbBX1pnIdaXZ7qVMNQmypVgY
	1tC9/8WKXRVorV6GuWXSCjWZNvsjCzE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796580745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MC4LFPGQy6He8MzC/pioiuorWb9K/nEX/P66tPEW0Qg=;
	b=Z8xdlt4gOSbX2WKn+DIGcJChpzhR/17zSEOesk6roA/W7qiAFtQEwq98PcGqQCO7duHWo2
	aljRcSnDwhaa2S5wpcRRosUdKxrfQN1WvtZs5CWGT0kwgAvk/lRTJFPMD4Hjv5OdGev3GD
	4hC9Wlhll3mK9X09UPmQ9O7eNsjly3A=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fKn+Oxco;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 50E3060EE9;
	Sun,  6 Dec 2026 18:12:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDE61F00A10;
	Sun,  6 Dec 2026 18:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580744;
	bh=MC4LFPGQy6He8MzC/pioiuorWb9K/nEX/P66tPEW0Qg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fKn+OxcoRZWTXYVOVEPzt+PkTmi87WaplscLr/fdCAOiASLmGPq/vDBy9Ezowdl5f
	 ZlEFTUTGRtq/vWagcKUnrAzT0dcHN1lpbpFg2LLYVE9FVTuP/wmti9iD2sW+42Db3k
	 p7DK0xM1yuMixjRbJPIlxz76nuNYHGig76BeQb4NqXw5SBvKTRHJjSnnhCA6WqlXUD
	 XIFoBKaompposxSLuwdXev7Dt81e3DMZUZ9mmu6gak6XvwqROB0gWNlco3Gldy/h4P
	 KaUm41c1+C4eJWRZ9jCj9Q/x231as17JLao+pkxe7WXFGnR86jPGjoQRp3Ni3IuYte
	 hbvmynU/ugcQw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Aveline Noir <jm5905938@gmail.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 1/3] mm/damon/core: preserve deadlines when tuned intervals are unchanged
Date: Sun,  6 Dec 2026 10:12:12 -0800
Message-ID: <20261206181216.85373-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206181216.85373-1-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 353C7C000D
X-Stat-Signature: ithow76n8ugarbgo7j965rg68y9coti8
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796580745-55299
X-HE-Meta: U2FsdGVkX18qERVC4c7Iw6yzyaUsBV51MaYVnlMXKH/faXmV4zgMkayi9cwXkUpBYcjlWomClGRHpYSVz/nt66FWdOkOJbHutQUSZVa09JXa1x4342ApkIRtL2l7vyYe8EX9x4AJhDChFNMeGE0QsB5vgTTsjT2VO80D3k27Hvzw3d0zCvFAjIHbo322PZaIh3+TRfb86RNnORhJDAebcA3Pa5qg4JLGiBGRsdV/Utw3z/z5Py0wSTK7d+DvWT4Bc30ftl722bZPiZDm4ldRKxx89quGsMVga0ABglPkt0zmjRTUh2ZNQmszQwNm/0uxS8f9cRpbHnesUQ8+IavvWfUydiEPk5MKKYRU87J2lunAv411uoXrBWs7cGiS+D2Y0M/m/oct9IDiflBZhXeYkHyfbX1Wdp4lb/AUfjh8Us7lIjDeVmYe1uDWEiNNlP6eUcRNuRjssNWyV7+22LObhiQnjOnOuD6s28CVHcN+RwVU9xZ5wsBUTw5cA/K4X0DucqN1bfTs8XzrVMtdqH6QM3Y/ObgNpas4yPwdV9D1KCvr7gD/fasJ5CD7MbZzcPqPvbrlTuaQCJvjElJYgYU4tTOp+FNsiyU2KPwYO2tOSp1XIcmunfUbJcmGqCGXjxhgKD7YpS3USpFFD6UtKRJdqtpmBK/GUGh+ViUgVrWryQAf2NoiND4f0UmqAhm7RGz6ImhhF9quPDwsJiNnvZ+iZRCncvmK/cWZJEVrb+9SSSWRJ1D8/YBqDvgxwKfUcZMIFF2MflCPPWybwhcF1h5saXunxIB1kktR0b+38b1fCrGFspYp/NJKENolXf+ywRBgevZfX37seyf5nTBDmSHfjNb7g/Y1McIKsLGYqqkcER+d0CKdLVbiOZtSI7/231lxs5uykOiUXp1+dIkezMuH+a+0i/ukriQizCpNj4jPqX9NT4EiM4e0F+dGzlAlsZsbm5Bw8ciizVPN/iVf5hg
 RN/i4mVo
 xynu5dP3Fi2rM288xu/QRwkSBeOftjIg6cqp/1xWkF3VaWsXunNrEQ+Hm0aM/CDebQrzqmfEbN2vcuTNW1lpon+GdrOrsBqUAAK2Oa4jFhCpo3z9EQA7+/7kLeW7bQihH+hksk6wCovBMenuS96Scz+uxgFMbWaTGAkT5x5BXHkZos9ipslQ1n3yVbVm2vZob/+MX0f7ajpmSs+7B247xWG0cgsDfW/V87d8rH5OAO3neiVGj4rOuwPMW1kTwUal31vmjRpL103li/OQsPzQxqofl8lF3gG3uP2sFDMyBY8JHn6b0OV1JiJZftXQXD1sn5UglQcNk19/BZUV9ZwafM+An/D3o3tErKjWBpAXzc2Iv48VilcK6n5bApbVNjEsW0ZAGJrGzfq103nEyyw9vTSj1pyQw4k2QS6+yWoRRGNUKoGOuzZ67cvgwolkFDgOWPAhuO0qT0l2jv1KL+PLUaP8n+2wqi3Q8GVzL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aveline Noir <jm5905938@gmail.com>

kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
rounding leaves the sampling and aggregation intervals unchanged. This
restarts the ops update and DAMOS apply deadlines. Repeated same-value
tuning can keep deferring longer update and apply intervals.

Return early when both intervals are unchanged.

Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com
- Collect R-b: from Enze and SJ.
- Rebase to the latest mm-new.

 mm/damon/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 6dfa31cd2207..cdf3e4eb3b65 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2532,6 +2532,9 @@ static noinline_for_stack void kdamond_tune_intervals(struct damon_ctx *c)
 	new_attrs.aggr_interval = new_attrs.sample_interval *
 		c->attrs.aggr_samples;
 	trace_damon_monitor_intervals_tune(new_attrs.sample_interval);
+	if (new_attrs.sample_interval == c->attrs.sample_interval &&
+			new_attrs.aggr_interval == c->attrs.aggr_interval)
+		return;
 	damon_set_attrs(c, &new_attrs);
 }
 
-- 
2.47.3


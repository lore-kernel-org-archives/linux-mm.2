Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B2FD606A690
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCXCP8uj
Received: by kanga.kvack.org (Postfix)
	id 1B4406B05D6; Tue,  1 Dec 2026 21:28:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 139166B05FC; Tue,  1 Dec 2026 21:28:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E81A86B05FD; Tue,  1 Dec 2026 21:28:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B4EDB6B05FC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:28:44 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 395C31C1E46
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:28:44 +0000 (UTC)
X-FDA: 85497459768.22.37770DA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 9382B120003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:28:42 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DCXCP8uj;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178522;
	b=NnIZuAEXfud5cu167ouF++j27r9Kxpb5jypmR1tDJ0ZUQ0Wqd1t2SbRUaStgTAwq/Tz7YE
	MtT47NdBzqGWAsTNF3dqKeUON3TtsdTjqZLX4IEHX+h06nlw6/E8y1qi2l6JMmSWZv2ngD
	i5ygT/5dL8G/0/Obz9IRfIbQL/PzIks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gnbvDo/tYjqT4zhKAQUTyTr5WH/AIeh1LJ0vFBDhpk8=;
	b=rUREOVeYnFNP0o01E1CDndMZ+2NshZyFzOtl51CJlJo/HY5dFWZFElR5J8iC3b3HmoFxk6
	1CTGMyC1tNi+YNmsh0U4jz4HJBZ+Nj2R8WGgOfHgaqKKnCNB7en8NoKSGm7y+HLLFKsYZQ
	m42lroEsv7GCZ84CW7kITgsIY4QWsQ8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DCXCP8uj;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB1966143B;
	Wed,  2 Dec 2026 02:28:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA29D1F00896;
	Wed,  2 Dec 2026 02:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178521;
	bh=gnbvDo/tYjqT4zhKAQUTyTr5WH/AIeh1LJ0vFBDhpk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DCXCP8ujnQaEdpS71YGBgqWkR+vY0Ek5n4POfZ7TFIqdf6K+e+GItPWMwwOMT4i1+
	 ImSz16hJnnXpDiqS/3o1Zs+Msd/emJBUF6MaBVPpqRxmByFupKaZ9r1zapPEiHI/G1
	 GGo3aHbpoLkoQJszVWE0axWcr8FDlc+EFe3fwZkUH/EmjUCYR+EfXXB+/lQohcZjpQ
	 9DUY10GawWrKSaA0nsThiEpBUaHlVQ3+9OMr+3qOTMCFdShZq5u1Td3QFHQV9kvhQu
	 PAA0yAZRjkZ+IqHAdOiiyHtWH4abj52qwrjBddBIJe4lbkto8cfWazXLgl0VDGj/uW
	 cm+ZXlc+7qUTA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v3 1/2] mm/damon/core: expose damon_has_probe_weights()
Date: Tue,  1 Dec 2026 18:28:30 -0800
Message-ID: <20261202022833.93546-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202022833.93546-1-sj@kernel.org>
References: <20261202022833.93546-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 9382B120003
X-Stat-Signature: 88qn8871xaesdrntqbpjahuekyhex35n
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796178522-452482
X-HE-Meta: U2FsdGVkX1+a+9ndYW460LVxBfYwQIwRGrpmtGI6rGb4n+fRK4RHtmT9yz66Pe+w6NDrUXMjSF/qvw3tytAAj348W98cUYfBmZq48Z/vPm2siMcnH5C8vb57K16ltRnumm4A7M1fU/TVFN4mBjODLDvseha1oGlIm2yIuatlWwqwI2dGC1gLdr2TpwjEsxKYxb27S+hvd/d50eKi1ZeDeLYQMtQQ0XISTW4b2wVECS6ly8S0eRXxMBc6zZCMPoMloDPycC+5Ta92mr5guoXMo62hOVcOCzLPEcwwoaTOByXFPkxiRPpjOUvCzTmbdCcDTZE4QAfmcIqufgdBGEawaiMwwM4gJjwnAS+L9IRbOzF4uAW9B413pUO/f0fhOT8e72gRxi5LLxU33pKt0vGt0CDIHPsnkkUincUYgVzO3AshQRSDjIsVjvuusJGSwUmjvIzn95yjuXlH1o8p1AKWTaV9eK6AG2dM1tfX0R2GSMk6lbjWtmoP27DtiZyruAfvAx8yVEGvgx+Tc7yhzlCZ36FkvB3ZR/XR6787PkzvsRirt/qQLSGKmL+UcuAZ1Uya/yh1LtjVMPRtK2px+iRgpyFgYgLCQy8jE/J1aP7NE72u7WkiAaEE/r85fiJr8Z3YBiJqEJjpJh0zF67e6yANodVzqU7WONp7Q3pbbPf6z3580r0t2yeDX0Ee4+VP0MfMymuuZVBa1eLIulEryxzkc57onkbyLjCHaZ+9LJJ1Be2dnUVD5PmblnFeL5jrCbgLlbxNHtwvZbB3pb+K/TVM1slANcr9fMMhvgSKyCd6AItmIc5Ap8s7pHhf4COyH/LF9THTRWApxng14V6rg7z/y3D3oyemxBCy+1OKi2h1QrTTjdFwf6KQEvDWCOJQ9NMaRJAUqXrW20Bu+V5sfMFEHrcnedSTw82Ziu7VTMewtz3DOsaa0aM+CVZfXEh3m6NQjsgpAICoR8RaVOhW6Yl
 /FUMegqx
 c7cCDReub2c7zDRXC/AQohntTCbn6X2y9bXiZk4Jgg9Y3Vdn6bO4KJEtG7gOYOiqpPjWtP97cJ++sEmDAFILZ7tiT9YTQv7W5iBPcRMLgDzi/TPZxZ4mXU5zluu5ga4urGvEcZUGqI4fS5g2hYg41dDVZfnzlyLz/jSNlyg6Gbv53yhIKdBLvPYM860U2rUMBvhTQJ2r317NCndDM8YrjnCwQ6zgxhFbsQkpwKqUO5QWIbcOD20cuL1PAZiXmgen52iq7dHXki0nNafkETbzpl2tAGWQYwr6OurxYmQs/wZ2EpkrbyYRKUgvy+ajWFwRVigWtD+dTp+FIva/zqsP3o4ad8fnOQPWOJ90mn0tFwVW05pFAlZ/DjRZJ/YX2CXmrmbgOkxK1lt+9U3GbKAWngpuU+ldbWFZqRqLy+8BenbU3W/1inGnkR/ja4csveFCVUuAv3FL9sHx4xagW7jJoOuMUyf5tS0/9HcBaq3La0N3qd+cOwappedlYmL14V/TrSV7n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a DAMON context is configured with data attribute probe weights, it
runs in attributes only monitoring mode.  In the mode, the traditional
page idleness based access monitoring is turned off.

Users could manually do effectively the same thing in more flexible
ways.  They can use a set_pgidle probe prep and a pgidle_unset probe
filter, with flexible setup of additional probes.  In this case, hence,
the API callers should use the probe_hits instead of the traditional
access frequency counter (nr_acceses).  Some callers such as DAMOS quota
region prioritization score logic would need to be aware of the mode.
There is, however, no core API for determining the mode status.  Expose
damon_has_probe_weights(), which is effectively working for the purpose,
to DAMON core API callers.

Signed-off-by: SJ Park <sj@kernel.org>
---
 include/linux/damon.h | 1 +
 mm/damon/core.c       | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/damon.h b/include/linux/damon.h
index 45c82f536da5..99f57add0106 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -1195,6 +1195,7 @@ bool damon_initialized(void);
 int damon_start(struct damon_ctx **ctxs, int nr_ctxs, bool exclusive);
 void damon_stop(struct damon_ctx **ctxs, int nr_ctxs);
 bool damon_is_running(struct damon_ctx *ctx);
+bool damon_has_probe_weights(struct damon_ctx *ctx);
 int damon_kdamond_pid(struct damon_ctx *ctx);
 
 int damon_call(struct damon_ctx *ctx, struct damon_call_control *control);
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 2766ebec0150..47295ac44408 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -271,7 +271,7 @@ static struct damon_probe *damon_nth_probe(int n, struct damon_ctx *ctx)
 	return NULL;
 }
 
-static bool damon_has_probe_weights(struct damon_ctx *c)
+bool damon_has_probe_weights(struct damon_ctx *c)
 {
 	struct damon_probe *p;
 
-- 
2.47.3


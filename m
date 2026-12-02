Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99700606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKoAAaqM
Received: by kanga.kvack.org (Postfix)
	id 9FB266B0642; Wed,  2 Dec 2026 10:15:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CECC6B0651; Wed,  2 Dec 2026 10:15:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BD7D6B0654; Wed,  2 Dec 2026 10:15:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E62A6B0642
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:15:34 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EF867A7E35
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:29 +0000 (UTC)
X-FDA: 85499391978.07.28DEFF9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 5AB9E80004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:28 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QKoAAaqM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224528;
	b=wKlJM3UJWoYqGCZOUcK/2XaaVU17dXrsQ/ezf0mSkhG9TdQUj2rvWAx2bht8J4ol3LWVpC
	t+evdnexAFTbIjD2sp3Bu+k21+GMXQNJJ74lUKMGZb5Pl9fclV9nilHd0NgishT2u8ub0b
	9WxeZbdGTo1jA656SqAV0YeFjMl4ODE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224528;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	b=OYDJ1t6mnP/A/BdFO4ln4FsHSqWfIENbG09jx8+HRmcXZipjQ772k/TGtDTFv4khQcDQ6D
	HIiOC3duJSp20nBlnPESieSpe/MKRjs5P4SX6zEzhfvMXYMn/X+YKVOKuUB11nppnifsEA
	Pl8TY6i62K0DM3nJu1spIDX5wrux8zg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QKoAAaqM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A553341AFA;
	Wed,  2 Dec 2026 15:15:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5B21F0089A;
	Wed,  2 Dec 2026 15:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224527;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QKoAAaqMjPVqp3hjR21u7ghOk0FfI094AAn5hC1hXXJd/XimB0bkuAv+vBnWDOcbg
	 EoWMcvVbTFzHIBZevKsopnLaYhoyAmrqH1Zj0LqBRxl58F6+Vkts3iUTIG8KM2wU+F
	 91nGsvLMoLvC3pGqrjO2x17KSVNBQ5ES+pWFK/SMf6ja8W12fGdCF2OpiMwffFcp0P
	 /dZONUG/eMcGWnpR6s1wXZ+pT9bEpm/gXiJRXEy4475tjYQ6MSNfclrQ5s+6BOBp3n
	 V5ywkw7gYem25VLO6aSEZnbAickIpRaYTjP2Awsc6QADrebLuLcnJIr3vuIfsxAcOT
	 rveDmhjrNbD7A==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 3/3] Docs/mm/damon/design: update node_eligible_mem_bp for changed behavior
Date: Wed,  2 Dec 2026 07:15:17 -0800
Message-ID: <20261202151518.618069-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202151518.618069-1-sj@kernel.org>
References: <20261202151518.618069-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 85qwqzkx13ixrepfp66pf3rkpqmtewa1
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5AB9E80004
X-HE-Tag: 1796224528-708238
X-HE-Meta: U2FsdGVkX1/GSkP6autmIPv5EoO5Jh4NRC81cu1SOlFyswT6J13zFezI++jcYCSMH98VVCMnIGgRw8dfcqH/f7Djb2hpNKjDRMxIAQdolK4VsQycREdYQWpzPKcg+JABc+a6Tt4K1Bs0ZXPUfmji6HP/h3FX8ZWhv2078vTXZU0ZGndU+GIPERXu22od9CMUdeWihvtdXoGjxAHeWGOoKP6gb6TV984IbWc9lIBVVfWZjZUlbFKfabuBbmAGHIqWQ2Txwy4pPhzAE05X91hebfJPELm1C8YzasYCqm2IoGiUOn+NymdOxE5E6ef9EN0d0nI/2D+7EKKJcmNK8A8KI4irzwYoyK5jUHIApqYRSz5+vk5cE+ofkuIJpdTTuJYizdpjNruB0ZzK71mB8J8WLUAnXnl7VgkXmkr7NtwOD46qMq/OwKxUz6EaRIQUkwKmbIe1I8BKNS4xG2nFyiRNUSqGLgsMnCM2Ll/TNFI0ThMeEUWobzvMWYTGNodwZwBppAQNKExR1pAF9HeNk8FnzXe7WAxneveEHqj21rCPLZDMjt8t2KsL1K0ycNmT88mJqIVkiDSA5K9Szk/28EufFbB41TqyvMICzZcMALGdIYi4KtuyLo0/NtOf3ercErW4r8VdzeKlmsrMIlPEoKllI2P54UdNsQRj5KcuyNDrvakzyd3nmABfoRjtIiQoe0KayG+OgjEiMr8v2uvV+xQb9O9z16hD9lT4fuHcqifBZpwSFn8vSLEUQm5h8jVnW5jWIihPA1zY2He1eeE2ivf3LOTQJUzlX2Jj1+IpsP5BOjygX2onem9ETq7b+aMgZo6Md5vfsbv30QNqxDEFkTvhelD74Pl3BMp+Qkgph2SbeGgYB9jheOGku6uikKQH/i99eRvtKn9eBeC7dve8ABGHyEMum+K/8yoGS6r/uzIH2t2OE4A0gFJt+df+pLtvl+WvZ21I0bqOYB/VDJsG8l8
 shUi/Bng
 xIV2JgjNNbA5w6xjaA++Z18FNzIfEAYCphlUH0D0otsaiZo43uaT+2VKeZtOWkLgImJNY2SnGNFYTVFueVuDDy1ObEpB88HCG47V3i2+Ay4DIR64ReTK+EYtasjKI7ctj7UEVDp8km7dcpVgKt3G8pIz8lBb1mCmOLR9tGM1f25Vuq2HomdwMLt1bzYhbW6oVGHzcaVh+OrlgIsYA2+gmL/PqkG7wAXKkwFX/0n5VL0mLAhRqUYIfJx+Z+sCp6O1O5wt8hpFHlZJx4oE9/OfCNXKiHxhwk2fLTnGKCB2G1dpD4JDMTbD1KEOkYPvE2kSd+rElwvYZPOaeDODEv4eEe+qTCT7su/beZ9L3HWAcfJsSMsJ8RkDRSt8RHxN0DRwvvCEa/BtCIGMzbyO6YaeGWT2kPNAc7S0vGxsBuMVmti+qu0Z7IoaHIbtQ/mpSkouY12h6H2L0tMYW2hmhlFf+UE7Vk4ghED8FbQDEQKiZawgvaqmQkzLKLmlvoPmTQe8iR2ts
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS quota goal type node_eligible_mem_bp quota was accounting for
regions that were eligible by only the DAMOS access pattern.  The
behavior is now changed to also account for DAMOS core filters.  Update
the document to cover the new behavior.

Signed-off-by: SJ Park <sj@kernel.org>
---
 Documentation/mm/damon/design.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index 70baeef7ec91..5d383fb7ba4c 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -774,8 +774,8 @@ auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
   (1/10,000).
 - ``inactive_mem_bp``: Inactive to active + inactive (LRU) memory size ratio in
   bp (1/10,000).
-- ``node_eligible_mem_bp``: Scheme target access pattern-eligible memory ratio
-  of a node in bp (1/10,000).
+- ``node_eligible_mem_bp``: Scheme action eligible memory ratio of a node in bp
+  (1/10,000).
 - ``hugepage_mem_bp``: Total huge page to total used memory ratio in bp
   (1/10,000).
 
-- 
2.47.3


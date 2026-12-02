Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0652606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:30 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 097FE6B0658; Wed,  2 Dec 2026 04:55:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 049206B0659; Wed,  2 Dec 2026 04:55:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC7C66B065A; Wed,  2 Dec 2026 04:55:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B7B816B0658
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 44B52C025B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:04 +0000 (UTC)
X-FDA: 85498584528.10.B0246E8
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf11.hostedemail.com (Postfix) with ESMTP id 62A8A40002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:02 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205302;
	b=eTl/h4PDsrtlyOh50kQMRfjTfl2TeDHPl3Td70WD7bR6d+q0A/lV1O5c5QWI3+iWhJbYpG
	a9EWEguUbxB8buyTeuTCkc7ZC/eprOlYiKHKvRGJDjodEFApTSwMAa1YYuMSggTkY5myU9
	NhvTha+rW5l9jZ037zyHpU/YwCid8m8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205302;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LhpGT+V8dcamTZJYtgXliKND0+4+4cGaJ3/2FKa1vHI=;
	b=BW3PrSFiK+lWZEIvBxdyhM4tLHU3hTOtFIpYoWz91HCs3xko50gMuaC1Rb+0FLS+vrYvZX
	WnWYnLJMt+pCYsyt4hdq+MfVK9TVJbTo9ypcyeWPbZtNjniUMqf68rjC5UEmJ0HqLZG6sI
	DmosVMX0FcDg987ORQEb8ZVS4KekZGo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso5976658f8f.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:55:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205301; x=1796810101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LhpGT+V8dcamTZJYtgXliKND0+4+4cGaJ3/2FKa1vHI=;
        b=HjDICeZvFr4nTEInj0x5xO4UcL3jw4I+Tm3COdIzHrRy/25h9ZaCf0bEXlyStSJ68M
         m3JtxYhyADoo7yac665SM4qI2d3KQ70iRk1lloM/g+m+iYvI7ucaBm4s0I1nIGIRj0+f
         6NqwiN8b8BaWM2xAaE5AmvkkEYwDxd2iH2V3mNxXJqeJ4AL04KaKxdzTFpBVCGoH50Og
         cBuz1340g77vfXLxwYmULboS5vSpgDLvFkpPMUAt1PWtN8knWaoyz6i8TO4FQTppPsAY
         SwITevhDjiojSKX0Zh69NQxEU7YnxGJB5SNJesWl8o0GTjpDdulqdFnjkv1Ns39wieZf
         6knA==
X-Forwarded-Encrypted: i=1; AL+hErEuhjxLbVEOKS0x+dhYfKVPwKtF9fapHxFAAluHtMjnfu2BQcNZhRvTieeKiicxxrXvEWs+X6VY3A==@kvack.org
X-Gm-Message-State: APuU4Z/2ZCfZgrvr3GLcmFvLGJdh/ny13QN6vbbHGxnqQE9Rq5dfFBYp
	2hSpHjQ1dgsfwgJJIyQFhGKBX254/vezRyjR5FhqcdyuIufKnKyTmuh3
X-Gm-Gg: AZFdTZcn0eTai1ESMnh8cy/qgyaH4QcMah53kdOrpQv2HwOJQaRUPJlXJZS933ljakJ
	6Ni5mjezoIQB20HBantgGjQMgeLPsvKnHCZ6MmQCOsqMqqLUpLb9AYbexdrMpUXStRnqpOEg1XU
	8IWNq9XXO1uxbVjO9EtBxbqF349jskZ8zDmepg8JugaHjp4REsNFjF3MSavSlQsRIGvftOinsPO
	ulZ7Lf4QZm+oOdI1DviYp1EevJgB0JE2EJ54M1THos4K4o9BMFKin8qcKYYSZk35uIVWmqj1OvS
	iiUa8Jx+5PpovpzScesaQsfbhe6eaLn7lgYcjRa9osSL8Pio8TBku3yBgGagDxVUm7uMwuEH+iv
	59VULOlkJNEyEeMTuVrsVdW9mbM5bb+2NbyeerKTzn/PpDo4vfD6+i52fCdN4wDyBqdI5Ht2Mil
	ccC/RVzznaeN5mlpUDVcruHBXxfFVE2eT++JulYKrm3DivsoPM89kzR1SuNvbEc6QRJquXRXftu
	H0DZ5z2qNcycOz2VdlIGm3tW3lLIAybtxl0pnPkZ3x7mKjJR911TxkGfC+q+G5xCoT5myUkfYBR
	COsLo2TZ9F3Zmf6pnACkPhaYdV3VochvvxQPToc=
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr281505945e9.7.1796205300967;
        Wed, 02 Dec 2026 01:55:00 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:55:00 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 07/10] memcg, oom: wait for rcu_call callbacks before retrying reclaim
Date: Wed,  2 Dec 2026 10:54:00 +0100
Message-ID: <20261202095450.296675-8-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 62A8A40002
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: udhtbzmd1sw3sza4xqqxjo7me1pg87df
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam: Yes
X-HE-Tag: 1796205302-997231
X-HE-Meta: U2FsdGVkX1/mamu5vaCwIxtsTYtuYAA6300EAyig1tXj7y0+LV602fUh9Sw7N9itE4ky8hignfe63zNO5IVVGbUSoR1hPiMzUovBpGF9tMk52IVRLyhsNyO/74Y5QMIbykaiMJfwVU3p3SuMYwqF+OG1wcKFpGL1SK47eBUjYJC4AFu8iL+fA7HmBFFZl2IJeWDHtVhwWBpIsZpgBdl5cDN+6gOJZb4hgbjiWjwvEHbWrl/WS5dzRzA79pxFq6rPSIrFYQjJaLUiPtvcWh6HeKiEGl34UQ+7OcrrXFacnh8ZqYcppL6q4dEJT47bMBW1D2jArNDOw8fLveSiDr9w4HAo9D6c5TtqSvWXcMjNnbXzTOIq3FK6EJ9MtWujAVk9CDGxA6UHKXPJvGCtOKpaOIVzhWLEvxk/CQi4dgJVdc/ho/hzsM0p1vqKWnYs3YeUJUWX9RrvJbZZiV67viYlQaZTWXvMkLPAB46k8/kkPZ+wmb63gXyADvfljbarCsAmDIf/h9g9Vn0o7+p2qyWIj1bjt8rqjbQEnKNk/EarVntiuACNn57UHXqS8LJL/aPaDG17gWI6yWBd8Lo4g+AThz5kY73rt/s9BWkQe+Md9Hw7y69Cn8oDCp82SqhbS1KEv9I8v15dqe5sXVqrDl5ggHhnkrg7ShFnJZDhVjyKuxF1bL8bbhG408RWQm+bOMlVjfk0sA6Mksq0va/c0LvGN+3QPfhvk3m7GF+yHc/wFNwJ0m6gNME8episg1jfruh9+iZqHIyDIizZpnaApxFSBScLXtBA+dBzQh1rp/n4tenL5LA15vnLpFZrfUiGHtYSVFBNWzcs9giE/pCWsh7A0jVxheLc+aBpqE1C/ABsAiTC5CNCpLsfV/hxGXAo2bhN9jTFcnTpcSxa1idnzJsqAmm9hErxsKzvOfmaujQU3D6MUgloUSwKEVxsnAhnq+mcMNMgb/14lyzWqjoIpsK
 b5WqsP8T
 qACQc+gi1BKSLZRsbq3sotf0Wuk+KtA8iOT4P+PgyIRB+xEfwR6HD7poQlK7gJQ6xX0Hv9lqXUGyidLWZ6Zql9mk2k9I9m831g5z1nMi5vF9bFFG2x32Yc8IIghma+leNK6KSZWa+wtdtr6yJKgBWlBUOa2CMbHBwn/UoX9KJBB8pCHCdaPr1g+ZlR1I1I2lIGcjjKpPesHniD5x/lPRZYpYT2tWY1fZiRed68mmhsXzRjbgGvuTOAiKyJ/nYejS6nbVjYkPR5sNlfaisn6R/+Bk0qjtwi1EkaTp8M60Eaw8wfAtVVYDp+5QcHtjESm+Rco6dc3to+osbqUMhtFXO02KIKnQyg5aynPLGjz/qAoeSsTfGq2XpLiCjGENHgXqjjGaS0b0sIcbxWjdH+sdJBnFK/pBpHf+0h7fkNhXTwvLFTlTwHgB9NGDpwrcEurMUZ9/q+eHlY4p062b++ysU+1EhwPXLqF6Nm6YmpQr6bNaL12VIVWYnDlVBNSF5Tmwh6AqBgeCf+vBBpk28I5dRs8req3hRn0OoiSX7heAuAn5Y1l7jIUhbzllGjdpibdmXC+anA7Jq2nkuCHK+zLeh2ufTm1btf0IKomLpQx1FptO+K+k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

In a memory cgroup with a small limit, the OOM killer can kill a task
while most of the limit is taken up by memory that is already queued to
be freed after an RCU grace period.

Memory that was passed to call_rcu() stays charged until its callback
frees it. The task_struct and the credentials of an exited child are
freed that way. With MMU_GATHER_RCU_TABLE_FREE, so are its page tables.
Reclaim cannot free such memory, and call_rcu() does not throttle its
caller. So tasks that fork short-lived children can fill the limit with
memory that only waits to be freed. When a charge then fails at the
limit, try_charge_memcg() reclaims and drains the per-CPU stocks. It
then calls mem_cgroup_oom() without waiting for a grace period.

Call rcu_barrier before retrying the charge after unsuccessful reclaim
(slow path) to reduce this potential issue.

Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 84f4a8fd4d16..a8dd933273c8 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2800,8 +2800,11 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
-	if (nr_retries--)
+	if (nr_retries--) {
+		/* Wait for any potential call_rcu memory freers */
+		rcu_barrier();
 		goto retry;
+	}
 
 	if (gfp_mask & __GFP_RETRY_MAYFAIL)
 		goto nomem;
-- 
2.56.1



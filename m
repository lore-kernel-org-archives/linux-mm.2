Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AE2C606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l2KYVK/U
Received: by kanga.kvack.org (Postfix)
	id E960C6B05B1; Tue,  8 Dec 2026 23:46:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1FDC6B05B2; Tue,  8 Dec 2026 23:46:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE7A96B05B3; Tue,  8 Dec 2026 23:46:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A361A6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:46:06 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 199DD1602B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:46:06 +0000 (UTC)
X-FDA: 85523207532.07.C28EA66
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by imf20.hostedemail.com (Postfix) with ESMTP id 38BCB1C0008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:46:04 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="l2KYVK/U";
	spf=pass (imf20.hostedemail.com: domain of 3Ct0YawgKCIc34p6py3orzzrwp.nzxwty58-xxv6lnv.z2r@flex--stevensd.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3Ct0YawgKCIc34p6py3orzzrwp.nzxwty58-xxv6lnv.z2r@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796791564;
	b=LK0Nrh59qk+YO0xFZssJR+fpt3cDHQFOsbePaoVGFy93dYemGfcj5oQMcJHiy8J6He8ICH
	okk3lZzYQdKXxgN3hNAgdNTJkGgkE5fzfv0lWOlTTTknNhQkCiFtkc2F8onbcFeRkkTwyF
	Upe8JlDReOkym+kS058jWTtObksriig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796791564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f5+2gaGRQksGqsYj9BhOhjSX/rGVo0jJlww5yXDal2M=;
	b=lT86k6bb1im7nliGsu8hXbDmK7OQG67o8UUTVUSNGZ51jeRgA4quBRRKj6YG0dhPRYXgoA
	ikPKT2GN7TE1GKYTNdSDA35uud7EV9rbzie8GOnVHQWckASaQ6cXAgxm1XgEHTC2/CZIPv
	k7rHG+r2DpLrjCKJn16COB/Z30UMIYc=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="l2KYVK/U";
	spf=pass (imf20.hostedemail.com: domain of 3Ct0YawgKCIc34p6py3orzzrwp.nzxwty58-xxv6lnv.z2r@flex--stevensd.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3Ct0YawgKCIc34p6py3orzzrwp.nzxwty58-xxv6lnv.z2r@flex--stevensd.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0e191so664515c88.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791563; x=1797396363; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f5+2gaGRQksGqsYj9BhOhjSX/rGVo0jJlww5yXDal2M=;
        b=l2KYVK/UgSCJTSte5HgqDoVb5RE6SCzZ044cQHSiqy/mpYM3JEtKJiuCu+AFeZnrl6
         VAvfyNCsLofVXeABdUjaUzxVSVeIccgFqsFlsAen7aZ7XMAtXhX2wdz6o5x4eXy86dat
         j2S8ixQNUjX4p9J5v2GbuNnVUaKN9+GGwARzKciczzd7qkVzEWd6AK6oq+n6XmtPnUQ8
         jo+qZxH5lIaStl3AStAGGDwhvPmUHYs0kQPEtunqSvydD2wKvyPyohGgDjlu1M4J3RF4
         Gx18VuVtn9UnvIg6H02tQaG8qiseaSyWxHztnO8dyodLiuxVUnJiAQ5WevNDgHC0KZr6
         LSOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791563; x=1797396363;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5+2gaGRQksGqsYj9BhOhjSX/rGVo0jJlww5yXDal2M=;
        b=wiFDuiz+hXhdvsqJC91wRYUgfGYPi47mwiB2K0G3UPqzBTEPqJUbqjuZ9j+Yz/zbcl
         IAgsFHvpC8gJU0ZToAFfTzoKFCA7+0lSy9mOe9a4P8Q9T3F/Jwl9H1BxzcczFX+Wd9j/
         Mzt/fnnSKtky6Is9TsnjsT9A/T3A3yqEpAfNxwdeR6i8vWC9ffxdUVKIqioMgrD6YMQN
         gaqeVrxSwCTShyUPnlKWFTiMXXjY7SfhbzcEKykK6bmgPKdBm4JY1kLI9J1Hq11//d9i
         YpBKksTZbpw05rC3ut+B3VzWhoAj16kF4efpnViJJsq+RaEwBa+deKfz5PbEgKrcmjX+
         thHQ==
X-Forwarded-Encrypted: i=1; AL+hErEnEZnsprbFy2iXvNTocsEuR4ESn6tOy2HOnc7pzZi3UkqBByjtHnw31JAc3Z8K2UfsqIZbkB1xig==@kvack.org
X-Gm-Message-State: APuU4Z9+6UpejKu7iw5b2f4jfvCTdPmqqKhAu04Dv3sZA6lp2JKJD+Zq
	guYhaJGkWYx8khoo3xmDjbrDW8Aq0/0ZbE7BYyVqCijfwYYk+w62Ae1op9ddDErPT7A/i89kdBV
	Cz/6SCbaVyluYKA==
X-Received: from dleb11-n2.prod.google.com ([2002:a05:701b:424b:20b0:1b5:75d1:3c1e])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:4206:10b0:149:1feb:6da4 with SMTP id a92af1059eb24-1b5fe8bd535mr1190438c88.32.1796791562502;
 Tue, 08 Dec 2026 20:46:02 -0800 (PST)
Date: Tue, 08 Dec 2026 20:45:40 -0800
In-Reply-To: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791557; l=1057;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=qnw6hf5s+viKpZ1o0mopWWJVuZVuCg26a3tX1sZrpdY=; b=y5pvr4nsptmK9Fp6kkbBcoY0embQKSypeBWMmaquR6CBBIKVjwoociODEQLJNpx3f7HTN1cZq
 95ISr7684G2C85YsbfCCwUn4TNi+1t2Wdp5VPZgMThG3PsyVPkw0HFK
X-Mailer: b4 0.14.3
Message-ID: <20261208-fix-kswapd-v1-1-21028518d649@google.com>
Subject: [PATCH 1/3] mm/vmscan: add early return to kswapd_try_clear_hopeless
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Stat-Signature: qj6o8u3ku8bzhjyu4iy95wrgthgabi38
X-Rspam-User:
X-Rspamd-Queue-Id: 38BCB1C0008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796791564-508992
X-HE-Meta: U2FsdGVkX1+gPaZLipPenvL0d7b5yHZl4ioGwidMNPxw4+6uVdvDAdm2oqvZceDIKphSabPMyEFWjl771G2sqE5qYGP5kkOQaewAj9cPZn8uIWyNtPqPr0MAu3+EouWJ7nfODJkJC+nz2GWvyUaG55SI4Z5fPdaxPmdvHW2GeaKAyvFvf0v/C0ANreq42pGC9JtEZQHn89bQLbFqXIr3V0dOjTsOdtS2euCoZUevbljxeLIN2vvl4nXQHlcFDcvJUYMs0KW1pd8GeMPIk21sfD76EyheHefWy7mTaE6VgtQ+LFwf7bJ+kD5cs3nAGFrGivSHBM/6idDr8NJxYpvXGzALN0xYxuStcGUrM6lPeS4LYr0CADbRvsKWo1ETD8vo6j/xtz4BMS3Di3+PDN4TvAOtDI/P+nLEsa2WeGpf7MjWxl0IIuqO1BrViRY8GeqaA1XdpHKiKEJeI+9o8XM8oJTSxfK9/P0GzExZEZSTo+GqUkEWORdFd7g//Ic5TBtN7fyvp7GJvgKe5x2uzjRyPjRBHVATT6wjlcYc99w2swdXwHwOyOoUmJP5qGpFye2ul5vvtUfYqojc0+PBfXqVrp/HV1Qe2gzM8kKN3wLfi4T4NqD2uNnwOUpf43CbdbiKUV1EOtwE3icItP+kgKAguGJHqvsY3YzKimNYIBiG/c7nTiyrSugA5crXProwdzZA86FvMMhvEUy/jq5u8d457HlvE5J2H6J/8JkqUBPGbbJPsYS7j1QMdYyfcS5VBOtQfVd020Zh7YrUktKFq/T8QXYMzcDP4SzrObbi+zXbzrOm99yLctP863yMfwxjUSqYSMfxD0wfk3C8O2pV6krR4EbD7p/YHMnQlvKEcGaGuvHsQyBNQL1XX47myE/4cspzPuIwRrOaBnGlqr03aindNdja4WhoWwzvmdBrVX///ecQ5ACZZ8tBP6178Aye0li1/qJrj+xUC1hbUFqLTQC
 /T4Rhr7C
 MA89fQePxD/hi3jrMOTYTEsUY/yGZh5popPMbMLXw1RzektgljgpOuBM3J2ezOkBmpoSgfV299GxQuzVtpYAmBxsvQ9hsZd7W1NZ5LjCvtq546dJQZei0UKMHnRriKn6vOKWfSeFsjbmfNQuKMVRaPyATSEOUtfxNRsD/einOO8eDUhsQYNlT4ieoKACBlah64R7UUdfFcdDfzwqOxN8Y2ewC98ylbT7tGwkP66dpst+P0tQMUtDUu6xPz+tkeoM9x01tyz1ppr+ScYqUHIK0rk2FDMYBOOlJn2ARNnBDu9onNhfYbF+i8rrqitPn1Z0f1EvfcHG2OIxwOxkeVx0sPUk/FS6zCIr9O/0AAfhJOkO62nzFwJQpjvS4qSNYtYWPb5Hu0tdyReuo9UCcs/xf6MUXfRDiT7fQ+gyKvppOZVQkGFCWDWYL7eChYjlj3L+3vPvOlVnyegBTXDViAO71YwVS2hXHjfHdK9OGs1Rty+Y7f16Sn6tUbL0mcEaWaFYl4Y1bsoTHehjF7+U59hAAc8w6V27sMELc8n5pLvdaRBSKDg878qfh5ppQ1LULXlqdXF8P2IVdGlV+f0pa77qXwm1eggXQr8Rnj8a5lDljGJi4L5VDAsIMHl5a1xRVJlZ2CPkGYefAYAdkCK9mTreplktfNPzuktrNhV8EsKSgECWlmLhSAtCZ69u40Uxv0VCh10VcpAIw48+s8eZp75vhzaJDhzrFJDTME4GJE7VgJxKb1/RS6MNr9TEXaahNTSzZdD7lOmFjaRqda3zxewDcIfUN/H5g5PtZ1NT2v+scgVp60ctYG0opH5iBeEJ6PObtVLIu8U+DuCxaGqSOF44BvRhFeZ9t+palXQbJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When kswapd_try_clear_hopeless() is called, kswapd_failures will nearly
always be zero. If it is, we can return early instead of doing
unnecessary work to decide whether to clear the state.

Fixes: dc9fe9b7056a ("mm/vmscan: mitigate spurious kswapd_failures reset from direct reclaim")
Cc: <stable@vger.kernel.org>
Signed-off-by: David Stevens <stevensd@google.com>
---
 mm/vmscan.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..bdd34e96cf6e 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -8149,6 +8149,9 @@ void kswapd_clear_hopeless(pg_data_t *pgdat, enum kswapd_clear_hopeless_reason r
 void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
 			       unsigned int order, int highest_zoneidx)
 {
+	if (likely(!atomic_read(&pgdat->kswapd_failures)))
+		return;
+
 	if (pgdat_balanced(pgdat, order, highest_zoneidx))
 		kswapd_clear_hopeless(pgdat, current_is_kswapd() ?
 			KSWAPD_CLEAR_HOPELESS_KSWAPD : KSWAPD_CLEAR_HOPELESS_DIRECT);

-- 
2.56.1.987.g2ec0ab4260-goog



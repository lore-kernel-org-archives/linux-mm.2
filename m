Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F29C606A337
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ungs5AFy
Received: by kanga.kvack.org (Postfix)
	id 066126B064D; Thu, 17 Dec 2026 16:01:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 015C96B064E; Thu, 17 Dec 2026 16:01:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E6EAB6B064F; Thu, 17 Dec 2026 16:01:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B1046B064D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:01:29 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 071961C3C51
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:01:29 +0000 (UTC)
X-FDA: 85554695898.02.CF21FEA
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf16.hostedemail.com (Postfix) with ESMTP id 1B8E9180019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:01:26 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ungs5AFy;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541287;
	b=Xg5WijhZ5eWCrWUUDFXUixJiEuAB65LRLHDuYlxqtRqJPH7qMXbrxS3ugH2LAHPBB9oiBW
	fGLAhJApgnyWxtODsCLxk6Wt6+l7y9MUjZKy+bg1HwMw+e4IqIten9cckooXD1fTgCwRAO
	qBq1P/eMk6+Q//+L2mz/fGI4PAM8dPo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541287;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tkkSXKpm03KdBfgXZscZKQnndb3vvWJ6FBavvDv4FEw=;
	b=Ep05ZipdQRKOUh3rAicWb0shk1Ge6SMJ2Bn6TYsxzFUhD/IwxVW+4K4yY+yfhyYRrXnt0b
	YJa690Y3uTe9vEWWIY7Hx87o5wj0vMG05O//Al6DBepGnQIR2REf0lIxji6wRVoW4/qH9g
	Y1GDPkMpaNmGF8CE/RnDnlnkxQf4s3E=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ungs5AFy;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so7676835e9.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797541286; x=1798146086; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tkkSXKpm03KdBfgXZscZKQnndb3vvWJ6FBavvDv4FEw=;
        b=ungs5AFy3xHEoxhe5xX5Efz9sE1sDazZcrzBWhKzyma1gE+KulKtQwJWIN5dFnKzmG
         I1UzIK4rsc92DV0rQVmLWnVCHVfAM8Gf9V2iTv+dRHDkNuowT7wileomrZo/PkVttCKW
         /b59dINKqKMHwxOpCTCbVOliJOAD+C76VNJQY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541286; x=1798146086;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tkkSXKpm03KdBfgXZscZKQnndb3vvWJ6FBavvDv4FEw=;
        b=WqbdtmlLBb3PEk+kZINk5NlhwUTKHIcvq8d94kc5Y1xaTNgftdoSCBaLCb55GThTvR
         q/x7c8KayRwiq89toHnnXmug2lz1I1RkMvHEwZTfMt3Xb/QQJ3LlsM6QY9zJpbKZnjl9
         QG/ITSP4NyJnhBEWLKkQPgSt/2FHxrCLhXlsU+qtxtSwbD2zUUQoQrmkm8ccw3Q5KFLh
         zZPzmA+k4+XbBvCNCBGeJP4cW7chpMAlOX5pXzyMmPPwFZDnkJVoiRlSwRld7AmQi1XG
         sdCD9pasJehkQ1ax0qGHITl6O2UzCpB3VUdJlx3mVWd3ibtf/lQjeJu5HHhM45mjHNko
         FpMA==
X-Forwarded-Encrypted: i=1; AL+hErHlfBFpLe/JPdLyUiiaSxydarcM7RaOJ/nAxCFmSlSjIpqIgrHiDXbo+fEPkO44+PsGlfkOovVOrg==@kvack.org
X-Gm-Message-State: AB4q+uG5lkkS7bbi1+ls0FeyAlCl764WbxVPcLBSo+WsaM5r/79/cNdi
	qmkgOaIWVnmV0YjTTVUngpEymypsm4mCNmGUoNO7IxQ3pXbSVIfZ/TSpAILt2nEl3sg=
X-Gm-Gg: AZFdTZd9DkcKa/+bB5551zQ8ID9e8d/hsL0ybJTmOycviMVq6AWcpig7VYSqeQaYmqk
	MtU666QXcILmR10ddjWY+Ckj1TpT4hwe1GMoFKLf2lf8Eh9HXue9kXzGnZ1zvh1C2L+Nd+Cs8ly
	AJtL/Z42//I7rNQ66EZWR6hml6zehd12v1S75D/c2AXsx9JQEW3lkZLanSLJUlgOUzAPRlDKj/C
	4fXg0OKKddTlhD2mOQWHCCN5ILZ3N++sDW3Mdq8tw1MrpM3LNo1W4RSKi0fAXzhWTnNvJjhhg4O
	kWr4F5NKeGL0TEX45FI+B5P5CSmYuI3hmnaZQIsQP7201/1GkTlo4keVvWerXTK4F1KPPTUlZwm
	3oCisKRxBG7OUOeJLEFFG+9jOzzevJgYd3HnK9hrO3TK/9U7ou6UQ6NatNru0dIQb/eG91lopk6
	cPAjghE//yrGUzBFO738DUDsvHIg3PLQrWkAzeg/ZhgHxLTlHOSfG9P5PpUYi1S05kHHax2lfib
	WosrE2Qowoo9gl9EsKuMdOhDpKOhGBALE9bceuGxRqxid4ZaLhwdl3GXAMPTNDi34kS5zFmRIlm
	5O1cdoBS9RxGWC2JyYmDCZvf71v9+NPQ/8qyP0tS/nMmNK//F18jZAkFbN+rh+HStvoxHoASCjV
	9V19J5y4QGnc6J7//bqFSlQDflabJ5rOD+W5qnukeEiWvuK43pup78i76D+VblkXmfLCK94Nrwd
	tyIR8jxAb4IpB4e+Yz7w3dSunowILBF7e+OU++tfathdit6D84njvobbi9gnILRYTmuHRLnlI2c
	xT/rSXtu7Ht0q6sZEMvAzL28iZWO261Z8eCJwDQ9dUkLiUAlOA=
X-Received: by 2002:a05:600d:82d0:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd9e0fb8cdmr54240005e9.33.1797541285631;
        Thu, 17 Dec 2026 13:01:25 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm219806335e9.3.2026.12.17.13.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:01:24 -0800 (PST)
Date: Thu, 17 Dec 2026 21:01:22 +0000
Message-ID: <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
In-Reply-To: <cover.1797540904.git.chris@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
To: Andrew Morton <akpm@linux-foundation.org>,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    Kairui Song <kasong@tencent.com>,
    Johannes Weiner <hannes@cmpxchg.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
    "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    Barry Song <baohua@kernel.org>,
    Qi Zheng <qi.zheng@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Axel Rasmussen <axelrasmussen@google.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Baolin Wang <baolin.wang@linux.alibaba.com>,
    Michal Hocko <mhocko@kernel.org>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Stevens <stevensd@google.com>,
    Ridong Chen <ridong.chen@linux.dev>,
    Thomas Andersson <thomas.andersson@gmail.com>,
    Yuanchu Xie <yuanchu@google.com>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1B8E9180019
X-Stat-Signature: br6x894h7zs4ixy6bc7wrwkne86knx18
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797541286-730162
X-HE-Meta: U2FsdGVkX1+nyot9tFG/UuWCcfCJxpXAADMxY7u4dTdq36fXMpSQ8KI/VE0FsEKyahOhtN/ap/mRzVNLgXuZURmVfOJivAZIVvwP9HUjOvfGqnQzPvDZh0o9+gPH9seRSs67lHwWdFHG3Cc7f14ca0eQmlERzLPYVsarb/W/TDgjQi13slB+ttHewm+hBe4CWLilR/KSWKDcKSQSbzFbpuWIch3Dz0k6uVm4jOaxGblsXjdcN6ms2zCcUxcyD4pK5ErKX8zhkcYo4yNIVovehJ9HPx6sl8/90cqa4hRfW9bFn9C8CaPgfzXmVgiMtzXRbGjdxHL6vFdGmH4fXCi2hh8a3o0uFSz5flN62imeKmtBwO7r3RWk9cqQshrWn1fHwDQKEUWwPgjnV+ri9ADuJHnKlm8IepDlsWIi/L+KtyUm264PkSH8XMI4AryoX7NStz2EUu3qh50bQc9CFlnOPGpGemqI1cmg6jYE0dmbAeIOalSnYw1TaQRos2UlX8KCObguVy+P4lLUbMJ2k9sOgB6NjIVfIoIi9qbxaY9/iLJ5whBOte1DEOUxpSg5vwlv6Uj/iljcoUHRpezTDM1o6pGE1eEXP7BmhpH2mNcXCnCEtW5E7S49IfNuDiZhg33NBLGmSIxunuh5n+1CJLbMj6fvWGbRS2J2qnA2umjKWEsZTBJL0yjahifzQ3YWQW8q9UnhpbcborIP7bzjx/XYbgZermK1QzEgOKKfzjLNZpHuor6iiq2Gl1et8gPBQCjsUnPsW4qAulkp4BPMc+qLSjw8R6EOox+cg6sXqEBF/xfASvkc2agKpucFAsUVFt+Vosbgsw+YvD5i6BnBG3MZR6zYgttc4AXu7mwnDXPBxY0k6JpDLKzcw/JrR7GLm8DGTyVa46H7AmY6t1GZ6SMlirT9a55IsUQLFJS+mJjdSHEG3Z3ENSMK8Jq2JhMc2vw1jHWCJlzkD6xdKJc+1W+
 cb/kmnTs
 +1itGys08WMOqZLBEugytlp4BQL55KkPX6nrhS/n3X6w6M7lHVWqUs8Cz1AbLhNt3BF4guib6/Crd+hlkUBe3PoidMnKCnaARS4E8OATQWKuEkjdDqXd3fg4S+FCJTT0JVwYXSU6tNVheeJits1e4R5NVEwLQSUQVcYa7LnQvNQC11u6lFBPNhuQgX3q8BdfciHASFVsUZRwDT8CF97ukh0gMRBLzepY9e9mIPcRLWddj0VdUE/UeqFUqDYLAebecO3/DMjJkWSw/0rZsCTEKMecUpdSH8gNhI6S4NeVruyGKuD8AdEAO++mwLvq35AM3VIeKqC9UebdJGRCBW240ONyGpetZgEctMs8YPMwTZF5vjlTYph6MDrftkR+/gRi7KPlyUtAdALwg2SsmhVTU/vTJ8Zh11RL6NRBEJGdUv9/4jEp3NDaBJ8WQ40GZPG8uJTBfgEN+VXM29aXkNecyhB/6QNzwnko+iYtQg4kVLGDzIoL4JlgHhUpPf25CTFPXt88uvc75VzYHYs1at7RhQ6d7ldlZ4TBHMCPptWx/kZD7dujynHy7waMo5kBKkZxLaNX5ILjVNGRyCUNIPdqzQYFul7a7mGaJ5WPf07+IrCYp8UTZV+hxsd/PHskSKUGFsI0dYgLUNqwwJ8P9N5OZFMcANWVA9xBZUBUxZd6Qw7iS80DxZSJrmhUCgbclh7dCdpiHRyNp1N//I8Q/5NTRCvRQkr0RNeMq3k1zcYFubGD8r39UxIvnDHhH8kE49X2nXeMcELjvv6l3ngoa5ROS2mibny5efnJh8pUWW+a88yiKPN6e7pXcengOxJkOzXWPYbLOjtZwRzbvcP0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When direct reclaim has gone through all of its priorities without
reclaiming anything, do_try_to_free_pages() sets memcg_full_walk and
tries again. Only after that does it override memory.low or report
that it has failed. On the classic LRU the first attempt may have
walked only part of the memcg tree, and the second visits every memcg.

Under MGLRU, root reclaim instead takes its memcgs from the memcg LRU,
and the flag is completely ignored, so subsequent attempts simply repeat
the first.

shrink_many() only walks the old generation, so a memcg which has been
moved to the young generation is out of reac. It also walks without
memcg_lru.lock, so it can find no memcg at all while
lru_gen_rotate_memcg() is moving the out of the old generation.

This is not so easy to hit right now, but the next patch will move every
memcg below memory.low to the young generation when it is skipped, so as
you can imagine this is fairly important to fix now :-)

Fixes: b82b530740b9 ("mm: vmscan: restore incremental cgroup iteration")
Cc: stable@vger.kernel.org # prerequisite for the next one
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/vmscan.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..5bf826741bde 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5698,6 +5698,18 @@ restart:
 		goto restart;
 }
 
+static void shrink_all(struct pglist_data *pgdat, struct scan_control *sc)
+{
+	struct mem_cgroup *memcg;
+
+	memcg = mem_cgroup_iter(NULL, NULL, NULL);
+	do {
+		cond_resched();
+
+		shrink_one(mem_cgroup_lruvec(memcg, pgdat), sc);
+	} while ((memcg = mem_cgroup_iter(NULL, memcg, NULL)));
+}
+
 static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 {
 	struct blk_plug plug;
@@ -5748,6 +5760,8 @@ static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *
 
 	if (mem_cgroup_disabled())
 		shrink_one(mem_cgroup_lruvec(NULL, pgdat), sc);
+	else if (sc->memcg_full_walk)
+		shrink_all(pgdat, sc);
 	else
 		shrink_many(pgdat, sc);
 
-- 
2.56.1



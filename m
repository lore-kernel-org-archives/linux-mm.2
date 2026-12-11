Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBCFA606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=eDfLVIPM
Received: by kanga.kvack.org (Postfix)
	id 76F356B0607; Fri, 11 Dec 2026 11:39:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 747A76B0608; Fri, 11 Dec 2026 11:39:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65D136B0609; Fri, 11 Dec 2026 11:39:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 35CC66B0607
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:39:02 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A4EEEC0A92
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:01 +0000 (UTC)
X-FDA: 85532261682.22.D45586D
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf31.hostedemail.com (Postfix) with ESMTP id B0DA320006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:38:59 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=eDfLVIPM;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007139;
	b=ITYQVmGIMwGmqRmI6Cm/TGSI9GFeAzPzKnF1CxN+r+kJLyOyl5mBXWPs3U2SdJtF6HFilm
	d8Yv0KkZaqJzUgMjQB5K6xDhnObocldMG6mrQTZA/oMPQs2nVGxWPx7d1s14kWnBFANRLv
	JRAG/gdr0r1geIJVVlPB8V+9d643y3k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007139;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
	b=JZI7qi1ETf7f/RzudTfkXpKl5fCNQozKL3uWQ6fJwqt6fLatO/UXlqSjzukyHDxHtDIaTX
	x8QFgsIw9UjoNa68lIbSkZIBLrI3uITanf6YFt8s5qEf3/l+WnEOUcBWVNpuzQFb3qPFwp
	V6nIzeuB2xgHZVs++ytOm3ANJvTJYtg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=eDfLVIPM;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e0e8bdd43so6186511cf.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007139; x=1797611939; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
        b=eDfLVIPMsGsnN4xdul31SD3JgxYBEikcc+gecLQ3xARvp9aU8h4c4jp82v+BorhCXs
         yrYeHE3a6Hmbkt3upf0Xw3o9qUWDGHvKb0Jd+TsdB9LNrfsi7RLQTv/pA4inlXut5VUZ
         vt9V7XZ3hNberNKBHPmbvM2uO+PDUPeWojFS8koMhM010qQ6qqDV7jRAbLRQmBQlNxYm
         DfVLcDBuXbHpvfiLPhqhCOUvVOTKRh5WcqJ9xLANYH8Yp/4DfblCx41LN9du787CRcky
         95DTOQ0rUfw8Chu9JftJJqeOBvMgMrlR7Vvxw+AnfMoNencNUdgwFxmd5Lw4Os9oHjnc
         FiYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007139; x=1797611939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
        b=XTQlq5CczslMSefEPxPQkhxPmBpFPxaU0T4VRuzSxHZTdvTT1mbxe+kJxcG8fQTF6R
         uubVJNaNqIwkw2nUPZPgDHFElR/CzSZ++Xq4h/BTi2Cby58sj1D8n+a7lSD/I71dEdCM
         gL9Xmx4MTcyy2/4u4b2xnkkCOVQnT40JSKYkY8NFva/WFjf6tJO8hwR/KFC6N861Sq1C
         XPcDqt622EiYW0iJ85iLOMKJ8WJh150PZWqKsETbERJOFH464+q0cyucsA9tibmsR/zY
         /D5375F1e+P31+1fPCTSQZ1CzgGhVXWdyRr8nIo8Fj1C7JIwYniUCs23ChIgk/j1ZdyQ
         ik+g==
X-Gm-Message-State: APuU4Z9GDX378272UsL0/L0MiYdavtONz3hxXSRklcAqCecSVgwnvL/a
	rqvEYJZgpA99+HAek01K2ASpssVfdtxDErFTq0oHjvQxMZFm4frZPW373vEIPv/1jrWA57hcFjZ
	mFCLl
X-Gm-Gg: AZFdTZcqTIVg6m6MAcWfz6r7xpJqb7Tq9B9wlngodxlSIqKBLBmZUS8Bj/xvU3dqWJG
	mi3XxyujuFrGVD7bQzJ9dqoan1GOuP84N+79gxi2SsErHG+NPOrJkmW6HCh1qWMQ+sjmNJ1zBjP
	Jx+euwBJNtLwPZnt+GPfCtBTYdNNwcJTrz58RDqj5asKWKp7qKU1/K2J/G5Img+QStiOxCCtIWQ
	WwosmTnixd/8r7Gd0zvbK3tf8w6smJ11ARLt8gLLowgg7m2dCpHNnp4d3hIlgXpV8PgavzehTGa
	NMjhqsluVF4B+mlspkr0/8r3+PiXOLSafwf9VETlG37raREYuSiL3n1k+8soaYOdl8F3M6EjGIk
	Hg1HJB9jiN8bHlvDAOs98mtIGQA3owxIN9aCZZl41eyoQJdxrnhC3nqF25G1hPwIpYsfeL9md8C
	bIrThTu2TDzonUlhd++fPxbEl+xlICegrPnaLQrlANL47HOp2bbltps7tMUpvZ05GyXIu5pU1XY
	yQBVC+scCLIhb7IIFnc61Q2b2IYg7OQX6vxWPka9jAMTfh3YJWFleo45kk2tsT7ESQ04chKwFtm
	QJlxHsrsacjY8+lBtZaTxsu9y5GqMxet4fnHsMIAU91YPpfthHhHNfiOhtPiUGypecbSK+aCUbb
	lSuqB+lI=
X-Received: by 2002:a05:622a:1a85:b0:534:d386:fa67 with SMTP id d75a77b69052e-55e991b9dd2mr54338301cf.40.1797007138818;
        Fri, 11 Dec 2026 08:38:58 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:58 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:39 -0500
Subject: [PATCH 3/6] mm/memory-tiers: set the node bit after creating its
 tier
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1501;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=eubpGiRdeJYIF2DPcyDXGGsPxl9Tf7f/5GXMw1DpwHg=;
 b=TVZXXe3JnqGp+7mR0jtKYQdItYvShZVEvuJ/teXvFhaVt//YyG1t7pl3EoXHTODzQ7CWPVweF
 USMxoM8pp96CjNQXByljr3iAMOFoMQn36ysb1Vgyql8kxXcBjCSDa9P
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Stat-Signature: 43rz9t4trcj5tx93cbe8kdk6etq7zhdg
X-Rspam-User:
X-Rspamd-Queue-Id: B0DA320006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007139-142095
X-HE-Meta: U2FsdGVkX18yJlOlXyXbxqkULsw7YZq1d+4uDShzyqJLaWFTEx24TR/xktgbpiKYGORTvy2JwdyIQfjyxKfCXWTM2z+xJFOevFriDf5jCPPGPKhiZBsctvfEc/R9HPmIqgU5prv4AuLv1AgouLmRq4BoPMincqefh0r9oUq0jDDT9I5oDCs2K7qrqRkEiwzvkBjbK1ro8gKhOx49fCGC4N7TNhR2AAVMVDue/1ElHcGDmPUsQ0/kNxsxm4xUw4YdvYv4/Be9NBn1T5k2R51Q3kRu8DiwVQzEa4ufeo4+2xwdaPOoRnRm9ch+kBC4Niohp/obkGGS8yiq2cbzB+eKdmyQd6eip67udjsqpB74my2hqlYud27RHXZrYqUpq+e0NTHTDs2m6w9pVaTHDttntto/6KxUgn9EmjBg1QWGJfxGViSZ+8k3FTGrO3jJrGlvHV7HZ0ZTTNXSMOuysfw/Q/AUrlCqrDNY/w/c8zgE2piVq+SB7Yh0XgNkH8R2DHWSbce/1r8VJJ4beXP6aHQiXaitqe3BDrpJ1POfhO6BEjCXGU08St1rjnLjyLVGCI/VErqjCy5O7qvR5ojjdBy5CYqBIOBkpgi+j+NS5pAwE8D0uy0JB9F/IqhKMaASocqltVsjPmvMwsHaVuqmdBpcX36cxYke64PAu/Ut7TqkVucZfeUELxQDt24CtAAhIizWxvrgcrl3QAHXnvfJCQnx7erKVHLO7W6C8NRBh6eUaev229hbTro//NWrSYmH2q0NRZtonZUz3Yav5f8CQyMjG+b8nNrTJIIXVrWF+S6vnSIj2yJi4n/mMA/bGriLB2EwtR3FYUaj6JSFnyH2s1EoYpB3ynRXLW1Oi+zVbJ66hIGgMHvbPPyfFRrUT9XnMk/p0qd733Z5Bq4wJTSpuSw6edb7D7p+cx0DO72C/XTx5/H3Inrfm+Jex4aJIdKCoxKogzmZhtone1Qh2+XmxAD
 rqqvJcoA
 boW2kw+GScdOujJBYoLi8ksky6eXk65Lz0iDnsp94Del2wAMfEfsxN5kFYwEet4I7A5mFn7n+ROzY4VTuGWokLkxIFG5xJbtxh+ZJ2LiN0SR64MuTOmY1Dujk92PBZ5iNr6u+ASQoXy+CJNcqVm+BVpU5qeA/ubwzNlycIxIcxPEhknVeSCYiU9931dfU7sDNWBaN2ZCjqLb4GvN5JedWSzWf1GAFIW6WQ/c/bmFIuJKX75uZcYGvi/S8x2mDVsAi4sUUFyM+eDPAj4LQegrDGtO5X0RuTdZLqd1TLVXHAhZflXR7lLXUQvBJT15bN854uf0kg6g5WaC2Ib6Hv05XhjkseBRnLUTfABpcGuDc7awdMth/LhumViPxpeMFlMfeH3YOThlalLTa06cWXY9x053mU13VNhL3KgX7T7ZsoKB53VAXqXoQ+JJF6SvzJvGfdkDtTFN9IBLfUdYGqY2IKnrH8+DrmVYTkGFLLuOQLa5qCcxbAnK1YoIrjHAc/vESO31l7ImBxArAv9WOZy6dfmGK+UPYOMuVctvYJwMcnAYQ7Ci41UoaO5OXizXJuEx3aeI85oQfAogGIopXGvEUdvmgrC5i0xO3vm8qRZoeqUCCchhe1GrqoFGwZA8qxF8GGNSqd3SJ3nrh139Mib6akLTL2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If tier creation fails during memory hot-add and that node is offlined,
a tier created for another node of the same memory type includes the
failed node in its sysfs nodelist. It remains registered after its last
online node is offlined.

This requires a new tier and an allocation or registration failure.

Set the memory-type node bit only after tier creation succeeds, under
memory_tier_lock and before publishing pgdat->memtier, so failure leaves
no stale membership.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-c0ebdd0f-eb2d-480f-91e1-a7d5f1954223
Fixes: 992bf77591cb ("mm/demotion: add support for explicit memory tiers")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory-tiers.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 8eda313cf619..72a2e6841ff1 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -565,10 +565,12 @@ static struct memory_tier *set_node_memory_tier(int node)
 	__init_node_memory_type(node, memtype);
 
 	memtype = node_memory_types[node].memtype;
-	node_set(node, memtype->nodes);
 	memtier = find_create_memory_tier(memtype);
-	if (!IS_ERR(memtier))
-		rcu_assign_pointer(pgdat->memtier, memtier);
+	if (IS_ERR(memtier))
+		return memtier;
+
+	node_set(node, memtype->nodes);
+	rcu_assign_pointer(pgdat->memtier, memtier);
 	return memtier;
 }
 

-- 
2.56.1



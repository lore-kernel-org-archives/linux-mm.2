Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2886606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VK+miMi8
Received: by kanga.kvack.org (Postfix)
	id 720D46B0609; Fri, 11 Dec 2026 11:39:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F8C96B060A; Fri, 11 Dec 2026 11:39:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E7766B060B; Fri, 11 Dec 2026 11:39:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 212D26B0609
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:39:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9EF6780AD9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:03 +0000 (UTC)
X-FDA: 85532261766.10.AD138C6
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id A125E18000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:01 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=VK+miMi8;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.42 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007141;
	b=rEVlrsA43gKMwR3QJDPvsDIkCOxmODjKDy6PEOFsvQEBHbsRhXTC1W45KyasWOwYe5hMAw
	Pke9fvwRawOuvybBh05rtAlVEz0cHaqR/fQuVRC7zu7eWD1K0jPg3Gacuk5dY63o/D8L/4
	vz+kBtZwSAg4bFf9i7CfMbhmbZX6PhY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007141;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dyFekv8r5MgUHnQQTMXFhpO9+9EmfCcKUBl/AtfwEaw=;
	b=WPdMvVhLipm4tF0JpB9vzm92mje0/faUQi+/UOVpT//7BViIjEGjTER6qetc++HQ1+5X76
	UKXJ9Si0LXLzMX+7JlhGzhLwcYq0MeIxkC5npd4YgWbLolYmBmwTtCJSWMaS5pQwZKyKsj
	DmLMqhxe/l7XtEnF4KNY0VnDyCXrh7E=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=VK+miMi8;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.42 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d1820958so8148206d6.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007141; x=1797611941; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dyFekv8r5MgUHnQQTMXFhpO9+9EmfCcKUBl/AtfwEaw=;
        b=VK+miMi8nSqEOIaAVElK0oYTAb/JLAtYwyOpdVNIkn+oIkln75MPwz/wZCOLxPKh28
         uwlGCYtICKsXPp5dNFZ7j3snMrxgOcjp8Bp9yAvEOpyWja6ND1mgO7ycqkJ1V6S0K3bu
         BagXrpBJslLveUzUTiVslHJ0jjNXN/yGBgbQiPl5rhsxqWKNlYllm80UtCzI5W5qbhRh
         SVTbbIG56JLxOZ0JuJtJfl310ujtNlChzo7zX9GWKnQsvdFZn3QcuUbK2SOMWf7nkdAz
         bSk9wERldXSq5mB/Xii7N7JVO6T6Ctyj8eDq9av7N8j+W92ZnWFWhyVj6Y8hi2A4rVoS
         XB0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007141; x=1797611941;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyFekv8r5MgUHnQQTMXFhpO9+9EmfCcKUBl/AtfwEaw=;
        b=k1BwhyCAr+5G2xeawasMp+uMQLLqZr2eZojXMyuFvB+LWwcPlKqRFIerGuAOx902sc
         JahtmPAokCX+OJsnoCVJ097khHjB/n3VyMkds0ISmwoQs6u0rrpU6V6fgcIP6gpTf2xm
         EF5wMtFHlmN39MM29eZhF7BxpmIGsPI/a7IN8ys1lgqh/1++G5Bu0QB8zBojSzfNQMEO
         l4qGVkWdJMwUZcTGk5QFukQXG+F6yGKwZW9hR4tteBkGNNQPzOOCyc/XUBMBCxnrzx4q
         CJOlBbzMQxk/YUzemSYoNkOgCEK25MOr/yuUxlj+4Y0WZqM5UerJB4jcwQKhHIhpb9LR
         J+PA==
X-Gm-Message-State: AB4q+uGw/K9LgvRGd3Hv9DRlp8JIZdfPUT5WZXCMCvtW1kbKXXtIPHF2
	r0/eU9KpCDsXLEKFp7Kl4vU30Dh3HBezIFj951Biv/NRgSlyG7kbvDIF1X0Bu+ZJpqU=
X-Gm-Gg: AZFdTZf0PenOwnIXiZLFBrmM2kDhDzXMZusDLFuG8YhHXeo9PLNkXRwHP/xMQJyd+9P
	swHycKv2VuLpDvm9B5+8EQUmTnU/lKiXVt+wvDKbqrKkV3Dbb2bJCcxmIFYn7wEmXZ0Gi+Fn2sb
	rx49rmST8XJru/OY+6tlhqbaM3B7dMf6OfMXhZUQCHIqXUerqijM2YHqZn6cl3QcnivbNQ3+Fin
	N3R/6nz41wk2cRWycoYhfbdmZFZQiBuSRzri1tnyNgZOsD3uKHDZERzo15EG1QYceoac78h0ZaE
	SRCVeWaTLUhLim5Qa7TlolAza4seXv1Q+lX4XG+4BO5op4zWNGjZ2iXCcGAvPZXNU9faVZSxOlw
	SSPFeIrRFCBMudUreCNFcpDEIPk7X+JZvUPCSevtuUbhHLjIK6h3N8xRgPZYgpvP7nKJBxO3Bew
	f+PKwUI8DyqAg4eT1KayKNtA7mB7dHCGXCFHmu1Gw7SgDc46EssSC7u4S7LR96cuxrDhlun6fiT
	7pYi3T3bbDYMVqrzEjU7/uc/5/4Yk7TpTbkXmTiqcRnguqHOxqcyKOPm2ocI8eRJfJ13kNNbUom
	4r0zc14q24Uom+XRsF2fzbRsedBML7wx38nFZh0fNzIozJ8RKEnjPCzLNPrEuL34spe/si+04HN
	PIW+6kSkPzaOGvkmR3X8s/lXmQLvV
X-Received: by 2002:a05:6214:cca:b0:921:7c35:dd2e with SMTP id 6a1803df08f44-923eb420f74mr25253886d6.17.1797007140654;
        Fri, 11 Dec 2026 08:39:00 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:39:00 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:41 -0500
Subject: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net>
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
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=2277;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=msqUFWC0JEJzrnBDRH957ddSC3pwz9Zd3Ca/QNQ1EB4=;
 b=KgiQMP0zOfk2sTefQV1PUTG5T2TDCVQiysofKjiib9xfG8iahct5mVk8Vky7LbgHAY+ZQYcMz
 m/qty+pL5QQBRDefF7Hxlnu0NB80gzq1KXelNFksHtGhzniJO4Wvdwy
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Stat-Signature: rckcrzts6rd3u14bkdp7ebnz6ayfpy71
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A125E18000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1797007141-880507
X-HE-Meta: U2FsdGVkX18NsOMF1vL/kXMbMpEuiVgHutPvqFweSBBmMVs8uoaFSgiMEYadXVzzDe2UnMXV53275USDlchRpIOv2pgmLTBtcTuq56LDVfJQSvM4iKgQk6GkJxYySAgKDOGc4JSqu8+FgdxuF7qj1vJGVkNqiFlHZXVXtQuBohdSSbTFkOQw08IWBgbQAMqJNz4YlON1/ws+GwjpgBBTAXAN4N0KawfXou/G2wthj5AdMAtHHmeNXVALvj5+9xFF+j8iaVsjP9a1ACLzOyHpEojT+MjtP5N4rOPKIULJ6ofOGny+o2WW1vRjxze/jj/FQOMtCQYz6bIeZRp1MB6D5BkjzN7hrXGIsn709t1WSIFrzwmo4qZtfwWGSKmuWQH7G7F4N0oVVC0vWLv3p1z6FupxJ/B0TZWnK6kk40PUgjwae2nUUy+ewAoYYKYiSd7VPK0/hVWR0qQ/BaXqBRLELIzf41B2H811djSWjWMEJNQNF0fSJXxOE/pos1ltH1F2P37/Rc5Iywnb3nabtIZqW/nAuSebrXpwwvR7SLAZV2HkA76IGfASf7kwNpZ3y/NJ1zKCwVCs07EVa1+TvkYA9ckLKLMu1zs7RiAeOwkmAyNo17q/UGFrN4q5qiq92Xz8TM/GSLF6YkNNs0B4ArUYWXPivmX+Yu6qD1IThCHVcwhGeqJgZXVBKPCPe+MExSts/fBqYq9tnq5WCu/StnzvoCbis7gY1gkAZRiTC6owlEDaJbNrBgBczZac4ID98WV2gkVDriC91W8FaNDL0CvROe33YG/tuRpwEeKgg0qvyjc6iEsRrSrgQCumXi6G3Hg/WS5ErCz8X6fSv3pdSt+2HbpGRjvZdqW51Oaj1rS8N3121Xu9XDdX3L9aE7wXtkgNIWGC/HBqReSJ29P4BIqbFInW9wBUQiWuFhWQQVPeqMqiyOZQcql3T0ueaG+mVEqFfqBa8aNQiMoG5d6o3Pe
 KEijLqmN
 QaX9mkjTzQvn9c1+Paqwpk7JO7JWVG7iwh+dtZXVR8v2JQqzZtHQZiT1haHMREqYMfaBAeMor5Ys8wZk9tqXErnqPkmenLriiUtv27OXz3pYfuVJDQLCvUvKamxUW1bHra3g9nO57Okf+/omUNFxOZFVH0J/1+BlYGdbIMFV5y5gfQgz8yOAn+yVj4ySQpQHZQomzaBSKVLUV9xn2WuS0bFkF1ftJGAafaQV4JOtOAZ9P8axYzcxgYmMRlN4PI4kaZweRt+d+XkSWLV6N4ZQCOeQENKrMC9ooZT7zJ3uW3Cwfdb5lAH/O3g8kFaCYrSuWJgHjrxERgTjCGQTPfkR+LDibY33jq3sp1hihUHPZiPvd8XwWqIFLIst0UOtd9slykALZAiCSQA/A+ht1ZG6+YRTy/0H3gUK769Ty5GsjqxBxFBMxwFWvG/I20ReDOcrYzAEtrrMjM6/T89Pn3GKF34qZlrJPmPgxSrwlvsjCYub+u5sT9u85/OE5J65Mqd7/SW+gycW45L9m3w4CsmDpW7EAt0IhijWaQuM06CY0pemqXwx5+IR6kAlMYEtTEB1vLsQNti2sInxBgXo8DJKBNY9gBV0RQQP6haeJ046SJGo4D+DpQTbw79A1EqU9jvZH4+zqdiil7OUGaM3/AXIcZ6kjTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Toggling kernel.numa_balancing while a task takes NUMA hint faults lets
folio_use_access_time() race with the sysctl update:

    CPU 1                           CPU 2
    numa_migrate_check()            sysctl_numa_balancing()
      folio_use_access_time()         write mode
        read mode

KCSAN reports:

    BUG: KCSAN: data-race in folio_use_access_time+0x28/0x110

     folio_use_access_time+0x28/0x110
     numa_migrate_check+0x1a0/0x300
     __handle_mm_fault+0x958/0x1ec0
     handle_mm_fault+0x178/0x3f0
     do_user_addr_fault+0x216/0x680
     exc_page_fault+0x6c/0x150
     asm_exc_page_fault+0x26/0x30

    value changed: 0x00000003 -> 0x00000001

Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl store.
The test needs a single mode value, not ordering against another field.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147052ca
Fixes: 33024536bafd ("memory tiering: hot page selection with hint page fault latency")
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/core.c | 2 +-
 mm/memory-tiers.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 514c4b529024..d263c35bac59 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4762,7 +4762,7 @@ static int sysctl_numa_balancing(const struct ctl_table *table, int write,
 		if (!(sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
 		    (state & NUMA_BALANCING_MEMORY_TIERING))
 			reset_memory_tiering();
-		sysctl_numa_balancing_mode = state;
+		WRITE_ONCE(sysctl_numa_balancing_mode, state);
 		__set_numabalancing_state(state);
 	}
 	return err;
diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 72a2e6841ff1..227c5053e515 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -64,7 +64,7 @@ static const struct bus_type memory_tier_subsys = {
  */
 bool folio_use_access_time(struct folio *folio)
 {
-	return (sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
+	return (READ_ONCE(sysctl_numa_balancing_mode) & NUMA_BALANCING_MEMORY_TIERING) &&
 	       !node_is_toptier(folio_nid(folio));
 }
 #endif

-- 
2.56.1



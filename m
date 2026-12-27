Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75BD9606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 12:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wn0skEfw
Received: by kanga.kvack.org (Postfix)
	id B98046B05DF; Sun, 27 Dec 2026 07:21:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFA3D6B05E2; Sun, 27 Dec 2026 07:21:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94A576B05DF; Sun, 27 Dec 2026 07:21:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1349A6B05DF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 07:21:37 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 94FF8A0434
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:21:36 +0000 (UTC)
X-FDA: 85589673792.03.138E2B3
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	by imf11.hostedemail.com (Postfix) with ESMTP id C8CA640002
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:21:34 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Wn0skEfw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of matthias.goergens@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798374094;
	b=cVzu9NZPJoKO+1Iq1bhoy9PB0TQ8e3TRHxxNmz8QOTcJR6DmpNu85zA8+oh1vV/vap3crf
	HFXQYc5WqRnlgWL/Ln2LGaecf2wmBVq/zF/fbRnAtDALZXrMB1ekjp3h8k1A9ds/7FLv8s
	mPUf0HuIoG/YFpProKrhFqSY28GFw1E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798374094;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kItYJQwLwN3LMXYlILDDJzb8Lv8KvG/5tQ9aroE9BTA=;
	b=AK3DxuNZoUqW2yGfXdhGUSzO6BVuTm4j3GKfHQphFJidLiOD5ayrmQWsy7seAZn2EhysM2
	/LyCbPRZwC+i84GqqzjkiUGCjjQRNQuloCqu7mNzYPdz4iRRP5P+4Gtl5v0KqzXYPTGoby
	NSy4Z2lJXOzSXW4kZs1NcYiLm4tiNSk=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Wn0skEfw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of matthias.goergens@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10795489eec.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 04:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374094; x=1798978894; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kItYJQwLwN3LMXYlILDDJzb8Lv8KvG/5tQ9aroE9BTA=;
        b=Wn0skEfw9kdOSRnjvbY3kX8QyvwAa0aMJBssnlFgs6Hbg2hoWF4hzBbx+QhnEy/j0u
         tHt5h5ID4knTmL5iM1xUg3J2G8Lf6yz8mmd6HXSwUWFth7MQfrygoVa8l7mGN4Z32DrA
         v7rcAiXYZxkGZJASMHP2xszqFPIE37TtrZKci55zMRKAQ+qM2ybQ3vSx+//Y1/m6sUAR
         2tbi43KTqGZb3a97yPfBl/zr3SOfFld32qm7cCiDyOvWjQbWbak/SUSgsGSmuwb0OW/f
         WJyjEj6JWUXno8+xuOhrMaRYklbxO27Ds0yTYE74npqBbN800iWZ3ECYSGcL/zahc1Fk
         1xfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374094; x=1798978894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kItYJQwLwN3LMXYlILDDJzb8Lv8KvG/5tQ9aroE9BTA=;
        b=LjGzxAlfiX6j6b1J4oO/j4N6Gxb+hSD9Qf3UizeBvM5gPqgjGVLY3I2MUex8lncG3X
         D67cV5ZxiuD8LwU35qtnTpDa90PsLFVSPjxv6+AujcqdG1OwwA3y9goy6vOTxM67O4ra
         cr52/HjD+7b/+55gMPNw9M/si8bZqf4QsfjgsuyPppyQKWsXI5nhrQYzSYy5BEj3vpLL
         gIylcfeYbmUizwibHCfmx1WFMyRnaSAtyK/D2CzJi3BTIz7w8D3BKXIcyCd9RqOrogwd
         7qNqxownX45gD6ihzyuusnGx35nPNq/utvUedH1O7jQV3wzOrLU7eHDAxvI3d+trhx/2
         Ut1w==
X-Forwarded-Encrypted: i=1; AL+hErFXTsKju+BEVOR6/byijRQNmsXIGnCZ31V0EZGysAqKZQ5Vr3JC73qrQ1qreBA61G5kkGLi8wv2EQ==@kvack.org
X-Gm-Message-State: AB4q+uEynU3Nt/Oo20V9mQgKVFYLVyrQl3+U8CmMcQDThNdDGNN25r3Z
	kCuFbSzHgv7x4UtDYvi3ZWipImJ1M25RkgCAVdkObsR0fVdTv8qcGLLF
X-Gm-Gg: AZFdTZcsMwR9XiYRbXH5VQ4pvO8KxND9t94NhofUCPnFGgdOvXC7JpvHIAJgTdjDhCe
	/gu/lQkwzku/a2OCOPzlwDUA6JqdVQZiqnqO3/43EsOTmz3Nfy9qVCS2SQ/6ZqmwHldS7W38UO0
	9s3XF1HLJ026ESvWnl1K5rq/qZzRESsx++0u9ClK7pMuNDUN4cMel7/ExS99zZ1y/uChHmF7tAO
	/rT7qT2Opj5+ot52GJCm/Q/YOnTW230RcqLqtcftaZZRllXJw4bRDG3ZF1Uc/jMbX3siEXzAXoN
	i0gsTBLw484IfxkG7NLfSCQGFhCKT3wGONmJoo5xPx+4kDa1/awss1Qji3002na55VNWo2MM3MC
	E46XZMCEQdOmLY2dm4KTM2NQVvQYVsOmjLRdkIWIIZ4419Ltp2hSXFkVjkYhS5iK6jORr/HaAt7
	hBnWo722Mv6GyNP7EtLhE56DPkl7e1dS3ij3z81BJtTgjOQOezf10X/HwfzhcH9GlCBO6zEbgpW
	V6u013KUhF92r5umLXLEo4ZOMCpnezkVylg3SrA5zu214ap/PvjgesOwh2LKjhKEhyYyUQ5dPeC
	Moi/3AH2yyRb9lTUIhNYndXVV6BJnpakC+Z9jcGfjk4dxNZn1cTbQmg5t70JrA+DeYsEUKurQJv
	sWv6u6UCQh4U+hO5drs97JgUvXRAPXmf3FfKYS13B4euqR6ZYFzJJznZsZiDEMFG2cKACdGqHeU
	0ZHO8M1RymcpkUykIzx4J787FGE5GNETcyvA0=
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr20915515eec.19.1798374093389;
        Sun, 27 Dec 2026 04:21:33 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm13367224eec.17.2026.12.27.04.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:21:33 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Matthias Goergens <matthias.goergens@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its generation
Date: Sun, 27 Dec 2026 20:21:07 +0800
Message-ID: <20261227122107.169580-4-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227122107.169580-1-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ab1e9bdwuuifixzi9btptdatecmsd7jx
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C8CA640002
X-Rspamd-Server: rspam07
X-HE-Tag: 1798374094-305767
X-HE-Meta: U2FsdGVkX1+ZsUpXlH4N9+tI9d/rsmHs0MkCJ/Rvt8sDH47/uTl0NBKikeDRYdId1eZA/bq+zrZFG3gcUg7ncKRo5++LzU5MqSVXT1Vd9X2bjf5+XhyIfmakK49xkJCFqa4lmuAcUJ8oRqinMSkYAd3JJjTOAc14/QUoWPDY8K0B9vq0kHdd20Gf35iYC/YOH7GtArDLK2A020Bh4J0jMx4HLftrHRtBE7ffuDCJqisU3CRNQ0756iilmr87/7dNbhENQKQsh7efKUHAJZGboVvR5qh+MrsDP4+UTzHNS7zRUazQpMsrym3PxXhp0HxO11nTpJRrj7YJvCG2MC8whvpwBjopnDOR1prE0tHcSG66o2BJMKbrtW/7ynfNW1P0swtHFHejYJXA5ji9BetarikKUZsMEaYkr3jRitVhP65E4McV/jFecELhaHf9i1apbwbZL/DBSAB2bF2esHQ53OanPuthvDQ2vOzNirh06a288q7joSR9eY4JbSh6xLsZPZ47wFFN9Z339yIE4KnWFSWG6eo+HPz57eEbup4tsfMd2zN8/ABVeoxwFLvTKD1W7fozcGU9N5lVzh1Km6bU7o9DW2g2J2W+ECcnfIYbL/D/doWiUJ5oVNI156qAep+Eopxt+PjSLUtfCs2B9EOphFTmb0UMNo+VLiOQIoRv4Izs5+WB4FdMYKkgx3Rm9W87w+cqUs7E+x6GXZWmIbIDJDiTwoaLtq0qtaY3iYyhaPgC/n3wpU4VGmDhJxtldUcOBNO8bYwOnSTNn86TYJf3lOF41JwPJFP8gBUk9e1Uv6IiQ0lHIvVBT+Rmjg7+VKDpG3wJSQAo+Uw22vAOLfuJIxHI1mgJ0b0Qc3BNGxxT5lvQaZe6/SpnncCGx/w+Qa1hzGQNjtJq/AU34hc8gJFI0h88r5Ru1BtuhbWE5gLZNzAYE5xyi2xEMZYVOiYztgMWI1EQ8RH5INgtUxNaTGR
 DvkIcQHX
 Ne8i7pcOnkQSkjk72v/nocCN/Fnl2OiCqSYdu4l2qKm6xsHRnZpYZbQyaQKemHqxEg1a5urC11gk27FfBA80SmLOXpsUVjcOgqkWoH5c1NohfYpdX3T7C2jMW8YgGcf+3u4P6eS4ISZ2dKkkeg6S+l1cG54F2RCavLp2PJmXaQNIPHq0Md+NPaSlSt+b0hpfVEnZljc4DySNvcaw+8Mhg382jOkSh5JCxHF5HdfHgDy1NL+GKj97HRHlHNlsZzBY8EeGg57MLw3xpKrLthtgaPeZnS4WChXVOE044phhwXA5gceiMQyk4fw9ijS3lIV5c6p9bNlQVYnT/WGycmmu8/teLQBku8yJXx5YwY82b6893raQ9FbwovWyrZby4AM6Zs9MnQImWL6qVDzxbA5nCu5h8/T0dIX+j4EhkmxPdVChn7IcxLU+Vq9D+pVnpPPo+1dLxnssEJ6AwQ8+HW2yviwFGSl77K+X3Dy0BZUCj0/kUCWkYa0qJKLU5swfH9c0AXhcXKCyrUV5hEA61Ba1ZVrA+8oJq/EP4Ba48e1DP53EJ4QGZiyKcZp8T+Y2XqxQKKWLxjOJfu5Oj7URcXvDP9EIGnKxUTQOK0UeupCCJhTdYd3C+RbPtcHqWV2unHfKBhZVpADEbYZeMOvv1mltuqft4wnihJeQH3DL5Q3W2NfBusMLmV/V0Cx0A2CvTnMLl/eNfPXEJxxx5br0wqYgFVF02/Rsp12MaL3dKcoal6duXjj4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shrink_many() walks the memcgs of the current generation without taking
memcg_lru.lock. lru_gen_rotate_memcg() takes a memcg off its list, puts it
on another one and only then advances memcg_lru.seq. In between, the
current generation can look empty. This is most likely with a single memcg,
for example the root one on a system that doesn't use cgroups.

If the CPU doing this is a vCPU that gets preempted by the host, the others
find nothing to reclaim, go through 16 rounds without progress in about
1 ms, and declare OOM.

The window is short and hard to hit. I saw it once without a delay there,
in an emulated v6.18.71 guest: a task gave up after 0.5 ms without having
looked at a single lruvec, with 158794 pages in the oldest generation and
almost all swap free. It didn't happen in 80 runs of KVM guests without
this change. With a delay of 10 or 200 ms added in the middle of every
fourth move, all 60 runs without this change ran out of memory, and none of
60 with it.

If a walk finds no memcg at all, wait for the lock and walk once more.

Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
---
 mm/vmscan.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index d1b1e71dee48..528d97dd9dec 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5791,6 +5791,8 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 	int gen;
 	int bin;
 	int first_bin;
+	bool found = false;
+	bool waited = false;
 	struct lruvec *lruvec;
 	struct lru_gen_folio *lrugen;
 	struct mem_cgroup *memcg;
@@ -5828,6 +5830,8 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 			continue;
 		}
 
+		found = true;
+
 		rcu_read_unlock();
 
 		op = shrink_one(lruvec, sc);
@@ -5864,6 +5868,19 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 	bin = get_memcg_bin(bin + 1);
 	if (bin != first_bin)
 		goto restart;
+
+	/*
+	 * No memcg at all? Then lru_gen_rotate_memcg() may be in the middle of
+	 * moving one. Wait for it and look again, instead of reporting that
+	 * there is nothing to reclaim.
+	 */
+	if (!found && !waited) {
+		waited = true;
+		spin_lock_irq(&pgdat->memcg_lru.lock);
+		gen = get_memcg_gen(pgdat->memcg_lru.seq);
+		spin_unlock_irq(&pgdat->memcg_lru.lock);
+		goto restart;
+	}
 }
 
 static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
-- 
2.98.0



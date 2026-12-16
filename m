Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FE56606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eXeG04UW
Received: by kanga.kvack.org (Postfix)
	id D95BB6B05BD; Wed, 16 Dec 2026 17:48:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D46136B05BE; Wed, 16 Dec 2026 17:48:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE6496B05BF; Wed, 16 Dec 2026 17:48:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 860126B05BD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:48:59 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DF77C1A013F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:52 +0000 (UTC)
X-FDA: 85551337704.07.41A4931
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf20.hostedemail.com (Postfix) with ESMTP id 1848A1C0004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:48:50 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=eXeG04UW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3URUjawgKCGgYZKbKTYJMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--stevensd.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3URUjawgKCGgYZKbKTYJMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--stevensd.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797461331;
	b=EdUo2/0QyNBTM2/A+kZlAuhmukbojCwpxmOr5m6jBUPVZ+8v9JK0hhjIUCDOdVcEPc85W3
	xuLuHu1O8IUlYi2Md8x6CbvzzEN/+CpS56GuQbPZMO12Ycvx2bkTtJ9vVFBno5DVd9jkfr
	/VHw3v2G4UO6Sc3hJKWW8JZsFmkHmWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797461331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/VxuDs6ErI6OEMxZpv+q/X0Py+to1kZkmF0SAzymoz8=;
	b=HLYVmHHdgSQP44NUHj/Lb3ZehBesz7AUjKZxH2UJ/2U4uUHKwdBnRyAIcPx2RhM00OycK6
	n/Y9KCGe9B0eOTLV3qIu4jM7JnaUcy73sB0vAnSPvQMpns/h5tprDUspvRVK5wyfcqOh6U
	X+pKH/opgvsRFufpBUwLUsETh5D1Oyg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=eXeG04UW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3URUjawgKCGgYZKbKTYJMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--stevensd.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3URUjawgKCGgYZKbKTYJMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--stevensd.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5735cd94235so144357b6e.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461330; x=1798066130; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/VxuDs6ErI6OEMxZpv+q/X0Py+to1kZkmF0SAzymoz8=;
        b=eXeG04UWOMX2ruK1w6H4PMvEXldXuiVzwlf4KzD70F4w76qqVoZepscDFxwkKtai2E
         tiXH8Ol9HIbIm6oD5B+Z5GKFLKcYlkOqD5kVEldr1s+2dIPkmaVHF32zZ1jMivujYru1
         PY+6VPrcBGJaFaXoHhWuSLhf5UPu93vDPTzaq7nTy6KD45IJOrtYr7ymXTTOpZRR8+xE
         B4Tk9k1ZBE9EjxoKUR3Cq5k7cDeOoyqSLO5dH8Y3fEWZZBWAKYBeFjp7JaaWYYfMTYVr
         ywoK8guWA7aSyXhHnWVQ4iJs8z6JdM6Q18mIVgT5RSZm5CUC4jolPpu+t9r6TM0W33sU
         tUdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461330; x=1798066130;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/VxuDs6ErI6OEMxZpv+q/X0Py+to1kZkmF0SAzymoz8=;
        b=iPWp4QVzw9rh3OWhn043ZaWi6OvKFcSarFdiiKnN6fUGZX2XU/kRvgY3GyC0t7fDS8
         Ec1L9L47gzJh7qK116yBun9KSQZowKbxR2fgCpiRgjtiTo8QBQ3BAn6aX7RcedWBdwq/
         NbMwQKgTsM+xwit5V2AMX97hLTU9m1fHzmy7Ie6XlfvCMEoVlNNqOB+6MOJcnQPkEOJp
         FdIYf+StmLGV9cSEuPwPyL+CkAEdKMnOEhNQUlgOfaFIp9oX9xcHSPVcpFr35EnDI7OO
         kqoR+3Kq7uNrr13Yn4i1oltK0SnfsJ+567KceVv4kKbZppIPNDCk4UtPKkjA4qTOl/lB
         v1kA==
X-Forwarded-Encrypted: i=1; AL+hErGS9XuxxMfE3HDQ/N9DQrFMDHuJbT6v+HA1nJXNz10CHVA5Tg4UjEjW4g2sW/zQ7YKEQ5cjLu1iNg==@kvack.org
X-Gm-Message-State: AB4q+uFULj/ZM3/yMT3sAa+R4H+mv9uFQ1iSnoMzIBGrU5/MXGOqnR2q
	UqECQQe3HDAd7J7yg7DJ7gos/HaioYpMFH3s1AWxJTdYosP75+kEY68CXSDmOcMV4FBK4rQH/RW
	tI6qO7joJoOazYg==
X-Received: from jahq23-n2.prod.google.com ([2002:a05:6638:e017:20b0:61b:4440:6db8])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c122:b0:580:3358:cd7b with SMTP id 5614622812f47-581d978af55mr3876909b6e.6.1797461329924;
 Wed, 16 Dec 2026 14:48:49 -0800 (PST)
Date: Wed, 16 Dec 2026 14:46:58 -0800
In-Reply-To: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797461310; l=1458;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=OqxW8n8qnAqcmJG7iq4BJ+ADXWU2Ws52xOwiRbZFWUk=; b=whgGpRrCuM27NsEOKs5LJyNm6bDrywgcW6xtphpEUuQGueQxfkAyMXnvBLeHGG4BMwGJO5Jc+
 0dHOQizfppJDKUmitkeCOW8i9/HoyFgmGuqXHIe4zHiqkVuHAqqtlNR
X-Mailer: b4 0.15.2
Message-ID: <20261216-fix-kswapd-v2-4-0e72f8810727@google.com>
Subject: [PATCH v2 4/4] mm/page_alloc: always clear kswapd hopeless when above wmark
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
X-Stat-Signature: ymkbt5grjn36p93mgoeqjpatrdejq64k
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1848A1C0004
X-HE-Tag: 1797461330-422399
X-HE-Meta: U2FsdGVkX18k2iP8eLA1nioJQxXpYWniQ6ExjOHLaEVyHcpM9fpQqtJ9m+tkG640Sm13buVRrE7VJpopjVqePFzvc7DhMM+HlwV+WXemTGNyD/pVR3L23w1nGnksxcFwdr99DJQtDjHpopyL6jLD2U1WjGbm1F5XugqM5JUwJa171XdVbnHs5rSRrHECWEnAVIycnuKwuTQzIdYouMTvz6+a5z4vYVUqcvrmrfCYX1vI+HNJ2XhLVSads8Eagu6VfEOY3UVlMCk1JfbRyulspWx0D3aGKJjCMO0sBYgkTffaKbMVeM4dnyjmXUF15zG4wYeNdC6wdxWoUXZBvyzw7HphE+XQrFa5wbYXS65hI73idJ6KhUsjtPcjJW4DUwhOAnUdHprKanTWPl3CgApFAQR62TPSbmG5gVeLYsDDKd2irJKUq2DLpBWc8QBw4UKC4wJGFs/dz4d60cvRPdrc7SLPIGeW/ieK0MONVZDBMjcrgFK++E5DhDJ6AlLHZF/eug8Vc6PfkaJ85GcMW0ClR9uaVjs+0UWjVSivmpgKoH84dthI7XFEQDHEJXyCpkagQ+PacHfb8Kk+4e0jWl4ExvJ/I/9JJQdnCFHQBwBgK8aYmtpm8qG2jZO8AldAVFCeTV0MljJKIRhiGOUqcqwIb29FR73Qq44t7njWFZqDXs/hsBpc9W1obYr06oFViMjowT6GsZQPDsmh3mu0y2o0fJTmyphv/nO8gRk7LqZj4BqWJwfy2iNERW7+FCoCDd11tW6Z3AIoWYjFJJ/wksqZ//a1G+yRivWGu3op4tfpF6RfsWLx4bto82dhdKyI2GjGZtOhgUVKGadQO3HpnMqtUaSnG3VXEVtqg6KnUvv2vpnxw4biMbFUN44FDi90LeEjrvj7QNZzJ6czysW+ziS7+OfXixb5AOPeJ3P/T1wR6HaOoS1BKoDdJOKe68tDEUGy30feYY+KeaM7LcM83Pe
 eq7cqyei
 ql7zCej9VOroPoIdLTsOa61UrImBBcWbrTjyP0dMaZM8bXOAv1QgbA2fccfF1lwvkNOqPhq++6HULKsO3C2k6DQTrQKwbfjQ74O/3a/30g2lUNhxxyzx5T/viCFtCwNlD0xVK8fA/fciJjP0YOolZOa4IZ3adyy5/7Tjbyaha9PlXzPzx4reGgeyphiExvMQTgQ+bf+h+xCXxzcf6XHIHh6YuQ/yZRWKvwu4NGTpYJLSilzAFlsWTOhMgiA3qkoypUdLsj1hI/5SPt3qz2DoOZWiR1CS1MMD5sDPcqs8qNvAS+9dbWu/NNO2zW2GfzO+g88mYgdN9yGxh6VSYH4GEDlfjvK5NUqIH13QhS79c8pWfbt0McjGtm1NCO+QpP5JUm4v8ZBF3t4z+xw1mk20dwgPb+VRzDiQTNDEnXFQre8Hy+wVSqGOhGcJONAL3bvxXwcAT3H1UiB3FfAoyiPIS9lt/of44NEORCzGUxycGt4/Pn00jFn60FDt2VHDgiJGdQut1HUTd2aukzMc5F9qAInQbb/5FPpUnJdjM/7AYoK0/PPmV0U2uA0GT3rXkx6onDm8VxW9Ov7to5rkVkxLSy38ESS+vckr06OVgRH/8UglvvGkic3YCA8CwJYdSoXe5XNReei3N5mruVW4Roi1EGvPqpEzRo9XYCwurJo+4OOn6GICFqrnwTItMoXI45QlR5QJOllPfNakXtdHcOiWjL9T7a/oNi9ffQQpZBWtxvlFVb+uW/dkHMVLX1K02a2MlNsyvU0GcRrpjbe5PfYdLnmyw3qzNiklWA6tkDiejQO0nqBlUHS8NzMnK32EZttRpuVRso11+fgVqQHA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When freeing memory pushes a zone above the high watermark, always
clear kswapd hopeless state (instead of only doing the clear on
multi-node systems). This allows kswapd to wake up immediately the next
time the low wmark is breached, instead of needing to wait until the min
wmark is hit.

Signed-off-by: David Stevens <stevensd@google.com>
---
 mm/page_alloc.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..f4f6658d4e67 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2938,14 +2938,11 @@ static bool free_frozen_page_commit(struct zone *zone,
 		clear_bit(ZONE_BELOW_HIGH, &zone->flags);
 
 		/*
-		 * Assume that memory pressure on this node is gone and may be
-		 * in a reclaimable state. If a memory fallback node exists,
-		 * direct reclaim may not have been triggered, causing a
-		 * 'hopeless node' to stay in that state for a while.  Let
-		 * kswapd work again by resetting kswapd_failures.
+		 * Assume that memory pressure is gone and this node may be in
+		 * a reclaimable state. Let kswapd start the next time we fall
+		 * below the low wmark by resetting kswapd_failures.
 		 */
-		if (kswapd_test_hopeless(pgdat) &&
-		    num_node_state(N_MEMORY) > 1)
+		if (kswapd_test_hopeless(pgdat))
 			kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
 	}
 	return ret;

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog



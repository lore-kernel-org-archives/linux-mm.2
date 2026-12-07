Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C342606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULv0tHxU
Received: by kanga.kvack.org (Postfix)
	id A8CE36B05BC; Mon,  7 Dec 2026 09:42:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A651D6B05BD; Mon,  7 Dec 2026 09:42:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 953AE6B05BE; Mon,  7 Dec 2026 09:42:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 716FC6B05BC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:42:24 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F11E1809EC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:23 +0000 (UTC)
X-FDA: 85517452566.21.C51A677
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 3CF9A80014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:22 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ULv0tHxU;
	spf=pass (imf02.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654542;
	b=5ZdTxPDQYds5BpQFnrG2iSpkDX7LYSI0GSdZV3z8IIAsf3O9QPxE/gU09SBPk/MTrx0u0k
	qzRGkv55NzFrYybY+UvG05+FeN3NdBYrWF4yOwyTkpAouo3fXG/PXD6I/8eYhlR9FvdYE/
	5sPvKEkX3YydlDiO3FzS8j2oQGmaRcQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654542;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=160vS2fUgreh2TfeX5DPq7qpDcpzIYMArC2L5k9SgNM=;
	b=u6R6H2jIJFduvZhm5K8Nh4Ffn/mZAq5zmqVxiHF6ehJ8+qHcPOzpRI1Jxcgx41zP/WnFQI
	kRMPon+GBOLPcJNhuuAoLwK8WwXH6zGXRLqDm7zx1ZuVpQgVYuk81gFA5xQUnTvAfvt348
	DQVFLRAgexOkyMxhGMlUMLOIDrnnzxU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ULv0tHxU;
	spf=pass (imf02.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C6F6D621A5;
	Mon,  7 Dec 2026 14:42:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A841F00A1C;
	Mon,  7 Dec 2026 14:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654541;
	bh=160vS2fUgreh2TfeX5DPq7qpDcpzIYMArC2L5k9SgNM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ULv0tHxUMu85RFpdjFk9zGjoFDStq7y7Yeh13vg/z1LA9Hj9OxIIkcdKBQbPcdwqO
	 M2bOuX1v2qwwrYCbYi27hLita7AoD7m0qrYLESylT4LRLyIGTLTQ2u01kbs6brurei
	 po+tuu6iPIkfgVwfO5HOPVRZtiXQMNE7moqRo8oQUtCICqxemHwLc2yqnku92dO2Ag
	 fLFXYqtMuJTwiAndvRS+rKW8qY9gwHAHb3JIOLGgL41u8/pKtEbaqGC+Q30XmOPDwX
	 fxdXeatBWrnEXAi0brpKLXpUWAzG6vdkfedbyXN6tx8jy1Go0RFetJ8xIVmatcFMDG
	 cXgTmFfuSYFBA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:41:01 +0100
Subject: [PATCH v7 08/10] xarray, radix-tree: enable sheaf support for
 kmem_cache
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xarray-entry-send-v7-8-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
In-Reply-To: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
To: Tamir Duberstein <tamird@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1241; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=P1Sxf06ssHf1MjkVVG32ZjziE2PXVu4nAet8QXuksZM=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWu3mq00D41sRYex6YM+uOHf9siD58otwtLE
 nfrgMk+RQGJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFrgAKCRD6UCkIqsW9
 0E64D/9eubH65Bxc4WMO233hUBhEesXFrsH76mz1hkifEb5h22OQoVWEOYY0zJ8qM/KyAhl4GXo
 4dy9AwmC40JCZfGHMK+v7vdJduAm8Umz+P/1WWtd4+kPiSEGHAQUv4VhPtzNXPRKeBBn/cpJ1Lu
 a1d/Ji90wiEll+57L1OZUUI3e5R8xAxzP9ayXgOdc11it7SGSgXNcXkjO4IN7/9YXSfQh895aM9
 X78ZJXWHkowwKd9YklC2m371Qllle3Cgogl6dsJMMBcGvISbsh2HSxlLvxZkgU2gYZiLJ7UkJJw
 116ev1g/rf/GpzojNpWqx9ICl4y5cGi8VU8MnEf5XadqFWAlYRJDS+N8PrJonpfK49Mkhymzytx
 ZKOH0gWeh02BZqeuvU1def+jlFAhav8u4zHkuCk/xN9odUa3+t2zv1c1ISZefQmvOW/v+UaPcPx
 3jLDWXnSJm+4Ajq7wa8ZV4RQLZ55w+jDpUgNdHh+hn17zrbSnWyh6Mh7JsTvu75LTBo2K4d2lEC
 6XQKfnf46/R9bfNrpm+k88UFLcoTvSuAfoX+39KN0Ti3+z4ZAFQfwI4paTIWl7ifPbAurWI3wii
 jq9/a0Gx6WutlVJT+0U+2XhNc4GFGjtr4hUWQc3tcyCnc1+9llclKiqV1r0Cvx9gCkMepPPL4aq
 DA9KLPZ38UE50lA==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Stat-Signature: 8nrtfnwa8x9yba7aib3ojjt7e9ege5a3
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3CF9A80014
X-Rspamd-Server: rspam01
X-HE-Tag: 1796654542-106169
X-HE-Meta: U2FsdGVkX1+9oH4esZYnBanyrQFj/Pa8c6vxyx3LQQV/M2EwvhBd9A4xAm+qveEDYmAYMUIxboCmqOyVyEIFGADwebJliiwmlBNMil8gtCT6JMDnDi6ggpNS0nzy/MlpQ43lDzEfQdP2v9yNefjit84e/kUmtzACxl+YIyXpsM8mO/+td9HMA1nxOhWzOzTxEBgMRhXoCgOoTT3Jgtu8G7wukJWfbIhPIPyCwmazHXxlrJOeR+3UrL0GWv7GkjyqUiPkWEsGTrPBEHIvyAr2IcPJKJ3rk+56jT2BR8bt0IAXN618tKxrAw3WIS3m7ztLyYZ5DypZSb99K3tTrmb8DCGP78HSRT/1bqbsPpnl66gpbh5I60rJdQ17QKUlIo+ngAZlvzpVb8++42gr88NnGGrIusCLGQTCz4UKJoQSS8d9yc644U6zQzqkqGQhAmtB+CTpD6FHWJB113cDaPtpxCWBe0FlVOwnr04DDSXyhV1sDeALl7ngwAqK9N+1Lfh0pssRGtJ3S4QVUZQlNHyszl/l0e8+RQcjHFAugCXFdH9r1jTFmhzhcxWMd0toscLvnebUJJfBqhLyC4vGuKfFVBfS7Pe7o/P6Ap5y4r3KWVA/P1iqC/CFaXl0GB9GyJJcVgYYoG+gMT7rF1X8x9N+7izvYs94N6NoOBO/7KnPCEKhQZPvL4okHYDkEaZCCIxHPJpobH4sW9MUrgydNSKzbQLmeJn4d7tKDBEuLjTNsWU7coomJ6k5neihkxJ5W4C1+k9gduPONDfI+koA19w6HFcnF3A2f5ile2v3BXd6P9MLe2U+kr/jdnoRxM/dKH15+mR8bJV4fxKefSqnLDhe01tFRgIu8fPYdzg+binyZxRjcdqV7aAT0VECWDPT1rsaN6+Eg3r0Ziz0qdnK7ueX26IlkBZGGkvt5hIFJC0yB5wzM/wm2DLfC5l/F78aoo0KTXpYJxibKyvCI0wUs+5
 TnrgoAVY
 fQ1CFZEK6aQcI47T74anDN85QnqNqCN625p4zitctPQt8HBNzZwJAGWWgN8gZad+NqxjLjYFxaPQJ3GQEDBByJpz0FLt2u858F7hB4woUGmTbs3hFll7to6fPAokf0m+HrHX/TVYbZe53eP7LIlC6i7z6g0fC3nB4ybrx/jVOuRT3cvjRcwxmOsel+GkK18v2Qo3c6MFs3H3tPeZtGV7lxoOw56/nj7TguGGCjdwrYyDlActDwjAL0jbZ1zxk2kPFutypWRmbOgudd2iOXNrgSo3Pw4zbFcUunaSVIXkR+56ZbjRolUvOo02zRqHM2ltGKibjZHoRbTmtAfsghBWWry0zqkFzXxf8z8y7K1i/lejLMd9cXY2OdGOKaI01/EvkFOfVVvIXI/pv5LXbuq78m7U0wdjWaD5di52OhKoIlnuvYDUw8oYEKUgJHk5KspsJ0J3iBw83tNc9PsXBdsEObd96Q0d7dfwgg6AmCQ1dzyom6PJ4osb3KdKjMUMQTb1txyaBkJhOqJfF45bcB19xBLbInOo7L3RJ8wxMwRIfPKS+rv8fPaQQCHZiRi0/TEaB2WKuUVgcB0v7uEE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The rust null block driver plans to rely on preloading xarray nodes from
the radix_tree_node_cachep kmem_cache.

Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 lib/radix-tree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/lib/radix-tree.c b/lib/radix-tree.c
index 976b9bd02a1b..1cf0012b15ad 100644
--- a/lib/radix-tree.c
+++ b/lib/radix-tree.c
@@ -1598,10 +1598,16 @@ void __init radix_tree_init(void)
 	BUILD_BUG_ON(RADIX_TREE_MAX_TAGS + __GFP_BITS_SHIFT > 32);
 	BUILD_BUG_ON(ROOT_IS_IDR & ~GFP_ZONEMASK);
 	BUILD_BUG_ON(XA_CHUNK_SIZE > 255);
-	radix_tree_node_cachep = kmem_cache_create("radix_tree_node",
-			sizeof(struct radix_tree_node), 0,
-			SLAB_PANIC | SLAB_RECLAIM_ACCOUNT,
-			radix_tree_node_ctor);
+
+	struct kmem_cache_args args = {
+		.ctor = radix_tree_node_ctor,
+		.sheaf_capacity = 64,
+	};
+
+	radix_tree_node_cachep = kmem_cache_create(
+		"radix_tree_node", sizeof(struct radix_tree_node), &args,
+		SLAB_PANIC | SLAB_RECLAIM_ACCOUNT);
+
 	ret = cpuhp_setup_state_nocalls(CPUHP_RADIX_DEAD, "lib/radix:dead",
 					NULL, radix_tree_cpu_dead);
 	WARN_ON(ret < 0);

-- 
2.54.0




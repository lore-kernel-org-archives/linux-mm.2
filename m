Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D31BB606A6AC
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmVDXGTe
Received: by kanga.kvack.org (Postfix)
	id 6DE606B00EF; Thu,  3 Dec 2026 08:42:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B6026B05B1; Thu,  3 Dec 2026 08:42:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F2BD6B05B7; Thu,  3 Dec 2026 08:42:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 438726B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:42:36 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C8BAB16069F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:42:35 +0000 (UTC)
X-FDA: 85502786670.02.F4094A6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id E553780011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:42:33 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nmVDXGTe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796305354;
	b=ShPR+CY0x6j5UiiYKgOxRidnSQ555RjCjVjqwoSF7G0Dbsi6ImXAPHrmCp7Taul5J2yWH+
	xNKgHCCFDKADyptvDDnbUa1pn6vqlVcPl9iKyqX/0gDlfFc95C4BMeaHDYLUb5HnUKdTwx
	JDqW8pMsPAPyrYhk7qdh/QjRtrUBvXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796305354;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Pm9BMt8IKPQ7U2Xbh6WNxfeAOfmdLucXIMa+Gdyqqfc=;
	b=fAbeCorKUcJu/GHryz/pfSz5QsIvIdSE8ThRIWWvAZTm7NtyZfXFjbNqPLMgDgXbPY8jUE
	mcSMlNZ07OIuSOYGUJBp7OC7MvD2ORlaNNS2P1Ia9KZeN96bPQDK2F8OZe2GSG1Uu4BRiU
	wzLPoFQbzd2h3cOdotjK2GHhST4Yuv4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nmVDXGTe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2531D45354;
	Thu,  3 Dec 2026 13:42:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD441F00896;
	Thu,  3 Dec 2026 13:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305353;
	bh=Pm9BMt8IKPQ7U2Xbh6WNxfeAOfmdLucXIMa+Gdyqqfc=;
	h=From:Subject:Date:To:Cc;
	b=nmVDXGTeAaoPrICqWotv2xDamKIeMoeUThXVUEEnTP36dadQtdCPOMxatr/bNQVcj
	 u6N0greJVL2XJujSS9+XEcfbd3f99GWgn8PQJPs1vWpSKB0NWMmg348V6qX9qRnE55
	 n8eIkYP4pdVp37ajy31Y5pii28E2c98IJaxoMl9uC3t5oNzRFGkQH4VNSYiAYs/S7V
	 0ucVFzWm0Vg9SVO6fV7T7BL4TWXYz7WrJf2TzIAq8aDwRCPWSIQSLkOCBKMya67yGq
	 7y+pMJpU98Iw15HtbmPjmpiGD3kgLdM3zlf4DFsv1cYOZS9IdahhO/RCplCenoYb5d
	 k7dhbtbo1uzRg==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Subject: [PATCH v2 0/3] kmem_buckets entry point rework
Date: Thu, 03 Dec 2026 14:42:17 +0100
Message-Id: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALlxEWsC/22NQQ6CMBBFr0K6dgxTtIgr72FYtDhCBVszRZSQ3
 l1Aly5f8v97kwjEloI4JpNgGmyw3s0gN4moGu1qAnuZWchUKkRU0N511/kKyPU8AtPLcws6RSU
 LlIU6GDFfH0xX+1615/LL4WluVPWLa1k0NvSex7U74LL7JeTuf2JASCHLDaoMtcrN/tQSO+q2n
 mtRxhg/k9Ed+8sAAAA=
X-Change-ID: 20261116-kmalloc-entry-rework-a0162912968b
To: Harry Yoo <harry@kernel.org>
Cc: Chris Down <chris@chrisdown.name>, Kees Cook <kees@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Queue-Id: E553780011
X-Rspamd-Server: rspam12
X-Stat-Signature: r6nbwxri8u8xfbkyhdq1ughripswk4a7
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796305353-131377
X-HE-Meta: U2FsdGVkX1+3+md5IUutxtLJzy27xqy34j5qAVsmRgBcXUEModQZ4MkFII8/1Y2QmD7aD68zfegZm2dBrA69rcf/XWUcboja9sm1G7EMIG3Z2ODSZzBHUyB2SrCM49aS2fGULodjp8vHMXHWCimODJznd4cDK4OgrGVscUQxQEm5YyuRT4Yze0xrPIIeTWnTMjaajv3WMWiWt+95nGM45MZliW0HcG5j3C+PMGi96uTXPoVEhbHrGYZlnMAVP8a7k7iCt4ZxyCah5IkGcAX7Q653LQOlx5SjiAnWviUrzPfXBOIBTk9ffFsHduTN5HQfJtU1k4vTYDqtFj6+lgS0pBfRygVQ6AhWuZ0GV/hrqq00NOOeNWYgidtJ+sA5q9RyXzAsqVYAOr6EdoZTn3DuFj+zDrZi1AWaMxMeEr4STQ9NOXAvGDU+t1xHHUO4GOTbidT5H/vFZC04TZWm3UgHlzaef373l2WWzxg3kQ3ibZwbkhqdbsBjz5wo11d1yCsBPY+vHxb48ns1XK7HAW1hsm3PH6Tqck+vx7IWcFcMl8RnJTpfUwASwzYu3xrN3IbXwa58chF3+6vq2JesqGH9Y3H8LfgSxnH0uYYvyEoN7wJCT9kWrl/QhsCRdXKgiPw8X4F66/OaXB7Q2Y5a/GwdWOTjeqiGF+EiwWdMBWUAM7eFQVWP1jaYsXgK11+boC5JLV3rgwUG9sSfU/FfEhHYzPQpCdbJ9RDLxjSjYKAI9G4bVW8jN/ZVfNik+1xF2ZZQ6e8k9Qr7CJU2rrd0rKG8xjkvafc1q4ID85uJ5vYi9pKvr0dhbAiuw3tNt3Zy685gXDzAcI83f+jDAs+TyuRVt5S/JNPtcAw2VNh5/91BxpRut5tn+c/xF/AbVYUJWSQmxbgtNDl7KTPo/CR8x9iQYtiLc+G6zo/MLPrOz3cLlUChVzXHmDUJnmk7N1pm+cD3y1Fa0M/NraWDFI18Ynb
 /Jc65YVj
 9RP+x4MK7IAvAXlwWvU9BzhZZFrgJPRwer/8BWKmYVx7hf8OgmPV8z+BvYgBfBtdUW5Pq+Jbvs5i+q/ckRpb2lIyRu+trD9y8jvI1YDWbjMreZoG1SCIkC9q9R8cVKF/PEOKm4XLirxnjEL6ERdZCA/UaoTW+Ss+YXYXAQmHv1s2L9L43jgxEVZN5i2zD8d9Fwd68PozGeV5emK8Qbz5MMgEnMe9wsiD1CcRvmuJIbwrnbLEm3UP5+Tyi2DR3LIA13eBtyUAwenJDoNv1iW7EXxG+t5ZWrPobR0O6+iQYOWEZRBhZ4nnRFVsASNyGzBon3E5+w09FQaiaZDxHPBr2RRskKgap3q/MTqh2NFrdk9HGme+3aokuZ3FE3Jfbq/QC9oVscc9f8cZ+aY4B6Sn3ibh38pE+2ZCNdBUvrmK8nQoDL1QtHSAhGtSqRE4XZcW9c8KEm1wzXr7PF3CjrYbIWC+utyPM6M5t5ghdNY3SG6mEZIQrSVMgIJG2coogWBKW9L1kiOGt0gVYErlnVIH8ViIuD6WKTtyC9c8SWm2/2VIl0L01yllQmHXxD5hV+0Kw5b8br1FHJJp0hR11yxmME0o+2LGY0yhhUIwcKjdsmVbuu0GPTW02yM+Rng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When pondering the boot-time slab hardening features patchset [1] it
occured to me that the kmem_buckets handling could be redone in a way
that there are no kmem_buckets pointers in kmalloc_node() and two more
functions, and we can drop some of the tedious parameter declaring and
passing macros (except those for randomizing tokens).

So instead add own entry points for kmem_buckets enabled allocations.

The first patch is a preparatory cleanup. In v1 it also attempted to
make the new entry points cheaper (in terms of binary size) by making a
bet that one extra call in the allocation fastpath is better than many
functions inlining the same code.

Since it was however visible as 10% slowdown in the proposed slab kunit
benchmark [2], in v2 the new intermediate function is also inlined. It
still removes some duplicated code) and we pay the binary size of the
new entry points (about 1k each). In the last patch we however save
passing an unnecessary bucket parameter in all the kmalloc_node()
callers.

With v2, the benchmark [2] shows no difference in performance.

If this is accepted, [1] should be rebased on it as it makes the
slab_buckets boot-time handling really straightforward. In fact
CONFIG_SLAB_BUCKETS could be repurposed to only control the default
behavior, while the code is always compiled in.

[1] https://lore.kernel.org/all/cover.1794506262.git.chris@chrisdown.name/
[2] https://lore.kernel.org/all/20261129212551.1812084-3-rientjes@google.com/

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
Changes in v2:
- Make sure token parameter is passed to the new entry points (Harry).
- Inline ___do_kmalloc_node() as explained above.
- Link to v1: https://patch.msgid.link/20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org

---
Vlastimil Babka (SUSE) (3):
      mm/slab: add ___do_kmalloc_node() to deduplicate code
      mm/slab: add own entry points for kmem_buckets_alloc() family
      mm/slab: drop BUCKET_PARAMS and KMALLOC_PARAMS macros

 include/linux/slab.h |  64 ++++++++++------------
 mm/slub.c            | 149 +++++++++++++++++++++++++++++++++++----------------
 2 files changed, 133 insertions(+), 80 deletions(-)
---
base-commit: bc8dbe6c5b86e3e6331f589166afb7d310b604d2
change-id: 20261116-kmalloc-entry-rework-a0162912968b



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB152606A6B7
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 08:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OE17QOKE
Received: by kanga.kvack.org (Postfix)
	id BBF4C6B05B0; Thu, 31 Dec 2026 03:35:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B68536B05B1; Thu, 31 Dec 2026 03:35:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A32676B05B2; Thu, 31 Dec 2026 03:35:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 78EED6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:35:35 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D2AEBC0D1F
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:35:34 +0000 (UTC)
X-FDA: 85603619388.08.1DBE689
Received: from out-153.mta1.migadu.com (out-153.mta1.migadu.com [95.215.58.153])
	by imf11.hostedemail.com (Postfix) with ESMTP id 99D2240002
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:35:32 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OE17QOKE;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.153 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798706133;
	b=pyOCjMR9c8UO+W2drlD5CGstCZXpm8EHLa5SnJqEkWsJzhb1XnzdC4hgK8+0GF0cYNYoe6
	1DEPv/0N2IgkIZz+uFx3s5q7Emmc6/ZWhZ2zScHAqUUjEWzQBvAtDqMhwXyEN06xLLQe+9
	cSOt8RHvTJXc1eZTnlhnkGH/24FGx8A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798706133;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dem6FjNomCOC5vxdVE0wEqEnDPBmgMFdq3B9ohXx8nc=;
	b=cQpoLMz0WPbgU4fZ/gdb6oxlBC/iU8q/Qy6P44htZp81v2+u77tv6JRydidr2aGnE1q59V
	qTB4rwSXp3+O7HaTZlznkRZPz8DyGNiJ0+T6ZdxcswJrJ0w3Ky8q1HVveyR5QBMDqQOCMx
	GyvKbxyQv+dr4XDbFJXhn0B5C1zjkOQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OE17QOKE;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.153 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=OTh0PdUwZc3mfY/oOKPVVsPGA2IBNDSTyGK0hUoC8dI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798706130; v=1; x=1799310930;
 b=OE17QOKEht8Ikoy89AKURPBomA0m5kue2SnQs/XzSSnhQvC1rkkLwHN/ljBUZUBSeWvVvd1r
 LQ1gBhESnmdTSQttM57tBuix/EcfBqG7W+R5k2zVYbh3wapUO/MHahbnTHj0yBVe+s8qnG4riB3
 HrBl6C6+Y+kWukZzdRI5ln+A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2110751d6d339e9c;
	Thu, 31 Dec 2026 08:35:27 +0000
X-Mizu-Trace-ID: 2110751d6d339e9c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC PATCH] mm: mglru: make reset_batch_size() lockless
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261230103725.3728042-1-vernon2gm@gmail.com>
Date: Thu, 31 Dec 2026 16:35:09 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 kasong@tencent.com,
 baohua@kernel.org,
 Qi Zheng <qi.zheng@linux.dev>,
 axelrasmussen@google.com,
 baoquan.he@linux.dev,
 Johannes Weiner <hannes@cmpxchg.org>,
 mhocko@kernel.org,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org,
 cgroups@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>
Content-Transfer-Encoding: 7bit
Message-Id: <DD56FB16-8824-46DE-9690-2C94FD7DF76A@linux.dev>
References: <20261230103725.3728042-1-vernon2gm@gmail.com>
To: Vernon Yang <vernon2gm@gmail.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Stat-Signature: 67pd37pf7ehoeji45cowjrazuyrxz31m
X-Rspam-User:
X-Rspamd-Queue-Id: 99D2240002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798706132-191847
X-HE-Meta: U2FsdGVkX19JCTgklqu49BjPFjP0uEyqx68SzPKcdHvOPuijTGTDjSPPUsajNAu2MW/nmre2UbusBBxC7K0vt13jzqntr0+h9yjgvX/hC9HDFpKZrsYLrjiTUK99yyMhs35Duvgd8g2rIWiAogv/Tr5aSqJwRFtK/JC5Fhdnpl5l8poH9qg8sM1O+JM5+LYk105QneeJuWFYjZHWEWJz5lHdk/ROW4jW5EirXcvtorYX0TncIO61IOl1UcrsDsO4WuK3dRedAeTI0FpMHz91jAWtUsdlpGCzYb/VdOlaaRsEhGOmZd/lIYgeO4/EmarPHBTnvJ2Fqde/ImF/x/ekJtIXM996iaNLCFelXURNeG1lD9Rb2v/JINocY6rG9TKyNW4wuKLuejEKK748SNxTzH9jcVH5G6oTG/7fU0MZtKQpeMUvRQMDeCVJxAyRMaln7UdBbiTCzuEBmRfev+cxhMbTR+xpU5NtN7Q/hgiWpr4JBq0d2TF9drMWHpo28Pb//iFBIqMayxeDwVaBUfKQrBL4ib3HHkYHztWyIKYvctkLzJNsJUw2UDbklIDv+Q7pLM5SC5PzjgqJTZcepwwEVcJFOTkM4BDlzpHfTv280Zly1WYyS+TxIWeeuMVj+bVo7MgWCnA0sU03NEEx14pcnqggGflgXlWtETSmxXiwtwcw//8SDPxbS0KpDtt6n4GblU36piEFrOCK8GABWRPMACQPjhlKzdxN4UWo4IGw4v3dJHKYwfLrzHubZY45BAM1O4gZnqFnUng0ROOo+aluCMZDXQg2b8LU3rG0GTodmSfYrmGBlanx6e56cCD4a9Uh5W6Z5FC0Fuh0UFOVq2DtTpcGQP0AzPq/gX2ev8Rbkx6les5pnVCgKG0HehJgKms6JodVfBEB29FFLSp8fYxlXoh3QOWPwgHL41q8YWUcaetxT8orjdV4C0/zb/MBbx9P2FPkaDsj3nGpceW0iyV
 wtVuEXLB
 Awh6QpphDrLHg1hyI3YuDjN+rq+UhOZVazu84hWEyKpe+riezSEdsm1ul1vaC5RlKXlgniuV+VKnh1TB2IVgFFVvDn0GHYEEEflbRiNGqy+Z6eHzAwOBnRsgzt917RYL24kRkbUkk3IrRxW5MamWE4fwsxM/CJFpzcAsHNsgE8bjfO/vwMeNB8eFqy0xxTZgvsQwpCuTr52QZkfYCGkCzBslaiI5VAd/p0J1wWmJU2TjI0m+Nob49ljnom2N6YkUlV7IM/04emSWBVyCDI9bZe2bT+7fceJFH68v2pqzoOVUpb2Lix5+5q1TalaNpCXD/yIe8bGsp6zNnlu/ZJG0jpSDDqI8gCbhFbflEXxVKteljVNlLG8b9crJvwX3LcaKJUWS4yzhDYRMw/Oz+1FmWSDVyMMHvWV/pKr/TqmTpsapKWgNHEnLreKMT1yvtE/nYKX8C0tL86mJHbfLuol2tsOa6MvG/qauHVfd67WVYYaZE1WskItRUgxluwj54ZTLgpPgneeqo4hTWyJoa5uVMuUduOg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 30, 2026, at 18:37, Vernon Yang <vernon2gm@gmail.com> wrote:
> 
> From: Vernon Yang <yanglincheng@kylinos.cn>
> 
> Since commit 89f1c798647f ("mm/mglru: make generation page counters
> atomic") converted lrugen->nr_pages to atomic_long_t and
> commit 2f024fd54c2c ("mm/memcontrol: allow update of LRU statistic
> without holding LRU lock") introduced __update_lru_size_lockless(),
> updating generation page counters and active/inactive LRU size counters
> no longer requires lruvec->lru_lock.
> 
> However, reset_batch_size() still acquires lruvec->lru_lock via
> lruvec_live_lock_irq() even though every counter it updates is safe
> without the spinlock. This causes unnecessary lru_lock contention
> after each batch in walk_mm() and after lru_gen_look_around() in
> evict_folios().
> 
> Convert reset_batch_size() to run locklessly under rcu_read_lock()
> using __lruvec_get_live() and __update_lru_size_lockless().
> 
> Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>




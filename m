Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E37AD606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 13:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EPF2fVV0
Received: by kanga.kvack.org (Postfix)
	id B6E3D6B05D0; Wed, 30 Dec 2026 08:34:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1E5B6B05D1; Wed, 30 Dec 2026 08:34:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E6E66B05D2; Wed, 30 Dec 2026 08:34:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 727426B05D0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:34:32 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D5795A0AD3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:34:31 +0000 (UTC)
X-FDA: 85600743942.19.07E6B61
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1E60B10000A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:34:24 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=EPF2fVV0;
	spf=pass (imf05.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798637670;
	b=cp5W9ghQM/kEbhXVaWANeWJMv+qNT8G3T+a9wnKmgo+NnYNXmG5458Vsq5Xauys6FX/hkS
	0ajQw3IBsZxor4o5N5ZRtS0L4nh1A17Tm8LM5XsxINYX7C3L3As2R5mYLgGQ8UK3hF+jEh
	eEZGNWtaTi01ByJoSPF8sNurER11WSc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798637670;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rT28FjIoLMRZV+vwIBemI+Yo7dLKWMrUcDU8OLzfBsI=;
	b=W/KiC4Cq58vp/EcxzVkw0uAQ8bfFYIJaYmZ43o5u73OJ6Ib98gHh7eIWLBvU55WyzkueVN
	WxXyasx/LcI49zY7UatuSMqQ3J03L4UgvJAs5S1d6VWk0GK+ggUtsfhBimGNdJMh3+53D1
	AAmlyVlmMDeQXMtGrdiF8K1ETjhM1LY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=EPF2fVV0;
	spf=pass (imf05.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798637661; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=rT28FjIoLMRZV+vwIBemI+Yo7dLKWMrUcDU8OLzfBsI=;
	b=EPF2fVV0Y7oZjzgbOPbpWq3BiQfnP0Qi/XsFPCffeR1+JD06rfRnJA5vDJi3XeIZDLutiiZifngAM9iBFDsRPn5OnrJfmYX+ppuroyht7mOoIUPgj0yTa/0mIzdISq7GhaVVlNJnY28YohaYjcEvqCR2XTtcawDtXw+WmVBsAKQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R391e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XJ5e.zR_1798637659;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ5e.zR_1798637659 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 21:34:21 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: muchun.song@linux.dev
Cc: akpm@linux-foundation.org,
	alex@ghiti.fr,
	anup@brainfault.org,
	aou@eecs.berkeley.edu,
	cuiyunhui@bytedance.com,
	david@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	jszhang@kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-riscv@lists.infradead.org,
	palmer@dabbelt.com,
	pjw@kernel.org,
	rppt@kernel.org
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf kernel PTEs
Date: Wed, 30 Dec 2026 21:34:16 +0800
Message-Id: <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
References: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8r8axai3it7owwcma6bysq79nou6ojtn
X-Rspam-User:
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 1E60B10000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1798637664-477899
X-HE-Meta: U2FsdGVkX19iCAvEBrFS/Vpf5QwIU6AKG8CJAKuwharp3N6p3nraBC8qR4FyifJ5HqpQIv6SNy69auknJHrsDBXR1rrPIV4CmjT6abIY8RG+UIMs8onEr5bnYsr5z89ZFdM2xqtBeicSuHgJPBuIqw8Ufo2U0rI67oynfwBm2WkL14VV15YbFj27ZzwpGhVNcJOR1vGge3JgNlfItVGFT7IFz8zh6X6z4shyysJ+W3KjBPPZkMdeN5QtPXSlXiYLMy2iQCS9p07CzjL2XUjUalvHnF/Jdn7aNE8lzHRjSbuuOixso/QhfeAnrNgpyDlod8iTzAIghM8YK9MoYTulAZZYF4GqbHwofgoYPCf5TzvodN2AdwyFoTduQagUBUPrh90i2+r4YbwNTPXiU5REX3bh6ZCmX2DKikvGtdp9mK+8gTEohuaAhtSuNMJnta0f0eXfw90Nneof+ZbNTdQd8KFXy5o37qDkn7bvxi91rmkaSBQ91w66U/eyU4LXXMlyAMmMeKDIiWyWQpEwlSS9eRYt4CoSxLqk/WIJPiETYrgnPIgix2qV9g9lKB2abcLCz3PizBzD6bbyUWhX+FNOAEwuk91jlDc9Qp0ThFd0AUk40cyTEEfAXxYPLq+7783gNPER5s0irZLA/i6fG5KlJMHKhZdk9UgB7zO4GEKadpua9/KObLsHn6SgOe0mn1A4BkaABFPNgSjjg/jfpvuoZKI4uiNbpjIn0vnpQ4TXZVWa7Dmljhba6NMPCV9AiJ053M/TKQ8oS8DU+uxunMqxfA0WgOt5j++mRrY+WSPMcABAE75PUF+O+TV57sUp4z9tXhmEgi2BbqNAcI+Mm/cm2N1hawaH0eWmBkymN4ZwqjHTVZeFYkcG7nLXastQNii9MhT++XlquAByF/PhKKTmz/kdglfBd1XVom0ejFTqqtSr2FnnnIbboqfnZD8gvFu3B0qOd5EHRpGVHNVt1M4
 gt1RduFh
 OaRFkK2+15wNL+SN+TVPXG0Py7p0bwPY5wOQlIafbasPbIPtlvE1HcnbExGJ2z7ToLrOvFy88NRpBQQNeBHBlCIegx1DvZAF+jCB7UCZ5eq3EnXd9Xqa86iSiFUR9npfGxzIJnqSKoZ4YfN2XdJq1hOsLeZ6GIC2vgulXcjyBC4sPG9p/kPA/IBT3Pb6EH/RQuOIQrAiEOgm7So7A89xW/99K4uUQ5xXkBRyctcp861R5v5xp76eo7p0aA2IqROd6h/JzBxRfCKswOdwyceGEI46g4AC5rdUYBApvo3QZwtLBxC7OnK+mpdxLWxrTYKgBpbbF39W0vbF/X2XAEVgiK/QI8WggaO7qxXf9rz7z5K2XM8TNy5EOwthnenIiqKNfRzEoVnjD37jD9Gkd5MECDY8J+LAzkB4f5m1zL/7NTRHLLalr9gxyj1G2dCjgeaX6PBPit62U83jMzdI2WK8G8YuP2q8mcIcIA7o32kThQznySXZBMLZVc0v3rw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for your feedback.

>Do you have any performance data to support this? As a distribution
>vendor, it's hard to decide whether to enable a build-time config
>tied to specific hardware behavior, since it breaks the generic nature
>of a distro kernel.
>

I don't have performance data from real hardware yet. I hope to get
access to suitable hardware in the future to evaluate the potential
performance gains from this optimization.

>If the worst case on unsupported hardware is simply no benefit (no
>regression or functional issues), why not just enable it by default?
>Otherwise, if it can hurt certain implementations, handling it dynamically
>at runtime (e.g., via an extension or errata) would be much better
>than adding a default-off Kconfig.
>

Regarding the Kconfig option, the RISC-V Privileged Architecture,
Section 11.1.3.1, Addressing and Memory Protection [1], states that:

  "For non-leaf PTEs, the global setting implies that all mappings
  in the subsequent levels of the page table are global. Note that
  failing to mark a global mapping as global merely reduces performance"

Setting the G bit in a non-leaf PTE is already defined by the
architecture and does not require an additional ISA extension.

For implementations that do not take advantage of the G bit in
non-leaf PTEs to reuse cached page table entries across ASIDs, I
would expect this change to have no functional impact or performance
penalty.

Given that, I'm inclined to drop CONFIG_RISCV_NONLEAF_G and enable
this optimization unconditionally for the selected shared kernel
mappings on RV64 with an MMU.

I'd also like to hear what others think about this approach.

[1] https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html#translation

Thanks,
Fangyu

>Thanks,
>Muchun


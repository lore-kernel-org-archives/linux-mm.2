Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD12E606A329
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 18:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=M3Wd1yA7
Received: by kanga.kvack.org (Postfix)
	id DEAE46B05CD; Wed, 16 Dec 2026 13:38:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA14C6B05CE; Wed, 16 Dec 2026 13:38:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C89BA6B05CF; Wed, 16 Dec 2026 13:38:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A9BF06B05CD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:38:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 44A2C160ADF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:38:55 +0000 (UTC)
X-FDA: 85550707830.01.3A9DF14
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf02.hostedemail.com (Postfix) with ESMTP id 6B7DB80018
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:38:53 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=M3Wd1yA7;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797446333;
	b=09m3Yr/ld+32zOAZjorWdN+/G9n6x0iUO85J5rz6xQud+Fhn5s5/TOrpKaHt6Q80F6Tfio
	ImBn4xbTUlhOKb1u+fBLbj9YJEPvALhr3ur3IYpEsI35HPQ4i/P2wQ9+BdSPr7QdmoGbAx
	b85I28bztqq7jO1nsc/ewVnmRn/p4j4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797446333;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fBKjSv6G0izXEesvB8TIh/xaF8qCdLlsWmd/wdTh92c=;
	b=0qgqVGlkv9RGtrd2vPPdx4tadkpIJ42d98LtLvjVSm35jCQqP6Zymbet0PY0LxsrJ+SNtv
	q4nksEY7gg1VIqJ/Mox7v/qPfT3wA1aJGgyrPf50maWKpvpo1kxKns0AxZjL/phssHjU7I
	2++oqvwOBeAi+Zx23QfUkQXSslbtNv4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=M3Wd1yA7;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56030093250so31768611cf.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446332; x=1798051132; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fBKjSv6G0izXEesvB8TIh/xaF8qCdLlsWmd/wdTh92c=;
        b=M3Wd1yA7ORKvwB5w2nVF3Sr9LLn7krl+EAcIypgWr8X5jkUzGvIAsOwQSWM2jxaHSw
         alF/SCYm2MIrNVu9bOtzFjyADQ3gOp75nAmLDk7yIKxblJR2IhFP8KiWHAKqyWBHxE0k
         aw8v8hrop6GsDVILTnOuff7w4OrwlPY0TfiPoME2KhJVQSOP0UhRtDBOTZ084NPeoygJ
         Som4R5oLKhBBhX6/Y6OuLJ/RvshC7ld71a/lMeMuMQ13SeFfFlgZtYmFXDECT3S6cuDv
         f8/4KQT6iqtLvjR8v0BnF2GsB/vUFMol2V9XOTHA32oOkdWBK3E6hLnD6rt6sW82EoCB
         DTYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446332; x=1798051132;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBKjSv6G0izXEesvB8TIh/xaF8qCdLlsWmd/wdTh92c=;
        b=lBmfLwfUCg/lwocLrX6He6n9v7a3TXYUeMJWRPCLsU6SSj4rWqPjypWdzHvoWrRRhP
         0B1p27iD9z3Tb106le23DtbAByBWnQiSGq+HGY6weLY5zh/s+43AI4xmg/sgs4DYvKMs
         ijP1ZT8xkUAX+CRwv98eiXbMoobn/WkMmQCdN5LhbpIX5hAV1KjRxrFrv3HbiTpT8ssL
         UsuPNmjSsIDysOlBpwVgO1cffTGEAbEZ4rPS4slkyNjddgTwQTlz20gBiUtn1KNLbxse
         1dz3MA6BuQPreHOuG3hffTwFuwl1SqfqBzxkQT44WFvEGH4yudTmDOVc7u1enwuh7l4K
         S/jw==
X-Forwarded-Encrypted: i=1; AL+hErHLGn7L5SCGFzlMql67oBEkTB+C92lkhSPkGgfGcMtn98s0It4u/92G8MMQfEvQO8VbOGAno+ecYg==@kvack.org
X-Gm-Message-State: AB4q+uG+O23KFk9sjSYE9pKCVb8A7YhkUVYksoh8A6BgS12Vlp3/5dd7
	tx8LlWHXCJ1DK9tg792qoV83hu27uOzvuhyB3o+5v+1YGqglkgrJFmGj/k+tcuUaHNk=
X-Gm-Gg: AZFdTZcLlFCjrVIls+S5hAAVVHlfcKzKGacraXAbO5fvDRvbEYG2tQNyAIInWt+19jZ
	wDrtaqlG/im3DAxB4IwAVPWFlxx2jdrluGoFwWWvCC5MoyGXjEx9caHQ3/aR84pfr50boT/7cGY
	8PMKu+aTJmwiwH62iyWrUHhdnfP9UFiClV5y0mlZr5C1qVg3kWuWototJlUhZvgA1XKCQr0FayR
	1c6ISwRMPHF2nNwoHKQ2bGY9AOO1gT5OS++ytNRQs7LN21REVuyzh8TYmWnIpmHpfGkdBg9TQOQ
	AcGXPJdXk6rb+xevCbLK0n+2YJdYxl2NSFpKqx39HUiq3qdPHCvX+DQgDpWogDnx3z1hH4Yg+oq
	J+9O3pRwYnwrSiURIwadcEIKrQdZfhFLxUdWs/aUdMFFoDnpW/DKhjU0m1pxUDz44MzRL85w86+
	IexUzMX8L0PV2+wZpo3lyArt2PDvGejODRHqL8+1VU6IaHqOfX6jWD5s1BOGxxRu8qMiLahRt6X
	EyYAZcuiHqkFopzud/CIK6LMPoiHPr6mvpirG45jh/U97lIzTOpV2sICbs6jUeNcJ84+YrBKL9r
	sQD1cbf+3sXNxy3yLG2t+t0JQ3a/N47sHqnkqSj3jOZHO85vV53dKDT/KEtucGoNBGU98qjM28W
	WxMKyNyuVwnet1zw3HtrX3YjpRNA1aA4E/GGWDo1HGe2XhLCr
X-Received: by 2002:a05:622a:191f:b0:55d:876:8691 with SMTP id d75a77b69052e-5603dcf7dd9mr57887371cf.4.1797446332572;
        Wed, 16 Dec 2026 10:38:52 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0a31sm25213971cf.26.2026.12.16.10.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:38:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 3/8] sched/numa: scan read-only file mappings in
 tiering mode
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, linux-mm@kvack.org, 
 kernel-team@meta.com, david@kernel.org, liam@infradead.org, 
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, 
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, 
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
 ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
 ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
 lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
 akpm@linux-foundation.org, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
 ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
 apopple@nvidia.com, ljs@kernel.org, surenb@google.com, 
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, 
 yujie.liu@intel.com, raghavendra.kt@amd.com
In-Reply-To: <sashiko-outbox-262374@kernel.org>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-4-gourry@gourry.net>
 <sashiko-outbox-262374@kernel.org>
Date: Wed, 16 Dec 2026 13:38:51 -0500
Message-Id: <179744633124.1830275.5801495638060469337.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: qw5e5ksjzh674a3whhdmt9xfbcc81fx8
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6B7DB80018
X-Rspamd-Server: rspam01
X-HE-Tag: 1797446333-548979
X-HE-Meta: U2FsdGVkX1+Y8EqUAwITAEctdIHFNgHBKCdoWDMz68V63hDtdwsDO1+1tTf8bNi2YtqvlrZb9kxaVYJesxocM7102MCKVo92fHyldpbW2/05Nij9iChZWFwqj7szzSNJJDHt6hJ206tW370dG73wLF9KbLVYPnpXAdrQptGjPbFIZ8pKycjWZDHErkH0dU43GMAcDhtrEIjBDqT0VWatjPoNWgIjuyjF6+dnxocrV9PY0plNX6W5oYO4Bl4RnGTX5I+t9OgtMfgYO4bYgMvNnaZTypEWQZfkFFFhY+uEYnY5J4wjbVZbyI9K2JdXS6p1w/0lI0Vzn3rSdqsJVjgHzs/OkntMB0U7Ey/xnAQ3BfyQSGXZtQ5wnOezqzf3ehXzfqO4A1DaIL2zvB6uQUpbbAzcKYAuyb+7xZ4b9jPnI7xlfzIFC3UaMHtkMUo/VUZk9qgaRRnFxzUgB2Lh/NNsOJ+JfrrsAlbhEaGC2Pevv9BK8ZyxKEGXsuDoTeOhlJg0kBtmdaGntCRmzxQ6unmPdhMYMSvjRs4ql3k+Ys3RJ6lVbs9royxQKMS2Oo15JX5K4tXsQMPBlyBeBPmK1EJSgJJ8a/c2oTfMpxWAccYFOThUSCjN7uRDNRqdHHk0lx+agKMq5IpPMb/W6/6L4nn4QmteFQMlJ0SsEGwWW2U4I+Om1eTVaK+5jRXtZ+vjRrxOu6Wz6eEUULB0ZuMZOfCrX7NKxscNvBlWx/+i7ixlj+2Y2Yce+n5X0olrxSt4JmWdBNAVnMt9HRaspGXQLhVIQBqtneMcvagMq76MGXjGBXgsl6e8Jv9Lf3fZpgIPIdV5pBSU/kaJMi+1gBHNrcvY2Vi3XFwRbyaBkhlThiVwV5GfXk1cY+gjREmsGgu44scc41bOUKQdKQmH78XPv4eM1akJUefIfOp3rrqvD1WsY/y/TH14z0PFjN5Yapmje50iiC95d/yAy1Uq7L83kIf
 q6vFsu/A
 4iDJB/C0IqJkPsR8Hn5ZrohxCzPrTfINJ7n2/EEXkuIe7amwP0kbWyZ6RWQLrNMglksneGYdqO8U9neOCPPdkWiqxoGj0J9RfGc8u3hoTQ/sCMj6QRQZ4IdS5bISNkKPeE/aGcedyeltjBG+upMUMSoLLR3z8oBCYy3oa/w/0/gb9JDCmk622Tw0vuvlUFPu3ixELjSALLSaKAJuJAi7qMS2TunNZnkAdrpsVhMYcuaIs4T9zERbsJIgK6vhS0c01JF1dSGVVxt1w3ni+z1BMgWgiQI53j69EUNxChcGhPIPKNnMx6zROINV3R0mXK1/RFXLItlIJNg1M2Y4QEbgCV+7WW4Zvc8IMt9XT/UPsp5A3JHCCq5CRcy5oyAvz0OvkXNqybBHcHn5AOxRHQrqkvKwbah1Jv3h6Kt2vpKeQO5afwQm517WIN4SFkGgQ7302YtzYOmzMU4ZZVVuS2DTY7lNY0wV5INQmvE0C2wI/eeqLCJqS4XHnty8SOPMLdr/YUctFSGeSGNUdXnrmlRC9jnuNouPEHoAOcxMrxxgTNJz70um57VVEknlHSsgvBBSYmajiIEs6TdYqVCkwd8jFa/zY6/J+BjtlN2otQGCGIKUO+/Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 02:29 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can task_numa_work() reach this loop with both balancing and tiering false?
> 
> This happens if kernel.numa_balancing is disabled after task_tick_numa()
> queues numa_work.  task_numa_work() then still takes mmap_read_trylock(mm),
> walks every VMA, emits false NUMAB_SKIP_SHARED_RO trace events for writable
> and anonymous VMAs, and calls reset_ptenuma_scan(p) at the end.
> 
> Returning early when !balancing && !tiering right after resetting
> work->next = work would avoid the extra VMA walk and bogus trace events.
> 

reproduced and will have a fix for next version

-- 
Gregory Price (Meta) <gourry@gourry.net>


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F41BD606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 16:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJUEjr51
Received: by kanga.kvack.org (Postfix)
	id BDDE36B05B2; Sat,  5 Dec 2026 11:50:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8E4F6B05B3; Sat,  5 Dec 2026 11:50:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACBA16B05B6; Sat,  5 Dec 2026 11:50:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 91E356B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:50:08 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 361FF140614
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:50:08 +0000 (UTC)
X-FDA: 85510516896.05.61B0E5D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 92CFC2000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:50:06 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kJUEjr51;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796489406;
	b=XV9tHKzZu8q6vmza/2mvq1+WFt0A/oG3b5JbAemBESRfsgQDNcf4NmErAtCEwLT4SnjYK6
	yUzCiN+BRFTGP2Y3yobDMIHLlR169oBva/1ZgeGMwDkAzvlx7I9Iaq3rZgjKi+jZYi73yK
	wLJpPjmQIZdySI0WUOyUAcIItsy0M9Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796489406;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0H9LyHUEfpPYKBxIBw8WA/zW8c+ReOtyQFbhxRU3nvs=;
	b=ZhwA7yfk0zUIdgbWYitkPUHscab8aXTwKQfXYqBAJm6l3KVKWbVqRlgJQI1ZHdSkSn3OvD
	5C3MMLB6zy63dif4ITxGMDKtB3FTS55DvAE4kArBe63N+r2zgD5DkNBtD4NJtjrVXFyIy9
	oZhJAZuH9RNBfIy3piXAyyi/cl+fEvw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kJUEjr51;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 111F460F10;
	Sat,  5 Dec 2026 16:50:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CCC91F00936;
	Sat,  5 Dec 2026 16:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796489405;
	bh=0H9LyHUEfpPYKBxIBw8WA/zW8c+ReOtyQFbhxRU3nvs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kJUEjr517KDEM/SdmpRjfmGw7lieHyFVHmZqzbubnvG9H9W2F+FuM0LnVeFkmGPbz
	 G+//rDuz2UI9mC2Xf5RWrGqfWbVhlDHvO+jJ4yXvhikNiC7Ow9wbAZpVQUZbCFoSSu
	 ZLVVIPV1FRx0ppVB1wd/lMTq8BzRE+PJCKllsHQvEGdgEJzRpYXoTObdca1W21NlJL
	 VeI9LhqFoRmlYpwsVptNOO+R4uPz0oG7dRgstYc8W4DZsuKCzd8UKvtSpeYb0Ws0ok
	 ZcomVuiMlJ/2alk5Ek7lOzWw4IvNjfaUZrCgk+qQsaouumrVKYceKo1lvw7JRE1CVP
	 LGQjjctXKT2pQ==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon/access_memory: disable THP for deterministic access pattern
Date: Sat,  5 Dec 2026 08:49:58 -0800
Message-ID: <20261205164958.92701-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205145917.875356-1-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: yztqjds8an7f949bcpi9zhci5xo8opgq
X-Rspam-User:
X-Rspamd-Queue-Id: 92CFC2000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796489406-674900
X-HE-Meta: U2FsdGVkX19lv/MbyffJ74iy0qtJIDfc+RwssDHXZbrD8ylpRj45eXj+9Y764N22dCBF5dPf7xkqn7D1VBhxT5QtuwA0Df5dwbZKpHENbnBHFMk0QOUMVaA09flooKPoGp6CJ+jJmP4TQzGnIwGFz716EL2OlLljgyHk2QkZ/I72w7tTNO3v68SkhbyWPebrCUoFy/xHlcIYoeA+zTmO2J++TaPIXjuWsskOTCkxJ1faVK1b+Mfi0hw+R5A2pdBMoMofu0CPnDrH3HaIshlXj5hqg3UR0qoQU9BdGjgs31rYfbDXGY5L8VeTo8GvIOimr+yDn3OkQ/uvKSuHG7afc0bxNlPjGIFUfAfJe08KDJ3PP11Mc/2FyNw2AiInark2Q+8Jeac64vxjSZZTnKUQWzEWR3/wVyoMADsBO9WRpTrOBnTfG8kEMPm4RgWHjmYtiBpOK9OKGav0RnBm1XXUJgUt+68oQUjjIwIFFD77RqgD/gHN1Mc6tDVCLeBCG4RCADKZwAaHCTGs//50j6udxCPCSih1e7olXkNDrt/r3SfBAKiy5BHdRc7dcRux/XTIpzOATrbsyJSPzOp6BaRCEiFls+/8Nrm3gwBi5xck9K7xNGa1DOoCS/WqeJH48pPnGvgw6vcLvPTEqR/pd89Vi6LRBRYJc56iZ+H+hod0OHvPF3DGZaTxwUmJ1evgm6kPdUPH/Wkfmv60TgiqwEAZ8C1U6O66+Qdtk0p/rQu15876cMnBJzLKn8bOG/MF4JPOEl0/mKnwMvjyY2rjv1kHs7hHmvRDJnT+5HfO7Z69T7LwX4sKNWNwcrExHnvr61WK3lDPtYogZKVEbIk4sM5ypn64B1LihgHefRQa/glCsqMqwtS8Q0UmaSQMwLGPUKhYrgR/SymX1kfRRDi4Mc5PzJ8PPC5KM6957DhWNK1Oo6bqyS3DfYaXPLUwF69w6MaBHbZ+Cmt4P6b7TmWA0SU
 uFuCigSE
 SwfRd4b8K2M4M8ULb78Old4dSH9+sPkW8ExISp2UGEG+tv/r9z0UxbCrgxpqQCcLKKhGd5IZHggQC6eO8lDP63Ns5RLgqCdKmu0Mk6bF3/d5bKsljcnsxMKGjV/wds4jlGOOubkIEkfM0p2r6cvToQZ2GoGzAJ5T1JpyF7+keN2BgCF16wx3Hci28/8q89kglBC40p2eT7DGnifiC1kAI0Ly7f+lEPO5mhoJkGvXk7KaWqcIaPwFcjs11r8KIvryAXX76BME9e5RnWaFUeDg2pPFWJWm2e+SG7jW1J2rrRJaxLss/jMnZLz/+lC06M1DrUqAHrjJEajwBa5RGqAXxFg36k1UUlmJ++hhg8yCKI0kHilCR+UM5gyb4oQuZK0ZCEpR2hD1K5YehMjp7Zxef7nnPcwNEY9ptI4lEjJz1VbNA+KuvYoJfrbGb9xMUcmry8AEsng2NKn3LGuawWQ6zfvSpqb4lnN6nlEnQZum01bu2J1HIzZ9MhlD+UCf4RBgo38F9PMDuAwL5XDbJ4t1lLIlnpw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Enze,

On Sat,  5 Dec 2026 22:59:17 +0800 Enze Li <lienze@kylinos.cn> wrote:

> The WSS estimation selftest always reports zero with a 100% error when
> the system runs with THP='always'.  The reason is that DAMON clears the
> page table Accessed bits but does not flush the TLB.  If the TLB still
> covers the whole workload, the CPU never walks the page table again, so
> DAMON sees no accesses at all.
> 
> Commit 891d206e27dc ("selftests/damon/wss_estimation: test for up to 160
> MiB working set size") tried to fix this by making the workload bigger.
> That only works with base pages, though.  With THP='always', khugepage
> turns the workload into 2MB pages, so even a big working set fits in
> just a few TLB entries.  TLB sizes also differ a lot between CPUs, so
> there is no single working set size that works everywhere.
> 
> On a 4 vCPU / 8 GB x86_64 VM, the test fails with THP='always':
> 
>     50-th percentile error 1.000000 (expect 10485760, result 0)
> 
> Setting THP to 'never' makes it pass at 20MB:
> 
>     50-th percentile error 0.001758 (expect 20971520, result 20934656)
>     75-th percentile error 0.002734 (expect 20971520, result 21028864)
> 
> So make the workload itself predictable: turn off THP for access_memory
> with prctl(PR_SET_THP_DISABLE).  Then it only uses base pages and DAMON
> can see the accesses no matter how the system is configured.  It is a
> process-wide setting, so one call before the allocations is enough.

Awesome, thank you for this patch.

> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>

This patch is applied to damon/next [1] tree.  I will repost it soon (~1 week)
as an mm.git merge request.  So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/latest/mm/damon/maintainer-profile.html#scm-trees


Thanks,
SJ

[...]


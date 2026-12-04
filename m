Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00C87606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 01:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzuFn/9c
Received: by kanga.kvack.org (Postfix)
	id ABD7B6B00EF; Thu,  3 Dec 2026 20:24:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6DE26B05B1; Thu,  3 Dec 2026 20:24:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95C5F6B05B2; Thu,  3 Dec 2026 20:24:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6E9C36B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:24:15 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D9C7E12021A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:24:14 +0000 (UTC)
X-FDA: 85504554828.22.F344A22
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 534CF4000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:24:13 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="CzuFn/9c";
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796347453;
	b=jTNwtik/BWnWSMr9ZK5Qwbz54/ZYCs2c1/aJYHZCPXPUlomCP7jRi/Wd9D8X86w5uHM30l
	GqVH7tB9NFwtq4iOcbOxvYG1Tgh6bDconzalrTRgOsXSJXfa6CnL8gJEslWR2H/PdzAw/e
	V2V/0MAeOf+E4dIY5sDzfHrBe5yPlb0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796347453;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SY06cIxTRgOmfuyWbKsqMKMN21kukbf4UGULJ6FaxVo=;
	b=XyxQwV6tuEsKZkSr1kGwIE4iF/CSQcNvcTG6qfvS1Djpzs3soq1bL2SPbk8mzfHNbDUt8T
	bHn+7vcI4ZdvRO/6LEojLFvFUmqQPI4712BxXoOzzUlBaTzvX3pgMwOVODvAiPkaTSijtO
	BoCtXwtJPmepE1M/NP7l06kaAnGTuxE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="CzuFn/9c";
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4DE9E60D38;
	Fri,  4 Dec 2026 01:24:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371311F000CE;
	Fri,  4 Dec 2026 01:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347452;
	bh=SY06cIxTRgOmfuyWbKsqMKMN21kukbf4UGULJ6FaxVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CzuFn/9cWFoSsyXWBFpI77ne7F9yPPIwRR+l5y3HroPmRqSRE4/xF7vDww+XBXDo+
	 4rog88+KbYIL4kMd2wPAL0tVzEQkZsSY0GVseeGCRZGqAha5bpO4CLMiTphGcsx9rY
	 ZGphXGaLCaixqjWf+8xrvGsvNjpvZrFcKrl/SB5thyJJr759WDrN6CahZJN0V2GiiD
	 6ybZNJR3SEeTvZtq8G0cAT7BdD8GAtfIRD5VuM0fmpIK5uavYRXpHyhFh9iZ8e8B8v
	 jkC561v6ckpAk/gF7De/XNu80i8R8qOU2coy+2CN4AEE6Nk2h5OLo6eqr2uIu5AjJN
	 rns7UZbr01eOw==
From: SJ Park <sj@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	hughd@google.com,
	david@kernel.org,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	kasong@tencent.com,
	baohua@kernel.org,
	shikemeng@huaweicloud.com,
	baoquan.he@linux.dev,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	linux-mm@kvack.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Date: Thu,  3 Dec 2026 17:24:03 -0800
Message-ID: <20261204012404.739490-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 534CF4000F
X-Stat-Signature: i9o74d87edhsu7isjthsdy7qeytkcrqh
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796347453-492137
X-HE-Meta: U2FsdGVkX1+uMYx08JFZ+IOMJaE0CCxP2Boa6bdGKK13oPNRTRy/98kQa0TFjOAmkvupJALYocQ4mhxVMFrL+/b7vO6coIbQKabTQWwq61IDvvCF+hcUhxR7jU6QMviPionyXnjVFZnd9O93FSCPy07nANcG4GB8OMqxdkXY3DKOgtIGpxOcbqNHHB/KwJBlhsRsitwpqYd3C5XEh5vizdyOqR2T6ueOadeLWYlY0PF3voiI1SMpcTP2q2Y0UiMQlRJpU//EnXSBPacoGsiM9NZmY0RRaPJDrGgv/40Xpvg2XXxHOzCjzO/oScHdJlV93aGzyPWsfA+UvvrRPT9o9lJCITtX05rO+YVgLISO/r+DOAzX/Q9vvL2ucUgczD11bHKufKJCLAFV8fg/Hlo4BobqVt7dKz+G03je2piChzQXER9nS3KhpGSp4p8SLkuElOH9n8ny+gp6vHXKnXWyBVW3Fepf4OSczt4cDZXVD7501sd0ZckAhI5ZxxzadCnIVdtjMFdoiQMATU0FuAc4dQz4vBECCPwN//9ORVGVXY2qiIqF3WH9EM+cjvkHR7hu6OsC5yExq6JnVJK9kky5AebKlt/SwpCbLF7sm9ra7UBotINRJTg7yo54cy++8S//XWYCW9k7G4iKwDzj5SZ5qi0YuAHnsypwFHba00f16MqXteFy/5QjC3/UdjELHqpwGuENIRLny48nRgKlQlInRr/bf9+r4cdX+YqfDeohEld0eQO3l8/Rh2yU3TpfKv7ciKlZNtciXvSORDFh1NDkHfV6/nht5pTondX8bfy96UHn0rgaZvQSQTNkze37iYbLIDkdl6RJMVg1Osw9C0FIQ1Gt/Tqdt6NKh+ysJx9Q3Js47QHl3aT7dF3tNnPO8uLtaPgkmvSj7R5zmlciQbRF16zPZ8cGJ4qOT4ffOLmKyP8TWTfJN11IAudrVvBbPx0+5/Un+dxyokl0y64thdo
 z5k8gmLU
 lcMd0vWlt0ITSnRh/3RVnv6q6NCVFHxHGxGYgcYGey6G4Yq5c87L0CPQhfrLXVTifvwlkF+/Av6yMlnlaVIUfOBCq+vt9VeXIaWYvecLej1melJp6j8zC5LPtR67BxItIyhl+mPfHMoorpSv8UNepwuzZPHMr/v4KY+JCBn3hIZDsQkeksRdSwL+wICyxnH/xUUvxeFPM+AowIBnEmzxO5iECKBj2DuwQz5yquW4CfPwqOvkblz30SBaBRWeMnkUnpBCcUuYm6DnBZ8f+3IogAzbbBO2Hu7PBoTLiA+enuA5sMKjvXWQAKQFKHcGBG57jIJeMtvC9nwGHyKZe6aA9/srcNYaWixIy46vkf3aT434fSL/TADwaukEgNnGOzIsdsxEoUt/ZAdTdCU2mAToMel+k/e0RAwlb4JHuxypw920VD4jG13ef0WO612dLv+IXGpvZheQTcwjf5YQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 10:02:53 -0800 Usama Arif <usama.arif@linux.dev> wrote:

> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
> do_swap_page() skip readahead for zswap entries, but
> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> devices.
> 
> zswap decompresses in the faulting task, so readahead has no I/O to
> overlap and only slows the fault down. And since zswap loads are
> exclusive, pages read ahead but never used stay uncompressed in memory
> until reclaim compresses them again.
> 
> Use swap_entry_synchronous() in shmem_swapin_folio(), like
> do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
> which already uses order-0 folios once zswap has been enabled. Entries
> on the backing device keep cluster readahead.

Makes sense to me.

> 
> On productions hosts that run VM workloads backed by shmem guest memory
> with memfds and swaps only to zswap, about a third of shmem readahead pages
> were never used. In a QEMU guest with a 2 GB memfd in zswap and
> page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
> this change and none after. The memcg grew 24 MiB less and the faults took
> 12% less time.

Thank you for sharing the data.

> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]


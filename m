Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56CA1606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 09:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeOXK8N6
Received: by kanga.kvack.org (Postfix)
	id 46CBB6B05B6; Sat,  5 Dec 2026 04:08:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41D9C6B05B7; Sat,  5 Dec 2026 04:08:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 333666B05B8; Sat,  5 Dec 2026 04:08:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0E4B06B05B6
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:08:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8B936140329
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:08:53 +0000 (UTC)
X-FDA: 85509354546.01.78DD23C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 00B7418000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:08:51 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BeOXK8N6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796461732;
	b=3rqSDniAYvXY01F+mUgqeBNd6a/yM5wayLZO9A75ovscXroEkAaI5NtaqyrmhTu5UySazL
	2LI2pDGkb6ky6WNbs/OcN7TCUA8MXaWqzIp19c327Hg1eiDAVJ4SpK9AjB6aL9DRhC2cks
	dfEcW81VUFq3Lza0A11a2Ja4mYOtAqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796461732;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XYtmrrxhHMKRWhj8fO4C76b+8CDQ9EXax0v4TYKH6XQ=;
	b=nlz4gkuYedmZ8qVnAbS5Co56HDASvcXj9e9j85H0NMASi6VzwCAL6Fksir27Q+GxMx4I/0
	2T3gQYkH6SzLfr2ZMUyF13vRRj2BE4j1vUeBHe98fp/gY/+Ls5VjjGeqV89y4vr1Z71Y/R
	dpceW4E25fCVRh+U5fhP/FDsDaslpBU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BeOXK8N6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FF0A601EE;
	Sat,  5 Dec 2026 09:08:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72061F00936;
	Sat,  5 Dec 2026 09:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796461730;
	bh=XYtmrrxhHMKRWhj8fO4C76b+8CDQ9EXax0v4TYKH6XQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BeOXK8N6KDSIAr3eF8EtZRZ5WtYdLfZrrmcxehTUH9zecqjoo5hEOCR34VuE8ATzd
	 7EvQv5U2JRnoCqa9+dMDI2y5VFWPqJfLTs7UNubvM8SYuLN2RqLuWRZvdlm9/3Mksw
	 xTP6nC3k67pxsQecAUgpBnwTjZzubXtYSZqRur5RCuM1xe6XGzB5LmVZeIKNlOJbKt
	 0xtIYXD4ARtawgcPW3Ff+qsnuMhDm7RPCfpUsx1Q4QtHlxXOmcGQJwNMSt6+0SSpkl
	 oXpffkqDBCPRacSIqGAl9aGkXoEjb+sw65TpyuD8UOeWItEsbyVLqRFMvV1J1PsofY
	 HK0e69QD4TvNw==
Message-ID: <sashiko-outbox-251335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table
 releasing in exit_mmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, =?utf-8?b?TG9yZW56byBTdG9ha2VzIChB?=
 =?utf-8?b?Uk0p?= <ljs@kernel.org>
Cc: "David Rientjes" <rientjes@google.com>, "Ben Gardon" <bgardon@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261204090827.568530-1-mhocko@kernel.org>
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 09:08:49 +0000
X-Stat-Signature: i5xhgyn651eagwd9heoto8hg6777ob8u
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 00B7418000E
X-HE-Tag: 1796461731-905307
X-HE-Meta: U2FsdGVkX19xpIbi9D+tHU/w5/MweL8H8ZNX1o2LJAHw+SCzXJUdqFk9yfemt4IIf+paXWXDGNu5dUQXb/HqPVlJK5aWBu+kWXrNdmjMGfRaME8Kl22HB/iwV9QNPIqgjN2p2wptpeKbqJrf8tmgaQRQmgNRzCJdnwDvNchY7Fzz5dnLmNSZpX5Dfw23eT+XsJGXajrPl9B/CI6Ra3LegqKt4gCI+uphBhl8LNla7fJLpRq6AgSrUJumrlM2LOuvWI16nLBWZQipZBDhgZu8OXnYa+v4NafysESwMW5tLheyHSyHEveAffM0j+zFfnrtb0TVvbrdUwIOT/JpVB7bjeOndrPyCKA5EbcNQwIrmlscKXMnpnzxVddF1cTenQCawOuMiJFYPqSd+UI2FsLHlT9kGILXbPZWaPodTA3JIKazLaf+0Lv3J9ilx5LWI0g7Cp9UATIeBj4NaudNHBqjIBtetAAdN4Yg1NfBLKxHTS7RxWwgDxTU9/lGvEUhj439MWWkjMx+uNNPGfNnsXjglmQrjffp4kc7rHBI7myxiw0BLHwU8bzM8vlFNrjTv33mCJd1i3G7OviJu3cp+xVX45R1rKHkdp+o6guk5Wt+GyjJIQBhRSDQxJNnwAydgHuXSSYqr7D/QVijE1S9P06cBP5NZh//wUpqez/7S/gnggw+qtrWEsHyrSqQqywda56EeBF82ecKCA/NZyhnRFtnOVADtL6tFRAeaps1J1AwOWySR7SnDrqoa7xX6+ymyV55sRGdnIhDuOPKkIGqewI8+C2/a2aUyIXnyrIC+IMtuGuihV86faRyWtkNAoO+iExxPMwNCTTOtpFVKgMZcjuuJhRgURisn74pZgThAD0EeG++vhgqTRZapt3laz2OaFxH67N0PKqIcD+4N8y7RnMvrRDYtwYNiDmEvgqMSa+gxcQ0AWdNMUf7l+UUa4cGnw8HzvKf+7Aek2xQzDx1MTw
 YsUgfFIr
 yHOhzfgZu+c8VdMW0uEpvsZDjlE5V0Ojy+VjNdZD6uERmAnTaTGPxlos2ZXh797Qoe/S/73vHJ7FB87fKjViRZ+iQInca+dwXKtfi3jWnurnmq06CqDbvmxfWPSvplcxi5XbtE/2J/oIdwFUt1Qg1l3O3RBmJ2mr56RvtDEZ9S3y46es0jjr8XxT3WifY4w0KdA/CCyOF9nwN/guQhOmrifxtdKFA+ZLvUUVmUXI2IlqCu8boAE7dSI9Nad6mpx8T5LjTQZL8kkEv7qdBsc3pDBHBWWzwptjCxzx92iMefGzG1abpIIdDkersiFZOQenGqhaAoA0f7tpcIixzlJ78fNFewvUQT/4EbuJmdbIe5+h7lSScXs2y2baVdjWVVydePl8gAq3MS39FGe1XyIWbVQH4GCYawE72MqJ2OlDDSpHMooH8BgftHfSukuz9zyYJr1Rv1DHcdA1zPUUa+TEod3SXgQtMWfKgBjMPPGtRmwrc9yBjK9jjg9Km+/5XYLLetHkNnY7xdbDqemPXGsfnLnmzF/t23IL6jzaAJptAkIovdZQLm31xzIXJqFtnsGMIfetWG7TlDpWlH7qzhVuZ0Q7HHgv6yVQlR7Iyv7DyFB9tN0OqY/RRCH70oq9GYhvGNw8CVWWuHdf9QBKqWW9EdyvfF+aN5j6FoUCcCT4XQ31OEgpBDjc+2ho9bPwh2BFY4GjXKtGL6FFZnyr41eh61ixkShnLwd8bTkYTF3Sx4SyL1mAabll8un7u7cMJlkQiOEdCKbYmMCaZg9SEMnD6mu1cvkSepPOeNsKf1JxWdXP/lLsFs3GR22CePpL6vaYQQIj8gkZ3RRO0faY+r/wbTduyb2Fx4NrPUZYj7ao0pzsVozWwMyFjROYNmIBOhLAanLHE0xikqvTsO2sGhejBP/2sz9s9NA+/aOxLCYCURTU1iQFznII/cDRGiplz1bODWBe6wClSL+dHTjA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: unconditional rcu_barrier() in exit_mmap() causes
  host-wide IPI fan-out
--

commit 9787fa5ac768ab0418163ad0ad5fc79777504b21
Author: Michal Hocko <mhocko@suse.com>

mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap

This commit moves mm_flags_set(MMF_OOM_SKIP, mm) in exit_mmap() to run
after free_pgtables() and tlb_finish_mmu(), adding an rcu_barrier() for
OOM victims before setting MMF_OOM_SKIP.

> diff --git a/mm/mmap.c b/mm/mmap.c
> index 43e2a1ede9b84..754e3efa73666 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c

[ ... ]

> @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
>  	free_pgtables(&tlb, &unmap);
>  	tlb_finish_mmu(&tlb);
> =20
> +	/*
> +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> +	 * killer will only skip this mm if it's already freed all it can.
> +	 */
> +	if (mm_is_oom_victim(mm))
> +		rcu_barrier();
> +	mm_flags_set(MMF_OOM_SKIP, mm);

[Severity: Medium]
Can calling rcu_barrier() unconditionally here cause host-wide IPI storms
under memcg OOMs?

rcu_barrier() serializes on the global rcu_state.barrier_mutex, sends a
synchronous cross-CPU IPI to every online CPU with pending callbacks
(including nohz_full and rcu_nocbs CPUs), and flushes bypass queues,
hurrying CONFIG_RCU_LAZY callbacks host-wide.

Because memcg OOM kills are not rate-limited and mark_oom_victim() sets
MMF_OOM_VICTIM on every victim, an unprivileged workload in a
memory-limited cgroup (especially with memory.oom.group=3D1) can trigger
repeated host-wide rcu_barrier() waves as tasks exit.

This also runs when MMF_OOM_SKIP is already set (such as by
oom_reap_task()) or when free_pgtables() queued no RCU-deferred page-table
frees.  Skipping rcu_barrier() in those cases, or using
rcu_barrier_throttled(), would avoid unnecessary global barriers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204090827.5685=
30-1-mhocko@kernel.org?part=3D1


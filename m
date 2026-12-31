Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2289C606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 07:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzR7hwCR
Received: by kanga.kvack.org (Postfix)
	id 154D56B05B0; Thu, 31 Dec 2026 02:40:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12CED6B05B1; Thu, 31 Dec 2026 02:40:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 041B26B05B2; Thu, 31 Dec 2026 02:40:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D34CC6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:40:38 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4E405C0234
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:40:38 +0000 (UTC)
X-FDA: 85603480956.06.B410D29
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 906281A0011
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:40:36 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QzR7hwCR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798702836;
	b=nNxYAbUPhAQTOTln2lIV4A6uxM01U3rbG5/9ARl83RAvBD4Vyz13NB2dZ5UkuiCwYISaZo
	vrLEiVxJ0x3bv6z2qb/AKJKbJ6Sb3XHOmJiETrdShKVnQ/dM8ZHfnYL54jiM8BgCNHP/zE
	DQ2o9SjoevaxXXgBxB962VysjlTYOWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798702836;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ihSE53GjezeQSQtVyqR3Os2WmJGVxFtd/ja9IQezhqs=;
	b=hNqj7KThqRxIP82PcHHaHMHjh/1hdj111N7YQsQVAP79X2wA1JifnbzPenXZDZ+LSMVpPB
	g4a0iOEGN/ofHF0aiTDqvBeN46ZYAXWr7HUumCkBE1A2c63e/8R1i4CjS0Fo0c7k4Ahtnl
	n5HNZm+jbaLJfExgQsTN4HWSUnByvNA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QzR7hwCR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7CC0E40B4C;
	Thu, 31 Dec 2026 07:40:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9211F000DB;
	Thu, 31 Dec 2026 07:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702835;
	bh=ihSE53GjezeQSQtVyqR3Os2WmJGVxFtd/ja9IQezhqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QzR7hwCRQUM2cVx027DKRnGvo4rSszglL25pFrYCBl3Lf5lzoHSNICFmA6gPgpUlt
	 nvPKUbnE0xCAZ+UmuS+sUbdoEqrvAt/6tveO9uduU+zIK3cOAVXChUXv05UIAjIPPM
	 QP4UTfMoill95eWoBoEADiTnqs0Gfkj6R9Ib2BGrNXpf1/E5NItDX0rFH5c5p7vE14
	 vkfPrvST8ErB+iJmd0M4wxMqps6xjhJuCsrcbSoNMIX+uR0/Oqwn6m4/L6hxY4Ka6H
	 22oKuC6VhQd/hoL7syEnbPloZ3PfyzGye3HIcMlivTE7tLSNgyJ0wjiyYymcleCVm/
	 aneWMoXDA9mXg==
Message-ID: <sashiko-outbox-293679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/ksm: initialize cpu_time baseline on first scan-time
 advisor run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Xu
 Xin" <xu.xin@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Stefan
 Roesch" <shr@devkernel.io>, linux-mm@kvack.org
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <20261230074010.93307-1-hui.zhu@linux.dev>
References: <20261230074010.93307-1-hui.zhu@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 07:40:34 +0000
X-Stat-Signature: ucropyhgjjfs7x634i7q646y94oyi3hb
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 906281A0011
X-HE-Tag: 1798702836-161035
X-HE-Meta: U2FsdGVkX19qMgAn4NQXFrOZbIPSGu4xcDrobk42TuGDwxK8ZJTvSOvfKGMGSLc4vI8UKNKdchdWHb6z6Ld4GF+Cyt5L0O6PjDLv8IB0TljwcGisuNleW9WcQU7lJ8Oub3q8LTtQdrXqmJJ2umsiLYKQCvtvUW+4H20i1Mb6RZhMq/IdDSjcIZl6kLBsdj2K4UghCEI3ZT0SgLF0Eqg6wvxiqMvZYzP8S973XIb5wAkhEs154kbdGQPjYEQIyNBP8TLl7xS8NdJmI1iKuXD+2y/1imr1SFmN9/MgeHG0n1AgahHbGPgCCtosfMn4HDRGmVAT2eg2JUdN1+ItG34KI0iquVIiS2YK58nVMsLcfZmhHJ3/2/vnSbD+CoFda5+thfpMi/yRjUSVbXxCY1dJW4f1YgnuRjC+n11u9APoRIdXRHkixVXNBzD0xKXPwlcrMpw0PiAGgapXFHAYtEzVDMsETjBv0dqaxMcil9EeyQ9lwbV6xMRVHPQ9vha6PU921i0kq7BRTUk/cBZU79VBdcSLtebKWvIIh1JU9xlWGqPF0W42F40IHfYVG2SLEO5k1JhhPwyzoWrXlbsZ371cF9y1DsGOe+rm91CS14ihthkxYovDGnFap0Q2qAycheqq87n5yLDsmP80ESnHPg1re/7c31sF7rbcLyjfamB836PIYonyHbwWBmxKo5Uo1x1hBbzHPG1uGC0prUNXJ7R449HnP7uHKXESTZFEitKSo0I6IXTRtXsRIl6+C9BUebQdklbu21oxm3pTW7fgnGEqXk6Tq1956LtzEY9HmpJCTX0EhVOGTkFxd3qJ/Z6HJ/s89gRsy1erKqZTFtN97aInHnY5sXFmXjnZHTx9pkl7a8Lqjz0yIInOMuaZOAIDNwAfizP36zrjaWZXMOz2MdonXOobE6BrgXWXiEWbYlG3RD40qPq6lXPQ7vD4fHdjg23btYwLed2H0UfmWEjkrN8
 GnLLFztA
 zqQKXtSvOwPDg/cx7GsKV2lsA29w95ea30Agl6xoQzoEOAkWONI2TIcxW8B5gQgxXhpXZqN96LTeI79RYMUw9ukXQNQr11o0i9n57EZPcPynjqk0oZae9MWasbe9n3eR35Ia6Clk9LbDQRbKghzeu38wEksEvKnLp+By3XX+raUiZsqh6EnrilURNk5nioPCc8XrdjCF73dLXtUEDnozuzu0PHkwcDTZjLl6FI6o5MDDSRGVMllZKma4M0SjzKY3LsFlpLHCegcjML5bCy6KLJMaT08fLaJJldDWoQkIws1m01nqkIu7CQ/oWD/XpluKH3AKnlyS321dgQoxNjWvwHkmQAy3gGb1/JUjy8Fs649YxJG4vTrkfNEzUkKe6MdJgNvfmqPpciATAWujtBs+gRoy4WzLvBLnYrwPD+0FeIWI351vXQ01vzgU7Ede8LqWWMQPW/a3f5ghT18ewSuKlTlOHp5s+dp/VIihSDxx5PNv/gJroqr/nMu0iOK13kxQQ8Drfx43wypnUf5HeblUTpnFsbEFDqrwF0Ol5IWASnJEZe4/ExPxXyibMF/11chWWf6w1cGdbQXNNbvuPtsEXNG8ORBwLBUCDfZZCii9M4wxB1aJLnzgKARb39rE1eo1HmpvP+2nKNTOsP7QcIXbeW+x4DNfdFpao23rom/9YRRQMqiubzuLJLkTgnuPtF6Xp9ie02Pv373muidE/OZsEEJOmd94Z+DIqb+qD9tZhnnboYZncdSvF2f+iO4hcL5X+z5Rpy9E2gd7J3FmtpKWyIHKzu2ues5pPkxXz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/ksm: conditional cpu_time init in advisor_start_scan()
  gets stale
- [Medium] mm/ksm: unsynchronized advisor_ctx.cpu_time race in
  advisor_start_scan()
--

commit 1d2332ee96fae3e77bdfb74ed87f3d7d17dcf7c3
Author: Hui Zhu <zhuhui@kylinos.cn>

mm/ksm: initialize cpu_time baseline on first scan-time advisor run

This commit initializes advisor_ctx.cpu_time to task_sched_runtime(current)
in advisor_start_scan() when the scan-time advisor is enabled and cpu_time
is still zero.

> diff --git a/mm/ksm.c b/mm/ksm.c
> index 5fd551a6bb07c..d0f410ea667f1 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -365,8 +365,11 @@ static void set_advisor_defaults(void)
> =20
>  static inline void advisor_start_scan(void)
>  {
> -	if (ksm_advisor =3D=3D KSM_ADVISOR_SCAN_TIME)
> +	if (ksm_advisor =3D=3D KSM_ADVISOR_SCAN_TIME) {
>  		advisor_ctx.start_scan =3D ktime_get();
> +		if (!advisor_ctx.cpu_time)
> +			advisor_ctx.cpu_time =3D task_sched_runtime(current);
> +	}
>  }

[Severity: Medium]
Can the !advisor_ctx.cpu_time guard leave advisor_ctx.cpu_time stale while
advisor_ctx.start_scan is refreshed?

After one completed scan cycle, advisor_ctx.cpu_time is non-zero.  If a
subsequent cycle is aborted mid-way by writing KSM_RUN_UNMERGE to
/sys/kernel/mm/ksm/run, unmerge_and_remove_all_rmap_items() resets
ksm_scan.mm_slot to &ksm_mm_head without calling advisor_stop_scan().

When merging resumes via KSM_RUN_MERGE, advisor_start_scan() refreshes
start_scan but skips cpu_time, so scan_time_advisor() charges the aborted
cycle's CPU time to the new cycle's scan_time.  This inflates cpu_percent
and collapses ksm_thread_pages_to_scan toward KSM_ADVISOR_MIN_CPU.

Updating advisor_ctx.cpu_time unconditionally alongside start_scan would
avoid this and keep both baselines covering the same scan interval.

[Severity: Medium]
Is this read-check-write of advisor_ctx.cpu_time safe against a concurrent
write to /sys/kernel/mm/ksm/advisor_mode?

ksmd calls advisor_start_scan() under ksm_thread_mutex, while
advisor_mode_store() updates ksm_advisor and calls set_advisor_defaults()
without holding any lock:

CPU0 (sysfs)                      CPU1 (ksmd)
advisor_mode_store()
  ksm_advisor =3D KSM_ADVISOR_SCAN_TIME
                                  advisor_start_scan()
                                    start_scan =3D ktime_get()
                                    cpu_time =3D task_sched_runtime(...)
  set_advisor_defaults()
    advisor_ctx =3D { 0 }  <-- wipes baselines

This data race allows set_advisor_defaults() to zero out the freshly
initialized cpu_time and start_scan before scan_time_advisor() runs,
defeating this fix, and can cause torn 64-bit accesses to cpu_time on
32-bit architectures.

Serializing advisor_mode_store() with ksm_thread_mutex, matching
run_store() and merge_across_nodes_store(), would prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230074010.9330=
7-1-hui.zhu@linux.dev?part=3D1


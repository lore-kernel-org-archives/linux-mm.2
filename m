Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48862606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=EWz+oTVJ
Received: by kanga.kvack.org (Postfix)
	id 290116B05B2; Mon, 30 Nov 2026 17:01:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 240B56B05B3; Mon, 30 Nov 2026 17:01:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12FC56B05B7; Mon, 30 Nov 2026 17:01:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D7A0F6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:01:33 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3D492120CB9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:01:33 +0000 (UTC)
X-FDA: 85493157666.03.E097490
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	by imf01.hostedemail.com (Postfix) with ESMTP id 242634001F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:01:30 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=EWz+oTVJ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=crusoe.ai;
	spf=pass (imf01.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.208.173 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796076091;
	b=k5aIjWGwEw5ns5TxQ2eU2gttJq7IE36perQCCOlK0B8Z7PCxkgEdisdZKfDUWZp1lq2C8y
	VZ7/eXceu2TeKUQoOOekrjW3ZFfxScaFVXOLYCuyLm8uCiDeRpibOdWBycBbzb3YGE1YU2
	GQ9DtotUQm9QkyDq81coDBEO/+soE0E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796076091;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
	b=qqQkzjGtDhiZbiFdXaJRS2sbBcZ55lq7dWu0cCEbhA9a8aqvWeN++ZYr8nSNgnpz7U189R
	yfen/E09RCP1ABh2nlYsDK9CCLVih6XUdHseWkuWMA/K0dsUKHSWcAvsTMenRpvzbmLEx6
	wz0e30Jqca3oECW3xjH8u+ecfqKXKPw=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=EWz+oTVJ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=crusoe.ai;
	spf=pass (imf01.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.208.173 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3acef9307c7so91204071fa.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796076089; cv=none;
        d=google.com; s=arc-20260327;
        b=olnV1Vr1KBrGhrCZBaE1K3UY67VAt7nqwYshFuXXczrhp2CwelwW565RwkZY2NzYU5
         1N217XdXh6lOXWY1Fr8OTDr3PSdfhC+OrI7izxwQXVHtSdXAVAT3lMZPrpxCmQA+PBmM
         qX9/1X4Fe1ADlJobmytiEfmPvmMD5IZ6b2Ayu3E5g8zocAK9xb1fEBQJYNtcPESJkwXO
         p3e7HF2Tr8iUPP9fhaGFBsZxN+t2s6QaToAaLtsD75OH6iTtg2xxzTJfsPlx2+bQ2nkF
         0m9IDW1z8vczPLSl6j2eSdCZC3NbfRmjUUVFYmXOLK6cC1TQGIBggUFBXk/7ShD7OSNs
         kxCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
        fh=BjV2HgKrzuaZM2j/7MoUIu5zLs4cblgJmK4gkfVkt0A=;
        b=BmrogIb8NRPfxb/RG3lfKD7uTZ1jG6XDp4AM+FO/pmDVeG5v0A0XBb8Aa/MQ/Zsdlv
         OLtk+XPVa9jW65rAEdgoe9Z+/1CmKJDd9hK6ubydqGdOnaLGeZQ6DSlXkfJOil/FeEdB
         58tACAfwvZyiTjZfvjRAayAsZxkwtj1Mp/Iwa608RCvc2ni2G7swXkw5YoUi8Werwtzc
         pVy0Sj0zAB0tHnBL/oy5HErkY9TtZ56eFR2itgVj8DXTI35S2hDj10Tpab00+mxR42up
         5r/tLkA9qRI+HZ9a3zL9P0AU5t+j6NZAcAG0B2Xzhh4CWBuJMN0I5uZwO1RGn9bgI9Mz
         VWBw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1796076089; x=1796680889; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
        b=EWz+oTVJwbooh/gyjhILiRPi0qklZx9j5pkTNmn0JRk9sKz6KcUJLu9/xANSKhvdqy
         ys57tjXd2tAigyuYituaUhb201FUtZrUExI3WR+sga2OwSlF3bIg1H9Mg+rTa6lFoHFH
         EzPrEqXcQXtPGkbCycKKpWl3t2ZjDHpmwXppZ5G13WmojxmA8iAMh8c9XmBB+x7wshRk
         GSJche8vW9eSGeBvcmBrsDz14N1+OorNRNa70VFmnlAcrofYvoCqC835pIHuB07aArX1
         0Wt7S0OgZMQEnS14nDKVmrlxrEVoVFI+M66VRjLHFEdXPFg9suBT6PeleqaUwNqpOJVU
         Ap6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076089; x=1796680889;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
        b=ZUpVtKxbq/AJ8aptb4rsFZuXhDgNetKDhXZiPV4EigUKTBT5uEAxnLa3UElAJbZ1Qw
         utdEkq/8QLEL1kcZTVHx2mQoIFMswgF9L3oXz9X3eytXEBHT1YnCxLXCb69Vqthakaz+
         iroKRVsJ6Enp//6vlFlQTVQzd+Arg8MCE9EDTb9w1/q+DlRyBeXFDJmo0QPzawsvdF5g
         i8VDOeORBO+Z1k77bxZZcdW3PQN6jPFkI9HKM62CPMf3Jm9/3SpxFZcAIhR5DjH4A//6
         kBP8al1vAKrY48GBoOO+KiPNaXKZyXX7RM3tVA9AlnadiZeiXV0jjNHIJnM0hqoGRz/x
         rbyQ==
X-Forwarded-Encrypted: i=1; AL+hErHVQWNSWjNWxwiHDLqUxjj1PgoI0M+cZO+AnkQk3cDDfnUsREgTs0Loj61rc04+NR/4O5w3jZNjvw==@kvack.org
X-Gm-Message-State: APuU4Z9bLk8m582fGdjR/dLXa5nCpUCVOcnxXmPF0flQFfZghhjCMXOI
	54Mb5FLflATQQEb/ZyLT5lfyr5TnpITAwYDstODoxCFW1oyNNIzbEug9b6XCfKnzZvfyk6Enxnp
	a0TSMwMr4TXbbLMnwdIPk+9l2uC0C3KykyDNbeboxRA==
X-Gm-Gg: AZFdTZcJip8cdtM7KLx/WCxfgxUuVuc+D/0xIN/9a4HSrIic8aDb7+LwWuxcHD7A3hq
	mGxkDGwL5rnsL+5pNr1Q2y5OavigkXe/xdhqiAZ63RqR34/UtRZEC5Bbx3eVYI/3R0fWZDpnSB3
	W9nzEcjcCrHDjPybmeIVY9KtUFlI5HvScriEYfDNDTKU8jYnUFYDUKqNkSm9F++y9JluixO9PXi
	hfa28268MKpsm/8lICLrm8Nv642MYLYpL+qqj5UuhGq4/pQXP8s7fRLmH8G6G5dcBcKZMtD1xYB
	Zt1zVd6Zd3bKgF9W/niPbpOHbTYq4Al9tl/jlQ4PoieJ5wp8h5CpI1aSmG1r0ejrQLMFt9/Tm2p
	8Ay2FuRT3dUcEqk69rqmHPgOxjTfR/ATouSlqb6E=
X-Received: by 2002:a05:651c:4186:b0:3ac:efb1:6def with SMTP id
 38308e7fff4ca-3ae7f9f7df0mr94315161fa.12.1796076089295; Mon, 30 Nov 2026
 14:01:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Mon, 30 Nov 2026 14:01:17 -0800
X-Gm-Features: Aa3M54p_32gKQhjoOHHIt48eCTYUJpvSWkFtVehQg6RBwijSzK6giQ5-TjU1AT0
Message-ID: <CAFb32_CXuUi=ntyNqKCS7ZPmqQbayLdHQuFNGgZs=VLxqSHskg@mail.gmail.com>
Subject: Re: Wrong example command for auto-tuned DAMON-based proactive
 reclamation, and solution/workarounds
To: sj@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: r6553nx9dpe9pe46o6kj8s14798539p1
X-Rspam-User:
X-Rspamd-Queue-Id: 242634001F
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796076090-7623
X-HE-Meta: U2FsdGVkX19AvDIDQ3ypJ9zFAdSxp0JvYGMAp8x0ogoe2KsbIf5Uxk+9GzuoLZJYUqkhkiMwBUTeJ4+ScOBAmFlQcgNHuzJzHz8bBTKjaTIEG7HKvxlYOHzG3W/7aUCHpSsXseQPBIR2vYelsFlPwzOThKP0WL2CKhfB1sccVvbcYAZeuji2Bwlpls95i1+WNZdhj13BaZ/m+/1RaySYPG4YeM5lJm5A77lSImwF7HjwNllCjFJvQdxYVf48cCsWbGzf2gbZWz8D6ltJDo8FooPSFURQZURXpELw5NQbhimdZ6WzmpdL+lXFpwPO8djWeTwi7Va3PQJOduU+GPgab2qHKHIB7qFCdR30ECyrRAA2fDp0rkBtBjHzwGkyM9VxNP5FYYncSgtQlWeKWV0eotReRkjMuygCWWkESbcrbCyUlxYhbdm9y1WzNLMfyka1R8RT3bBY4HEZTlw6hPmG01L0NGCUcC52SdHS9z431UPBcFkow/SxPt5MNrQ5mtJgtW7fRfxYeyWepJvDdBkBEmcYLL4rhc7rOYqWxtYK++t1lhEVL8SDKtVbARuA+ddP6VX+HbGPnbMeW3VI2CY3z6HXKUN5x7QDz9MT7R0BK+M3pFF9kEybOg5kvYbtzVxyKuRsqBgjDdZ1v/YKZXDQDX4odZCF17xmS0UXPmelAqUDF2j1e8gN7OIvX0Wif/p8ykn37vq6y3MwMsXkqr92/2H07h7jkqiAwyF6r++RwAtDDEo6klNOEMgGTut5QbcqRjpUBmSFekbooOEmcQiaLrdHDX774l6PWcJqVDagah/euWMakUUCq3QVAodbCDRs1mPaaYB1AMKnOcb2Q6pLJTWVEMjY2Ki1zHxW0J/BMhAmxj3BrtENVNLde39neDi6Jei3TeUIVbO6aDyPx62RSpx4yBEVCjvRKVMV1CWLS4YlaVb1uHOuVDlbR4dOzTG6VRnZ0MWfgSjQvRFyNwn
 8UWv6Jjz
 wEfC5agnzxc1iNRaoMPwnQb/o2+VDPFTqnePZ15dfIX+TqOvwRytr8BCoz1uUbt1mWw9hpRuv8HVg4NI0j1rTtQ7PSil3c9c24rGcnPfb9mpNAlgHCndJiOhIHDAM9oMmaVaaEil9xZqsjFUSAn64b8MqMHIAkJbv5ws3fntQ7Yq6c9h3Kiqtl4JuXiFXiH+JbQ3Bsh6+1+YeShgQOqmuTVjCaOcJoPmGsFMjFU4WOrnCxspPXB31IAYoD0DgbQc0/lNW8aeeDESr6iVZytcKCIGZQIeWuWMCpaJlsC792mrv63UkpzMGnVsVYRy5LJANDgSZVQZce4OrpMxbEu8AmoNqnlfHtby70Og6h2T4aD/y/833n7R2VV2jWEHk58pCTq/pjPUKOmZ7PaXNP8DqTUYpNQxNiDLDZR0MxN+WfFpF1zLDiQJSWijOS388MaOScZsaSSiA04jmxQNMZd082sqJU3rfXwGghcAsXLcYsiARdQj9SV0qjy/zLOtj2d3YZaHRI4MFN1PXNd8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

(Replying to https://lore.kernel.org/damon/20261122202258.161562-1-sj@kernel.org/
,
as the original mail did not reach my inbox.)

On Sun, 22 Nov 2026 12:22:57 -0800 SJ Park <sj@kernel.org> wrote:

> A right approach to utilize DAMON for auto-tuned proactive reclamation
> would be using 'age_ms' DAMOS fitler [6] instead of the age threshold
> (--damos_age).

[...]

> Workaround 2: Small coldness threshold

I tested both the age_ms filter and a small coldness threshold on a
vLLM CPU inference workload.  Both work as expected.  Sharing the
results below.

Setup
=====

- VMs: 16 vCPU, 62 GiB, mm-new 7d1a16abe4cc, 16 GiB swap file, zswap
  off.
- Workload: vLLM v0.34.0 CPU, a 3B model in BF16, 8 GiB KV cache.  32
  concurrent users, 96 requests, about 1,700 prompt and 256 output
  tokens each.
- DAMON (damo 3.4.6): DAMOS pageout on the vLLM worker process, access
  rate 0%, intervals auto-tuning, 256 MiB/s space quota, and a
  some_mem_psi_us quota goal.
- Setups:
  - as-is: --damos_age 2m (converted to 1,200 aggregation intervals),
    PSI goal 1 ms/s.
  - small threshold: min age of 2 aggregation intervals (set via
    sysfs), PSI goal 0.5 ms/s.
  - age_ms: min age 0, plus a reject age_ms filter for 0-119,999 ms,
    PSI goal 1 ms/s.
- 4 runs per setup.  Each change is against no DAMON on the same VM.

Results with MGLRU
==================

                     as-is    small threshold   age_ms
  output tokens/s    +0.2%    -0.7%             -0.2%
  inter-token lat.   -0.2%    +0.9%             +0.3%
  worker RSS         -0.06G   -2.54G            -1.80G
  swapped out        0.20G    3.13G             1.93G
  swapped in         0        0.028G            0.003G
  some memory PSI    0        0                 0

No DAMON: 26.5 output tokens/s, 18.4 GiB worker RSS.

The small threshold pages out more, but also pages out some memory
that is still used now and then, so ~10x more comes back from swap.
The age_ms filter gets about 70% of the savings at under a third of
the cost.

Memory PSI stayed 0 in every run, even with swap-ins, so the PSI goal
never throttled DAMOS.  As far as I can tell, that's because
MADV_PAGEOUT-ed folios under MGLRU don't keep PG_workingset, so their
refaults aren't counted as memory stalls.

Results with the classic LRU
============================

                     small threshold   age_ms
  output tokens/s    -0.3%             -0.1%
  inter-token lat.   +0.4%             +0.1%
  worker RSS         -1.70G            -1.55G
  swapped out        1.76G             1.65G
  swapped in         0.003G            0.002G
  some memory PSI    10-30 ms/run      ~20 ms/run
  quota at max       24% of time       51% of time

Here the PSI goal works and throttles DAMOS, so the small threshold's
cost drops to about the age_ms filter's level.  The age_ms filter does
well with both LRUs, since it doesn't rely on the PSI goal to avoid
hot memory.

Note that "worker RSS" is memory unmapped from the process.  Much of it
stays in the swap cache for a while before it is actually freed.

I'm also sending a patch that makes DAMON_RECLAIM apply its min_age
via an age_ms filter, as you suggested.

Thanks,
Arijit


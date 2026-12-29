Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DA46606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ml/AlSOa
Received: by kanga.kvack.org (Postfix)
	id B376A6B05B0; Tue, 29 Dec 2026 01:26:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0EDC6B05B3; Tue, 29 Dec 2026 01:26:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FE3E6B05B4; Tue, 29 Dec 2026 01:26:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AAFAA6B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:26:25 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 78C4E1408B7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:26:24 +0000 (UTC)
X-FDA: 85596036288.02.98963BB
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	by imf28.hostedemail.com (Postfix) with ESMTP id AC4ECC0004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:26:22 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ml/AlSOa";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf28.hostedemail.com: domain of shauneccles@gmail.com designates 209.85.219.45 as permitted sender) smtp.mailfrom=shauneccles@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798525582;
	b=tEqisPUluWwAjm1fteMZuJIib1cJ8Hp/ngEJqm6kThikSATS0L/kcTaxDW/QQwkcKFjxFF
	ckqaXWUEDcqOm5aLN+5jLMnd9Ejyxib/sFE9K+SepJ7Jmyf87oCLD+9wA7NvqNp3dDXmki
	GO6UC4lEWLnLRhhFbsSwGRcSOn1BCto=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798525582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=qg9vdu033ODi+c2L9pn6ycotLLHCAlyjPsGvdzyWhmY=;
	b=kgdDTShhg8i1CrqGr+fE7H0QlGKXxXT8oGnqjNlXtdUx+A05Q9HWKrkUM+2LPr2g2qUjRn
	j8p8HcT4C451RyxK4o2JshihNbY6Cb53XneTRiJ29rbVca6gvbLMrooySHR5v0WtbhwPIk
	SNeOlxcRFY2Lgaf2UCbKf9ecDHVyrCs=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ml/AlSOa";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf28.hostedemail.com: domain of shauneccles@gmail.com designates 209.85.219.45 as permitted sender) smtp.mailfrom=shauneccles@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92661384fa1so40304406d6.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:26:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798525582; cv=none;
        d=google.com; s=arc-20260327;
        b=XT1xoTMIuLzR2hgVzi3IrMkLPhJyTMXHhQFkOFSccGEm5uwnbna63iTwBihJWvBMcI
         dMVgUlqgKuUhrNDe1uAmCw+1zBViqT4YKGeX50dmi1nv7wThJGCqwOF4JugDXmaB5w/s
         V2KEEJ2V+n1QGUU+sSpBSHVOX2x/GA28zfAaoCowWmZdf+lIDQjW/VE+seQ39FB97xRW
         9sjx8OR4allEF2PfMXas7AJ9n2kvMWhov6auUYDdB/0ajrgjoYJ2QREk3sHZ3lhLQItt
         LaiEhZR3Ox6KhN10JMU9ROrfltJpxUdYZ6zn3kNKzYRe+LgM+w5y0HfD5tQBavjP/CEN
         MFnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qg9vdu033ODi+c2L9pn6ycotLLHCAlyjPsGvdzyWhmY=;
        fh=cUR5QQCkb+O8huxRAJWVgP6MuqczTbuTqm7t0NTFUhc=;
        b=SbDf6kwJAKRj7wnOnptbQaJTCTA2ZXdPpIndXTiFg9Hkh0hHBBehtYioMLLCCSF+eY
         P5B9hRgsbS5eX9Yt0B8jnY5xHXfyqsOvcjn1NgvzM52LLNF4asdoglV5EfGmJ8Emb3om
         jRe+/sRppuJlKbPVQQ7hUWHujCq/82B+lurmNXcWAo8nsJKhUYHfoSYULy5z0DgWJxyn
         P4Min6ti2F0vsXLZJWkFKfFdnj1MLF8XEpxg9BpUOYGBPHiOTaA7kZaKUw31IHc59nzU
         iE5Tv6IbwcjR8oWuo4Ael7y0J+P+rda9+VG2+wo8ZWf/pLHXlwj8xiUMxnFASUbsQdcQ
         GGYg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525582; x=1799130382; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qg9vdu033ODi+c2L9pn6ycotLLHCAlyjPsGvdzyWhmY=;
        b=ml/AlSOaVZpb0TsgEUf6PbeDdLqJp/gPbznSOgaMfE5FU+2JlsAy9YQtK+IWdhFOkD
         vuHhKnujXGyWFa0B3FZPvB70zt8G5TLJrB8/KeqO/8TEGi2OGmJJkAsn1+xM7L3X/Bdp
         F3Oz5Ap71OTJpD6PJs7DvfuCHi2PRSybEdE3nUHKgxK4TemudtiiIZDi8rKY2qodMe5T
         O8DcNK8FpWpDlscAUhW7dfw63hzwbFGBMQCXpFr6jJcSFx45ygkWFxuetJz1/3SiBqzE
         kJN7xezSi3RucbHhPjriaz7t6ZShvpaNEtHZXyChQIR39TFTH7IzVWic56CTQAyt9Sqy
         qGxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525582; x=1799130382;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qg9vdu033ODi+c2L9pn6ycotLLHCAlyjPsGvdzyWhmY=;
        b=nj28fbb36np9XjQ4S5oeptpK0zb9TP5+RHhpr/MHhgCwKSj9emCnYMzGR+kOqdOVzl
         Xb4aL22xKpRbRfGB/uQCdrit2aCLHoObMq3pjhrvXSrtBKPnowgTF3s+99Hvl2OTYxvj
         x3lejv1ar0WuZ1B/CQDR60dpklWGqhTsvD1ImkjZYgcxy81/MwnOXn14NYxaLWPaI2t0
         iajJiBnXSWWKck9a9fbFDiqg8NhWOco4sYvRIL25/9oQJwKpYkiRrlcaTGFRKbuvR6Rp
         zvGPPci8JimTTJDWa/eKb975Jv9IENOqiaMS23+IxyLgFbyJkibDC5V4+1V2l2/L3EYR
         Qkig==
X-Gm-Message-State: AB4q+uFhPaIMKIBJVx9NecTrJayc5C4hsr8jdtlujeCIVXU+M1ZDX5O6
	UYfDEUBOEq53X5pmmMxDTYJD3gY3U5sXnutpQ3G+x+kIsbHStPEXhUA3BfKzViOBCprEJ69DEfr
	Ts/PIW2z9rP2XOHmP+84J/cOE+JlSruw=
X-Gm-Gg: AZFdTZcJrr0ziwxGZs4U2v4eABGtu2Q0UXvkW+aXDItLuaNFOaEY3+snYOCm3HcxPn4
	lrEKhqlO/VRuqlogkkBe2Y9piY6yintF868l+JytYPSbs4W3SfgRag3Bii7FSw6Nd3TeEhapo/L
	Ouv8fNYou2mhPeappKkc2GHlgPjXa8LX9Xa/qKE46jjjIKb0AzfBi6ppGs5WBdCMm/OKfRk+VDX
	mb32EtlTaZCuKQ+dRb+wHn+vgEMN2+Y3LkovhaWLJ0frFBusqlkK9uMEiauX2klH8AhH5mNZC9w
	/jTCBFYHcqF3jyPJRA6ClTmPl7dgy/+bsqzZ4OEpoKwkSvXsgWcWNEp5y0umD86x7Sn8dpb6dGC
	JEb/DRe6Ng0D7k6xwFmuGjyRVhhDSyxOhVF9eTbL3Yyn2kMyzAv9OiMndkYIbg33GNu6CRkHfDW
	/91Cx0xItOqq+WpJGcBOiKgto4B6zYELYOifgypvrsmtffOvj+na5pCD8QDEBTeg/IQPSV24PpA
	pciZzO0IC5AijHNa/z1VGhFq2o=
X-Received: by 2002:a05:6214:c83:b0:926:8a43:42a6 with SMTP id
 6a1803df08f44-9268a434313mr66382216d6.12.1798525581463; Mon, 28 Dec 2026
 22:26:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Shaun Eccles-Smith <shauneccles@gmail.com>
Date: Tue, 29 Dec 2026 17:25:45 +1100
X-Gm-Features: Aa3M54rnGKyYZsltEDkfGf7-djfYgoGRKq6XYg530-c7rtfyriAeAnOXWDOWeBc
Message-ID: <CAF86v68R1FsBTuwPWCgLgREWmyC-9x_NKx6-W_AadZRBLnOEzw@mail.gmail.com>
Subject: Re: [PATCH] mm: compaction: skip DMA-pinned folios during isolation
To: wjl.linux@gmail.com
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	akpm@linux-foundation.org, vbabka@kernel.org, hannes@cmpxchg.org, 
	david@kernel.org, surenb@google.com, mhocko@suse.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, khalid@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AC4ECC0004
X-Rspam-User:
X-Stat-Signature: jkh96kj1wwku4rbp95hok7p8m658sii4
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798525582-28344
X-HE-Meta: U2FsdGVkX1/AoFbj2bbC174vOnZWO//natrHENURjPDdb6kG6BbUxuMWwkeXI9dLXa3WmSZFb2/iSYpCjO3cSQZ3R+SjHZ+dSZGNh+MYsiGb444GaeV0F6yHEuQZsSwbLOoHIQDhEMnktlBdd4Pzwll/YeahCQeV53QbE5fcgUvfU3P/L6PW9/qkJH/EA09JkUC9iquRcn49VuLSRskeLP5/n7vXx4LCpzw5Jqv893pN0FuGGmMkeAEcPLPDlHCFqMSfqr2vwHBkuTeWUyW10bjsXleVnmsaDSZ5edKA6OG4SBnh1e75rdO3CWGtOBA94OwtclIgsg+Y0dXJElZPUED38xevvQcQMLercltswQSRoJKSmjkXF1A9FxQhssYmxiNJb7M2ovfW8dI8WI2VdLfNbBP/FifW7zLJwAwqUC+BBRLBhr5j8jtlyYSpfgSA/y14AeCyAAe9+6js1BqhcV9LQXvx7Fe640wp5QrDZM+9fcmaTIfwjJhkGk36v8WF/wXhZ063GGCRyBcaFMkvJGBxxuB5Qos5cBcHe0MILwxAZ+7s5NSLBp4W/0yUd/YIp1+XvLV8D1knkT6zTAwhqfcuVx8fAE3AX+n2RsylOqcFm27+wlo11DxXD3pefv/roZ09pBz3SPuoU+6cVfkMcLBoNEaaO5PCkBEfZlslPO/2+fjSPU2dAvuYExV4of+IP+QsN2jlKdSOaayoVMdq7YRNo6+xqkd06DS1rle1QBYaFFpdanMl5DGhIOtX3pcLtKG6g8eeFqW+VHixn0RlSfyYrwz0F2IbXie4N4T5350tv0CoGZW1VAHp6/LjVsVfp60HYVsG226P76oWVCcT+CPSwHSg5jDFVocUSnLO7TlDGoAzs9Ydj/j0i145yq9c7RRYF/7nJXqsp+pcMzdDsLlMk8i+Dm7XnQkebdcblwbPM15nEvluXfem1yy0kjLpEQmXjmXq+Yf69WTIi5f
 yvUQRwA4
 9WpNa17F8vaOx+tsZhRwuigirCpIC3cOYhDmsm1yMWn720jnUEHMxbfCwZh05obfBxqZov8/HaF0ySM5m3ylH8piXha4XmKV6MZ8n2L9bFnpOCVexBxh8TWoOyIV8uk5sMuyTUztsczvZ8z26fYKd9+JRzBFqldRnm+WonD4/dHKAA06ErTJAHzJ/uLbKvaxQQv0Bc2UnHEzhjlEY4DaOa11UyiGHVfErVPASr4bXzlq6rdKxbG9QT0NmTgyNCdzLFcHhPsRcZCZd5B/RPxGwz8B5PNNXENP0dDuQMIE68dBOEM7fsoYPksaWslLpGHUzIF6wBvkP942tvtUrT8WdyZGGdPnkHpa8yhkOGCKs5JZP1eJ5tRQzoukXvSJcQ8jNthySXLZllHQv7l8pw41Wf74tJRVFy//xznk61PXO67Cx3qtCDj1d0KmT6rI1r0XlOHEcG94v7TQNVNV/Bk1j1x2JddA0fu8S/PrIhfrCwjs2l2E1wJ416GUrWb04oEfGUKv9iDMlFL9JesAtmSj6MVuJRBZGsWxhY5Uqo3Zo+UKli1V1UqvZDBtGYyE918Mp1xFr5JwBTIsWCkT4FL3Y4njeU5xfgd6uEwNps77Fjc7U53LdfeTa9SscJUUCxmVMM0JQYTxcHF33dxAj7215Al1Ui2t4VfcV+8YLcEfc2vC/vCNPA5VXmuPYrz8j9MiBJvfjG99jXY+fPxjC6WctcEI7jUEVLU7uAF3Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026, Jialin Wang wrote:
> - shmem/memfd folios pinned by VFIO with FOLL_PIN | FOLL_LONGTERM [1];

Hi Jialin,

I think I hit a real-world case of this problem, in case it helps. I
have a Proxmox home server (32 GB RAM, 7.3.7-1-pve, THP enabled and
defrag both at "madvise"). I was having vCPU stalls during
timing-sensitive work. I got Claude Code (Opus 5.6) to investigate,
take the measurements and help write this up, and here I am. I have
reviewed the findings and believe the analysis makes sense. I have not
tested the patch.

- VM A has a GPU passed through with VFIO and 9984 MB of guest memory
in a shared memfd (it also uses virtiofs), so all of it is pinned
shmem.
- VM B is 2 GB with no passthrough. Its balloon device has
free-page-reporting=on, which Proxmox enables by default, so it keeps
handing memory back and faulting it in again.

VM B is the one that suffers. Its vCPUs froze for up to 10 s at a
time, while the guest itself had over 1 GB of free memory.

I recorded the mm_compaction_isolate_migratepages and
mm_compaction_migratepages tracepoints on the host for 12 s, and
matched the PFN ranges to each VM through /proc/<pid>/pagemap. Every
isolation recorded was done by one vCPU thread of VM B:

  isolated           530,992
  migrated             4,414
  failed             526,578

About 84% of the isolated pages were in VM A's memory. During those 12
s, that same vCPU was frozen for 3.05 s as seen from inside VM B. None
of VM B's other 11 vCPUs froze in that time.

Host counters after 19 days of uptime:

  compact_isolated   43,451,829,742
  pgmigrate_fail     43,206,536,129
  pgmigrate_success      85,274,062
  compact_stall              26,846
  compact_fail               24,941
  kcompactd0         58 hours of CPU time

I also ran a test in VM B twice: start and stop the same program 24
times, over about 12 minutes. From inside the guest I counted every
time a vCPU froze for 0.4 s or more. The trace above was taken during
the first test.

- First test, balloon driver loaded: 33 freezes, the longest 10.1 s.
At least one vCPU was frozen for 71.5 s of the 12 minutes.
- Second test, balloon driver unloaded and all free guest memory
touched once before the start, so that the host had already allocated
it: no freezes.

I did not test unloading the driver and touching the memory
separately, and I ran each test only once.

So the pinned memory of one VM can freeze another VM that has no
pinned memory of its own.

Thanks for working on this,
Shaun


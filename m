Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26093606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 18:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epNd3No7
Received: by kanga.kvack.org (Postfix)
	id 2B0BE6B05B1; Sat, 12 Dec 2026 13:19:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25B276B05B2; Sat, 12 Dec 2026 13:19:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1490A6B05B3; Sat, 12 Dec 2026 13:19:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D64CC6B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:19:10 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 013A4A066C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:19:09 +0000 (UTC)
X-FDA: 85536142860.04.93C79DE
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf16.hostedemail.com (Postfix) with ESMTP id 20023180005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:19:07 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=epNd3No7;
	spf=pass (imf16.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797099548;
	b=otOSYl/tlYLcez8zVgY2fqEmNMcYmyZJhdauWqOQFRQEi9Sx/IyIDndOsxMWTT5YG+00cQ
	Di7s8FugkgHolvMtXXgFOztyVvaxUVLy3HCEGKqLr8dZ5u+b5lLB78TkZX8GSFZ8gD0l0N
	sHOSaVV67SYAFohSdUjEvmcUUtcEseE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797099548;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FiszeqdvxHzms74aGG+67XnNN1n6G9N/+s6UiSalJKs=;
	b=20p+wR61T0Olqw4Ifue/mwkCsUBp1pafMAsUmtJn77mxoz53ry4ohasFEjYcdgsh+haB3T
	bKqpUiiOuo8wsLwyA5vkUZoYb5TwSZO470hwx0XbZqzNOh/IGTbN+Eno/K3+CJQaaeAy8g
	oMMzjnicViJ2d8tfvcymTrn345LP3M4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=epNd3No7;
	spf=pass (imf16.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b595602a4dso2539307b3.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099547; x=1797704347; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FiszeqdvxHzms74aGG+67XnNN1n6G9N/+s6UiSalJKs=;
        b=epNd3No7VdMBX8dtGzIvPibRm36dUqR2eSOnxjpUWx0e7kqhRWqtAumhmbWkOPSAB5
         DVkYG0ah2nP88oEhArGxo9VuvsWW14dcfug0HfSZUFXT75gbjI97HKr3M5hyisgCR5zu
         8nwJ6liLg5Fb3+UhuQ/z0atUAHttzskB29Wa3fpQJ5BbWELe1cb5f0GSzWAzvgl126f5
         1DvuC3/W9k1A7XpZYyY3xR4IhqNLInaqoXii5pRcs6VMMelmjk7OcNlt0Qmm4Ww5TGmh
         ZdjgYYDWZdFNKZA+/T8H5H7w7UBo0RpNwEhNGRbPqUNE4SxGcYJijPaUaAMFmsamJLe9
         qCNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099547; x=1797704347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FiszeqdvxHzms74aGG+67XnNN1n6G9N/+s6UiSalJKs=;
        b=CbXGKnX08Futy6atXhomOxGYgMRor9JWEr0ImEJhM9n7+xElcN4IlU1m+WQe/lHmSB
         1NYV/Ymc/oZZoLcRRc1g3wISHZPdIms19owElUOIm65Bdzfi4iC495Da3AF7nocS3RQC
         C66dR1FRJp6dvlH8d9OaHAVxJJWJN7iZ6krEZ5bwelBPfpT1Gw04asHxpN0hB8g33PMt
         0Iwj/iccr6Ia9ye8PsipohZVytU2UagSf8TEEKnAR4KieVKCiKJEWYNa1yDq/R4M76kK
         5dUl0RxXcwB/lKMF8kfa5L3VMZNwHiwDN+C/6Her5AoLnt3IzaPfVv8xoBgXaK8/RQ1z
         F9TQ==
X-Forwarded-Encrypted: i=1; AL+hErGcc/RaCXOc51o7Zem5SYlw/eGDAFcEKnoiP/9ZSwvKqa2Vwbh1AeFOuF70oOpLDOrFV6t9aumTew==@kvack.org
X-Gm-Message-State: AB4q+uGLh/PoiisBVMznDj1cpC6XjdZXwU8sLDTaL9Hj2kNq0kW6dp8r
	c2NDc7M/pQmOTrMTSXDvNwfOZ6CMJhJ/H6C9hHVqvNoFQ8ZuqBsCwkc=
X-Gm-Gg: AZFdTZd6lVUUWPNSt1hEgV3YQsF4z8EKRoP7h5T4JSFenp3KZmE+dAZ0ZWMdKPgWf1g
	ieHSxH5CCexBn1u7hCJbXszqdD6zMCrrJlHd9aLoQISTKVkqydWGDL/URGbAK+B8VPWe/+gC3qe
	UNg5gxUsO3RAit6lq3h8hJjF1/m0Dl7qVXd5W81Mp/UQTmWM+v0j/9oCvnl30g1R0WZLHRfAL2g
	u4PtjEZ3Etbr/wxLMWTMsHWw8uEcltijDc88hLnPoBgDHLsyeXYWFL+APu0iWpotmhSOKFCCRCO
	2fOZmhkSa/4c/Z4iqYWuxhxhbpeDDhbrz5bnrdnJ4ooXnGQD2VpyTRRpXWd8wR+cc9PGT2XBL5V
	F2D0BuWD+bSw5RDvK6FstjXTXEmMu3H9akTM937EA8DTOSxwUCPPy0xx/39yODdPQvxWKllSozK
	Sw1Q53CMiRiWnkiSm+9nhtCEYrcjUuUrFh5VKVufLYWXMxR/aYQDJY3cGYs6p/0Wi/6KoqosUZp
	tG6pnStVmsKnuKhR+wlTu7+CVU+vg9PVRagu3yFKa3oVDiZNQ5/YdSNID1tsFJrkm0ZzVkwDqlq
	uvTUkN6YBwayw4NnjWTzXaoWrb0ZN0ed2paTkt2t7pobmxYhzzmw79YjtyeuUMVp3E4gLw7u8Wz
	U//p5Idxmsb2ChqR5PA==
X-Received: by 2002:a05:690c:39c:b0:8b1:70be:d4d0 with SMTP id 00721157ae682-8b7776789b4mr5723607b3.48.1797099547032;
        Sat, 12 Dec 2026 10:19:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:bd09:532a:5dc4:8753])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b813cf8sm3988507b3.17.2026.12.12.10.19.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 10:19:05 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Karim Manaouil <kmanaouil.dev@gmail.com>,
	Shivank Garg <shivankg@amd.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	dmaengine@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy driver (dcbm)
Date: Sat, 12 Dec 2026 10:19:03 -0800
Message-ID: <20261212181903.34551-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209213855.246931-1-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com> <20261201141259.2124188-5-daniel1.byrne@intel.com> <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if> <20261209213855.246931-1-daniel1.byrne@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 20023180005
X-Rspamd-Server: rspam03
X-Stat-Signature: tup1wdu1mymqa7ehtw7z78opt338wtmp
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797099547-581961
X-HE-Meta: U2FsdGVkX1/KxW+K8EAo9g7ffipB6eAAWRZk5F5kjIQMhoZQJiLLmg9Mvf7JUrghOG7iW3slzUTR3wRG23JPOn0iDBqQuhm9aELz9OqUqHJLhgWaR7cQJkHiXuZeTa7ToUZUlDfFX3B2oYvGWzziYPSXt0v1iUQtO96z5dpXWGtY3I5GrLfUQx9mx90/Y9w++FwJ0s/lxtX3FjUXAMaQ1OR2wVtltOxtw5S+1uDhBB0IKDACSIo/BjAHNQPD+1FaWIOvmOp6p0IrnVbaxOSb9tCEENCOh0DinuzGc1Ub5rkjXH9eYzuswAVQbB14A9ej9bGIlPNWiofvPB35pPbvA9RwxjUKgoGf8AnFXlcu7YJtQeuU+sOyqTTuFaogIJIfcTaVLqAcv9p/HjLvSnUWK54Bw6CW0cOkWnrzVVJOEmVa2aujTIvzFGpI1qZdnfAhD2aCztrH4vcgxWJFsR33m9uz3Z1RhSuvrR23xxTZbIGxDBoxLfz2TGeO1OkrHOV5yBEjr1dr2UL42E/9NV9lLS/BENXd+rCSL/2Rsn7YAfcGrf1zApjpJ/1N1NFJ/NXZyZWIkRse/CddQQauPYlMiy21e4BXLoebXMlu/N2FhczuiP8yHA96ch+rL7Zxy6fYS1jiinlEMlTafg4jw2SsuT0mWeZ/94uwPvv+hCdh0iqrjZ/Uro8ko1uBhiP/nCle9GHPcLfyIgfP4lPECK7fbztlf7pgILserpyFdVH0Lgv7A2afTjLHtcJNRO32L/x2wn+YsDKazmLSznGyxGcJUq7FtZPlY22y5YI31ba7UefTCUpWdF4wwizFvvYNlI4uiz/2SkCfNOp+lCm/hBl04e2RZRuLSv6GEbo74ykQv9OckgQTla6jqGqi1KnvkQ3OP3hFuCL6iZJ7QejhsLnz4fGzz5PvHFsrx8LVsaaYxatHVx6rVdBU3XkmW+/SKq5fTZogpF9ygLJ4VsmK6He
 5fqj6WDI
 MQxxFq/yE68LL/aTTDl1j8Y27wSC8Vh1JidergpSYQuYLR485dgIZIgIp6aOJ4tG1uu6dSfePPd7BDqNYfm3I1LGeXdh+g8BfFQd6ylzlnZi8LqHiWSp06mZXlR4FbUONJs4AHM2Akaf9E1e3ENUp7VV8BVJxiQIOQ0w32Bfcai/u3Kf3k6NW3j4Bzs6FeIBrkKBDLBRinKjSHqSKYbmSHdMMTXos9yT+3T3oujfqGvBQiYsxNLGU9nZk+y/CKjB5m4rTmC8+mVRc3E76WpJrdTHL5ZvukTEGLSJdmEvL2bUoKmm4D5BmulNjMt6C72PEowcRPuF7mMOMpW0iLiyQRReEil1BgYpRVuUYkXY2s93ROIIBD/JNNZruKaMLmajCSlqGzQR+kEsrV/bgiRH4Zxf228GRxJD/4JHZ3O0HmDi/D8f9Yi6PtYNYGht2W9mDQ7lVE3UVDWSQmtDNws5nAaEIrBAJ2+qdgPLdepTdrFkB6fYQGZq+VGWBXv/1Sy4wOewMNyL+8figxrPhUandR6T9U1kSxSiv8CefLddHyvvuZkBrX5+smLLbLAKK2s1cdmsVRCTfYWvPcrRbvZo8lk5ehsneyeDrBzJscNhxM86uQWlKUh6tYplnGMNTtRjcDLa85wlxP4sWGKD5tAYyQJDUUSdene60JwWdmgBIpQv3xOwlT87fTOCTuKNmgUwXg7aJxD5TJVQLtuN0cFa952znek1wfXN1iWCXQ7kCzu2uMDCWL91Mc9cgl6dPgJMEEyIj7/t5nGE3auI2Jrq++UCjFc30r8srftCuWcl77BsTnAUQApXZZCCMSA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 9 Dec 2026 13:38:55 -0800, Daniel Byrne wrote:
> I ran some tests for this. The test is move_pages() with one thread
> between two NUMA nodes with DSA, with both 4 KiB folios and 2 MiB
> folios. With copy on the CPU as the baseline I get:
>                                     4 KiB    2 MiB
>   dcbm (in this RFC)                1.0x     7.1x

Hi Daniel,

SDXI counterpart below, similar move_pages() test, on an AMD
EPYC system (v7.4-rc2 + this RFC + Nathan's SDXI v4 [1] +
Shivank's copy_mc v4 [2] -- so the CPU baseline includes copy_mc
v4). Both IOMMU modes; "down" = CXL -> DRAM, "up" = DRAM -> CXL.

Speedup vs CPU (= 1.00x baseline), three-rep medians:

                         |           PT          |         no-PT
                         |  4 KiB    |  2 MiB    |  4 KiB    |  2 MiB
                         |  dn   up  |  dn   up  |  dn   up  |  dn   up
  dcbm,  1 ch            | 0.25 0.32 | 1.83 1.26 | 0.10 0.12 | 1.68 1.18
  dcbm,  4 ch            | 0.29 0.37 | 1.79 1.25 | 0.11 0.13 | 1.69 1.18
  dcbm, 16 ch            | 0.54 0.60 | 1.81 1.25 | 0.14 0.16 | 1.68 1.19
  dcbm, 16 ch, skip=1    | 1.02 1.06 | 1.79 1.25 | 1.02 1.02 | 1.69 1.18

Same qualitative split as DSA, sharper: 4 KiB is a regression at
every channel count without skip_small_only (not a wash), 2-4x
worse without PT (3.8x at 16 ch); 2 MiB is near-flat across
modes. Last row (skip_small_only=1) is explained at the end.

> For a breakdown, I added some timers to see where the time is
> spent for a 4 KiB folio. The copy time is about the same as the
> CPU copy would take, and it is split like this:
>   DMA mapping                         6%
>   prep and submit                    34%
>   asleep, waiting for completions    39%
>   waiting for the last completions    3%
>   unmapping and cleanup              18%

Same four-phase instrumentation on SDXI (folios_copy_dma, 4 KiB,
1 GiB, 1 channel; your wait + wait-last folded into one column):

                     |  map  |  submit |  wait  |  cleanup
  SDXI, PT           |  0.8% |  92.6%  |   6.3% |   0.3%
  SDXI, no-PT        |  1.1% |  35.0%  |   2.4% |  61.8%

> But every folio still gets a descriptor of its own, and the
> prep and submit for each one is about a third of the time.

Sharper on SDXI PT: prep + dmaengine_submit + done_submitting is
~93%, not a third. Per-folio cost ~2.5 us from the same
instrumentation, paid 262144 times per GiB. More channels cut
wall time but barely cut the submit share (~93% at 1 ch, ~87%
at 16 ch).

At 4 KiB no-PT, cleanup dominates; that phase includes a
per-folio IOMMU unmap, but I have not profiled how much is driver
versus IOMMU cost. 4 KiB wall time grows ~2.5x vs PT at 1 ch. At
2 MiB, one descriptor covers 2 MiB so per-descriptor overhead
amortizes and wait dominates. 2 MiB up plateaus near 1.25x PT /
1.18x no-PT across channel counts in the 1-thread test above
(one thread drives all channels, as in your test). Running up to
16 submitting threads on the same 16 channels lifts aggregate
2 MiB-up throughput ~2x in both IOMMU modes, so the plateau is
per-thread work, not a CXL-write-BW or engine ceiling. Timers
are ktime_get_ns around each phase; treat the 4 KiB breakdown as
approximate.

> With the fixes and batch support, my same test gives:
>                                     4 KiB    2 MiB
>   dcbm w/idxd batch support         1.8x     7.5x
>   same + IOMMU in pt mode           2.4x     9.0x

SDXI's DMA_MEMCPY_SG is not in Nathan's v4 [1] yet; the submit
share above suggests it could move the 4 KiB numbers in the same
direction, though an SG implementation may still do substantial
per-segment prep. Not measured.

> I have a series that lets a dmaengine client poll for a
> descriptor [1], so the client could spin for a short time
> before it sleeps. I think that could be a good middle ground
> here. I think it's best to stay with dmaengine to keep it
> generic.

Your poll-descriptor series [3] applies here too, though its
main effect at 2 MiB would likely be per-batch latency rather
than the per-thread plateau above. On 4 KiB the submit cost
swamps what polling can save, until batch submission reduces
submit share.

Agreed on staying with dmaengine. skip_small_only is a
module_param stopgap: folios_copy_dma refuses a batch of all-base
folios so migrate_pages_batch falls back to CPU copy
(IOMMU-independent, refuses before any DMA is set up). All 512
base-only batches refuse in the 4 KiB cases; batches with any THP
pass through unchanged. Not a long-term abstraction; intended to
drop out once DMA_MEMCPY_SG / batch descriptor support lands.

Thanks,
Ravi

[1] https://lore.kernel.org/dmaengine/20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com/
[2] https://lore.kernel.org/linux-mm/20261201-batpagecopy-v4-0-dd82a573e573@amd.com/
[3] https://lore.kernel.org/dmaengine/20261019150632.4026424-1-daniel1.byrne@intel.com/


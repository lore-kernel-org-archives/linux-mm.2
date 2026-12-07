Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9ACEA606A6B5
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LM6vT3q3
Received: by kanga.kvack.org (Postfix)
	id 8311D6B05B0; Mon,  7 Dec 2026 06:59:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E2716B05B1; Mon,  7 Dec 2026 06:59:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D1B06B05B2; Mon,  7 Dec 2026 06:59:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 453866B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:59:10 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 49CE0140896
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:07 +0000 (UTC)
X-FDA: 85517041134.03.CC6239C
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7712614000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:05 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=LM6vT3q3;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf23.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796644745;
	b=Bplugpf4cgFQbAbaQBkhnVsmATphZEaUuNMiqd2FG/ZGK+tEujXYU7MHQJqBLSzhFzv82Q
	RNkrGCD5su5KlqXdSYP0qg0+iJECaRZlDm2Cfv8UEqlWytdJDuw5uqbKoQp+e/vrf1RmlX
	WUXRuc3soiCaNCE8Yt+gQmU9S0cb8eA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796644745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=7X1lYTovK2VuHa3w5P+sS7wt9tUJ6QTLIryxT37iTxA=;
	b=Gs8Ozb1wXeYY2BZMTENKBsQwOl1FOiJNqgHQO1MknQpnMKh7y5sDUW8/5lgTmYSMbo8B9R
	vC31k9w2/0X7T73w9z+iuN6ijgrKZgoKY5lUDqAubuOlhiPNVBr5uTq0Q7+v2W6lGOfMR2
	IeqB22q8gvRDCrzN56uyBR2FMho5n6s=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=LM6vT3q3;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf23.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38747f42472so5210074eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 03:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644744; x=1797249544; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7X1lYTovK2VuHa3w5P+sS7wt9tUJ6QTLIryxT37iTxA=;
        b=LM6vT3q3FyHOLs+T1eNCteP+nsLLCCrGoyKxqdbfD87Sq3+9t3ceLhA/Huch3ILRbB
         ZBuGKV12DeiVSOpQZJ9Kbh/6glXvtINFYyIy/EsK9tETBj7fm5B/16iOBhV820Rn+b/y
         krk5HsNaFlmYm1Iss3VCV3MPA7jPgtuNUkziE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644744; x=1797249544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7X1lYTovK2VuHa3w5P+sS7wt9tUJ6QTLIryxT37iTxA=;
        b=ZTTlDkxpSdgoUF9IEfqipH69vOZ+32AFinZTIYIKeK/wYgyzfZKeswNInqMWIrM7UD
         d2xfV/O/R4dHPJyP+1Bire6fy+e89a7CxUgDfG3qm0beV16PxskEdYFxDvGnFGdUBYK0
         xknZYeOUYoi9bIEhY+vq+PciVKREdDNJviUk1DASX/2dkcetmky9BxMGY1GQEYiLkR6c
         Az5vyhHha9K+lMrogtNAMIYqKhxXOx3bMIr8rsZpsYa17cGH30V0x1lj2iaMxeuB1tIi
         OJDK0J4rnr/aLYSsfc2P9iL4SwR0D4vTaxa9qpuwhiaRSvucUU8dTgGjWXjSKk2CVbKD
         ONEg==
X-Forwarded-Encrypted: i=1; AL+hErEvvTYJ7Vq34/zAkkmSrmAK8yBkjrAUVvwapcmtgitJoe5b98KP3x+qePqbLW+kYdeOg5dYd4H+5A==@kvack.org
X-Gm-Message-State: AB4q+uFCKoGfeNL4scOiKqVdKjoagPugt6ZSl88BpKjvB27AfxWl8smP
	ocvKrKPpqz7/34YK02pEzBU9N6mr4VAykLyAns9C0L8nza3tCiOp84dXWF1dy7OI4w==
X-Gm-Gg: AZFdTZcoP6DyUZ/Kap3jIAElRD7HjRh2YviSjRV1cN4ZvzwtGDwUSt5LrZz1Hz/LTu2
	fTZa94bYkpZuJb3KuCHtOyQHnijyljHtk/l+FxEZt9XVKwKFVY4CWgGgjapPpZC+mNUgc30DJmc
	cOAskADdpVja3kp7l6Uys7fw4+bw9oc55XDMrGIl/+T0hRUOkW6Kh2pdhJoKnfachblpeY7Dlyk
	FP9i/fFRdeEqrgX5imjzEKXs51ezk6RsXP+MpCxl2YKjb4XByjROEJG3xpG2vgezsCSskyPRqQv
	EHpbvD0XX4jW8Lrj219yIk0iaMNX06w4lmxhyqUOAlkmO0bEsqK6AJXLRuI5Gv7/2auxuZJTuHh
	WvXGxToWpDuIo/bb/O0FQYqcI+VoQnhpdd0oZePuMlXVEK/irG66CCJyL81/uUye5yC3qitFz85
	wy8uPf/ifIhJ26y6hS2DPQUwzapHaVU/rSAtbGH8tDpjqb6FeNvkzJ09rqw2jGx1GcpvyJIjINy
	AELFvXQcJmxjoHFRaUEPDFdI3B1qx+A70OyOpFf0/wrFjTs6bZqJwwAhLisWAVm5QA2NBqcQZrR
	LCz6Hv1Bghn5kA7OFgFf9fhoN/d0n2y9OttFdgZTydh0QRv1LDUvszq78uY5gZMt8FD+dIdp3L0
	wDrgGQtn+VuQdEtnf7A==
X-Received: by 2002:a05:7301:c009:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38751fc4070mr9691910eec.1.1796644743999;
        Mon, 07 Dec 2026 03:59:03 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:03 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred compaction
Date: Mon,  7 Dec 2026 20:58:37 +0900
Message-ID: <20261207115852.49249-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tnr6846irgw4gieygjw7rreto6xnj1gd
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7712614000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796644745-953063
X-HE-Meta: U2FsdGVkX18Y4/pGZhVIVhh9fgAEVb/BWcnWN9y9+rkTilOiAsRd+vhhUMj15NHTU3UyRJTTFjSJLaGMyOHnsLQRDcG8rnGzwbu+eD7lMY0h625fyJIMNXJwDt7aIA/R+NMuT1kcvVophfcFB9rzwNerEbnq0xpRx/E+p7zqZFiJoxXXGD9KKRKsl09nLWa6fYskJsvHJytlfX70cbDVR4CXxJqy6zxe1AO28elWVIdGCjT9GcrbE20O+KwOUpoLrw+MkjEGKQPDSvvify+zbBT+aOFQya580NoAZf7s0mkrN5GS9fIR0dLfmEMSrmdHL50YygQXmYmMJzKpbxJyM8sWv+JoBVyrMxaViba9jSlqUr1YUbf5xONltNtQmK35Qu2JVCty0/EilK+9nR+KoUTtl0+FTsnWq/vitI71Hl7ZVFv0kBX3k4reNn0PSEqGHBtj1f3Gsw6ZgRX3lTPY9QNFCH//XEn1noeErrZ67fBOFupMWoMW0alKqicHJNRSizNiCaWqZWFe8L5FEmm+Yvp39DCtmt1N+nJ0yu1jhcVqPImSnIqELfhAZ+tE5D2mAkS3FpW9xjf0fpJmuOUhrWygyKXAh+haimbcL2w7Fo+NmOoe0st4FCEvEOgmwHjyZEOwAFQgBDQCtSZMav1BSTsCVhBoeuFYR5fv1Yb8IbCx/laDMkisUJS7f9DH5ThOmHISZCiIZYQ3VRVgy4Z3+2F6J5NM8SgJo4dNNX18DHPgpfGcF/UUvOMDYg/Ji0Z3sGqiF/cuK4cmiGBBKG3ik8aix2dhL6GjWc0x9W9w3x49pZyn+21aW3mzR0B4MtfLCoQtvwU9RDCTfVf4CwE7wJciFZI2+ECLdHAkDJpPv0aF9bmJKDlFKFzWY/gEqem2GHr5NA40LLOPv7lc1JjX9g1BO3szRIaPBNMRfm6ON5l6sbgamI0wQcV3juf0oELCeqUWvwp+2NlqhUSeNaa
 u1jEDHS8
 OAAFXluDhuS4FLjrZ/EFiI1DT9kKeLDSmlH+K/q6D+9nnGTsN4fxL+KxjuX0d9opLZ1fMgY9USOI5kW8S8MpRoWPPnV5olPf40JcuFuOktB7YzIOHglZJ1jN3UT3uj9s5UybEnPp03dSUrJkWDTLiMrwzrtblqqPSQZcGtsAcI7LxSukLUqQGf1ya0yLCB/GL/lwvgwGRXmHovzk1oYAIQOi5C2dLmw9DETwcnDS4Px92EaIfadA5ECjUUS0PTHXPIdlpxv4T2/keoTJjemwrGnp2pCMfj5jOiGce9Z2N4e643gR0jMHqJzydnQjDyuCAhQaQWJbcLSY8DL0VKZ9okOMz2oGE3BdMUKzCtB8zDfBaSMmu5rqfJZQbjNd3YdbQcsJemw77XI7iSjN5XrGzl/u9IWOaPYTZBUoniOxcH2/4gpMm2RmFpQsT7ZQLbfQvm/UbC3/s8l5AFh7WZSrkPtv8x6KPD54sEfXrxqlHyGL03m2cU7ifJtPIlTVIAm9AqVcKQJ+LiZrT5ZXFvOhUZ0KATHFQCDAsrnfRHZiP9jt2p1MPRhQPCbBW1gctTu0QzkkPQj3eL8lfagGFBqKEr+aopeNpcA64HZbDvO2pF+wlw0ReXGxy3mLups+2V1ah4aov9m7cZIWAxaV1TApeFoasMAcCB+PIxNqqyX7RCZC8vEURMXqNcGuclCxiYj+++72nCKV/RetNq8VQCrifjp2a9g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a follow-up to Chris's shrinker removal patch [1] and Barry's
Pixel 6 fragmentation numbers [2].

Removing the shrinker avoids mid-swap compaction stalls, but without
any automatic compaction we risk regressing memory footprint on systems
that do not run a userspace compaction daemon, and on systems that do
proactive swap-out without hitting memory pressure (no shrinker
triggers).

Replace shrinker callbacks (now removed) with deferred threshold-based
compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
configure or disable it).

Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]

v2 -> v3:
-- addressed Sashiko's feedback (mostly).

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (4):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute
  zsmalloc: back off deferred compaction on no-op runs

 Documentation/ABI/testing/sysfs-block-zram  |   9 ++
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  39 +++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 164 +++++++++++++-------
 6 files changed, 163 insertions(+), 55 deletions(-)

--
2.56.1.987.g2ec0ab4260-goog



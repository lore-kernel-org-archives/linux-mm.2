Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C318F606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 14:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGMMtFgV
Received: by kanga.kvack.org (Postfix)
	id B59BC6B00EF; Tue, 29 Dec 2026 09:15:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B32266B05B0; Tue, 29 Dec 2026 09:15:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A26CF6B05B2; Tue, 29 Dec 2026 09:15:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6BBC76B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:15:52 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 58A4E80966
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:15:51 +0000 (UTC)
X-FDA: 85597219302.05.6E83C51
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf18.hostedemail.com (Postfix) with ESMTP id 62F781C0003
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:15:49 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oGMMtFgV;
	spf=pass (imf18.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798553749;
	b=fuR0mSXIde+MU8cp4wV/pFyclo3q5Emo5PZpa56PSGf7QBBOCqu+pmj0+bjVTuMGSy0H0V
	dy4ED4XYgQeasG9YNDnt3E5lH91w34FOupvG8JMeZ6YnEMEy4R+Vp7+f/k2dL1l+0gSbDA
	sSoYMIFmFWKCtTdiP7mS/3+67wMjAbY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798553749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zg62xBa8nFc7Unb1hRSTYQRqCibYa2ePQcPG4apCzcg=;
	b=rKlf0z5q0lCJe6wA4NJJMIiyYcDdhlBurlwN9A7DjlX8ouEgOy4LNg1pOhMHSPsjH4P96H
	RC0+TUyUIF9hbxN3DcF/YW+SYPSnZOlm+nMsoCHi9/HubeXdvGB0gKjGGD+yn0o1wzWgnc
	iOkqlmotxxaGy/v0rdRxZNBHOhMKd20=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oGMMtFgV;
	spf=pass (imf18.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f720af013eso40835735ad.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553748; x=1799158548; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zg62xBa8nFc7Unb1hRSTYQRqCibYa2ePQcPG4apCzcg=;
        b=oGMMtFgVh1PAOA2PJ4nx6tzLHgDSp0KXKUcVh1B+9bdHqpZPQ+TuORWe0McKKpnGmA
         5XK6Te+2cEmPBvVeaoWHk7E7DJmiYb+dAsQfM7Fn6Euv30fXwfJsg6cT8lpzxVC/RjE1
         OFnMzO5ICP1e1+7aST75hg4YJv2LCcGXwJkPrqjS+zvEcqsyRHvROsWqg1E9/DfL2WKF
         o7Z4zNxXfmi0CNK23aAwM4qIzLViFq/l2y97cRddJpdZjH/Zn9oSOecEWi1ArVwoax9T
         uWLm0kgyeIhQ/xBJt76/BX0oMA+BL5ALYgipyqTRgebgReEsoyWyevVHxHsRZSIG8f+3
         B0jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553748; x=1799158548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zg62xBa8nFc7Unb1hRSTYQRqCibYa2ePQcPG4apCzcg=;
        b=y9AS4oMFnXlf9dWn1L0IA8+0NnZdUXte+n8KazIEeyOjXFURj68Rx3Rh3ocBYkthT1
         unddCKlSjkROemgPgvwcnIj8mmly89c3GiO6dji8KAmtdZbu+1A2hY2wfrLLacnDXTP5
         pafmtMLjZw2aJc2KSENIHT7c5v8hln92eg5sRw0I8HBTZmGYDhFhj3yHqPjXyPd1epeT
         KGDsyWD1V/QswFACqrI7NUATc+HFZ50e6P6sUaQzRstMHLHJ9DH7pyzXdB7W2QJrXBX8
         iSTWn8b1Fyytw9ulDaZ/h+XrUAxpDlFAslgexXBK0S8rNe8mTlhSuJAvVTqCxQMEsvZj
         rgeA==
X-Forwarded-Encrypted: i=1; AL+hErGHgHqKsMzbYseGWkSbC6NG5SwUeMlo9nhVzX1q5CSVaV9vL6KPin2hGkghl2/Y7RtlDIV7NT2q0g==@kvack.org
X-Gm-Message-State: AB4q+uEHHpaIlaqVP2pNgrzSq6t2MAisymq/KqRivDBUM9Hn4AnVp3uM
	fLH96L6/phWxyWj6RHibVkXO0eHxuwEXule6YsZKr5NdshKfrcpLN6ha
X-Gm-Gg: AZFdTZf4XY52T2Gurup73mTbMXOJPnQLchjgWMczp4jKRZf0/QFxeBmkeylYYSwcZL2
	YOoyHdbogbOhWZgUmFs0IYCQJ8q1/5WDqf/P8167MfJXtegC2GZ4tzqYNm8qchAgINKZFrrJVBb
	Ao0WgpnVdXxRzBgCrSwkxr0ecIiQES4tNAunSKLtNaFadjjX+lr4vHZi/HfN/zkI94rO9tVZUQ2
	GCsT7FE1bvftityhQErKMzG2kpZOp69936sslnv3tsZaH4+QQgkBjzxQQf4VfbOIGtTf9NCuXGr
	6ur3575Y9LC7CQXqb8zvP1pRJuB4mCSWyDj3iey7weM9CrAr98xYE8Oj7VVOfc9AsUA8tnogc2S
	92JGuMfzZAouiD+BQo9mPOZYwl/1kWyyCapiqBueGHepbJhYPysINPhZiMEnoRsLZzHTl8h/8Z8
	ijYAxxcQ3JZahCTRM+TFS9SqyyCnb0IK8daGDfoNsviucNxzHlz4c8MYqaJoLsDqi5tODUkMoOU
	LydLXb/5IMWq7eqhtBMZCqxa0MErDAoOC250xv0XaaMcymZ83KXGrkMk832uovQ2oPToFKeBMBG
	bPGptkPJBaAoxp1XGpsfzHEWUTixmcol/4KdZyfs2MvL2yG3bhggQnuqZ9m5xJUwPGJ6BE/fpVn
	9ybNdjXbX+3QdgcGJfmOahH7bc/B2IP04jDFcbgI2vKcdt1C6z1iL+cSPxRIySVLlx4tfr9Donc
	OKFM2/4ff9WgsGZxTk5itEF5e2oaRar2qSdfk=
X-Received: by 2002:a17:90b:4cc4:b0:3b9:bdb5:8984 with SMTP id 98e67ed59e1d1-3bbbb7bd731mr15384626a91.31.1798553747719;
        Tue, 29 Dec 2026 06:15:47 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm23147219b3a.35.2026.12.29.06.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:15:47 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: baohua@kernel.org,
	riel@surriel.com
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before giving up on reclaim
Date: Tue, 29 Dec 2026 22:15:39 +0800
Message-ID: <20261229141539.721826-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229114348.262919-1-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com> <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com> <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com> <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com> <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com> <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com> <20261229114348.262919-1-matthias.goergens@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kpkdeybnd4enwtofiuinfj39cswn4qbe
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 62F781C0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798553749-333452
X-HE-Meta: U2FsdGVkX1+zysDl7HeYxi2TrqbKjqJDu51Dj/DaJnC7tG7PosmpRF7iIdk9zpA8SD+sexb3fSkkRx0mEUaGLu1W21F76am0YcoFX3mzcpUsUDHCODyBuzVkoatj5+/AwMQeveOoh1lU6+NMnBHqpri8i7n3VfaHYWC9diT421PEQEovW1IkwbW7Blydkmpt2jSMNvElNdlNKcpA3rZv/6w4M1BsW8kxQNZV0Cd0+ps5I7Y+Rn+SCgNv/f2n9tNhwtJolZpwamSj4UqPu155I1kjfIRTtB8SYNRQTF4ELjohIWXd8VBAJIw0qzKWDlcmPXYoNfW7fb9N4Yy4s7sgbrqouLvhPNuAoHueEQvkC8McngRyFmwD2fiZQrb/FTdT53rQLV4kJIC2wNCPWN4zEfAa2QegPdfvDZc7Sx4g/+F+I7EKBJLsiqZ+89y3Nu+WflHcl4z19l5SKCia31141pZJql9m4SCqzrNZg+eEDP9Vys7/CerQsWU8BGv/8MKF2YFYv4LNSrr/ZTSC7cHNRSlUgMLQt+lh9zrlsb1ym/FhE0QDYd6rmPf1yiX5vyPmdjml0ngp4ALw83Ve5pYT9sH/umEjfbs41LapITkONinzqD+MTgr40LvypbEnjzxGt/r5Xg8KkbuDXbZY7HK/6hioYbx8Lqgpu7hE7FciCs59azLnDB6fOpYqgvDK+5uvy+iTd1TPmVeMbBvBGEMAjXI/HQb1+dg6JIpGjTT3Q6a04y5ENwZxj6qJOZy8FBRe9BW8VnAPVgl3YtUcdDtMo0lXaN9hJT5l9rDAg01GXpy28M89SLf4MGN0J/r5A4ofCJ59R5os0JNQaLul+ewV7mWd87wPAPfreSePnfxkBWXgYfDsAyPccHHLtQZVc1BqgC+u9RmDDwAXjujLLGlvCgN6qjgM1HbM4tK+sOyBCYMa6Xfv1Y8uHA4wXfsPaYN9crfdNvcZQNClYmiF3z0
 b8EFUXWd
 eaF5Gh9u/UJAh+/M7vjrsxYP2pO3tb/kBKHvpnHQxzaB0x7wSK6Ww/wN2cx9h+u6AmYbOlmYUvgRYpk+IP/X6HV+AUz49X5ylKYhCxgQ7bRPX1W6CMR2tdq0bwNUwDe73rEuJdMX3ZXg/JZc/pzUX8rk/tVmujz6Bdp1BO7vi1Yujf3NKyxROeQIM+CIz4ZHSxn3xHSAs2RpuQqXlJZNxWk9dIVlyYuLAF6sj9t6QN9ufa8ziweEst53gaznnmV88qG86ERV35mObMqKtSuHRZJpUN8bJJRBaJGo6l+TPpeL8EpvebjRmPYmLWxlmNdr5Liq/Lr80ZoyXJFUdSEviQm6/302kTSA2jGPOR24vxmzaSonMVUl6hT4tqb1Iob/UDkbpeUEXSO7JFo2vxcHImf/o+tF6KDPtWhZrGgV+VgK9yOUWPJ9jmr1E5FtkiHRJis1NwnZ0hFpNz/OGYVd81bCMcNUJna6norH77HX6bg1pmdkh8j6vaJZuH7KN+0aBNk0DnXxZZTxzf7fO/EdDsTr2ATgaFdY8ELlaj07sNNosL7u9HfQSVHjAadljDdfrmMPi0mnPSJzHkK2/iS17NXH9YfwenQx2CxmGI+Ew9L09sRrfAqPvVuS+5FCKnm/LkVMXJSmLapqZUCM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry, hi Rik,

On Tue, 29 Dec 2026, Matthias Goergens wrote:
> - I'm setting up Android in a VM, but I have no numbers from it yet.

Here they are. It's a virtual Android phone (Cuttlefish, x86-64, 2 GB of RAM)
switching between 12 apps, in 10 shuffled blocks per LRU with about 8400 app
launches in total. The kernel is android-mainline at 2b61eb911346, which is 7.3
plus part of the 7.4 merge window, with my patches adapted to it. I made it
report 7.2, because Android 17's netbpfload only accepts kernels before 7.3,
and turned off PROVE_LOCKING, which would distort the timings.

Share of direct reclaims that got to each priority, and how often patch 1
waited:

                         direct     prio 2  prio 1  prio 0   waits
                         reclaims
  classic LRU
    without patch 1        17340     1.4%    1.3%    1.1%       -
    waiting at 0           17176     0.9%    0.7%    0.6%    2690
    waiting from 2         19149     0.7%    0.6%    0.6%       0
  MGLRU
    without patch 1        30305     0.04%   0%      0%         -
    waiting at 0           32038     0.04%   0.01%   0%         0
    waiting from 2         29601     0.05%   0.01%   0%         0

So Barry is right that the classic LRU gets there on Android, too. MGLRU
hardly ever does. kswapd got to priority 2 in 4-5% of its rounds, and never to
priority 0.

With waiting only at priority 0, the median launch time was 1.00 times the one
without patch 1 (95% confidence interval 0.93-1.09) with the classic LRU, and
0.97 times (0.90-1.03) with MGLRU. All but 2 of the 2690 waits were in a single
block, and each took less than 1 ms.

Negative results:

- With waiting from priority 2, launches looked slower: 1.12 (0.98-1.35) with
  the classic LRU and 1.17 (1.02-1.47) with MGLRU. The patch never waited in
  those runs, so it can't be the reason. I suspect other load on the host.
- This had no vendor kernel, no real flash and no heavy apps.

I also have to correct two counts in my last mail. The ones for Xiang Liu's
fix were from halfway through the test. In the end, 0 of 400 guests panicked
with the check, and 26 of 400 without.

His patch doesn't stop all of these panics, though. In newer, shorter runs, 2
of 100 guests panicked with it, and 2 of 100 without. The two with it came later,
after 8 and 12 s, and almost all file pages were still mapped. I think that's
the problem patch 1 is for, but with the i_mmap_rwsem: my test also maps and
unmaps the file all the time. If the vCPU that holds the lock gets preempted,
reclaim finds it contended for every mapped page of that file.

I could reproduce it in emulated guests with Xiang's check, 256 MB of RAM and
one reader, by letting munmap() sleep for 60 s with the lock held. Without
patch 1, 8 of 8 panicked, again with almost all file pages mapped. With patch 1
waiting at priority 0, 0 of 8 did. A sleep of 5 s wasn't enough in 2 of 2 runs,
but emulation is much slower than KVM. With four readers, as in the KVM guests,
10, 30 and 60 s weren't enough in one run each, and 240 s was. I haven't shown
that this is what happened in the two KVM guests: in 48 more one-minute runs
each with and without patch 1, none panicked.

Matthias


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28F52606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osAyTcTI
Received: by kanga.kvack.org (Postfix)
	id 3EE4D6B05B6; Wed, 30 Dec 2026 21:10:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39EFD6B05B7; Wed, 30 Dec 2026 21:10:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28DB56B05B8; Wed, 30 Dec 2026 21:10:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A47B06B05B6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:10:56 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1306180CCD
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:10:56 +0000 (UTC)
X-FDA: 85602650112.24.05CAE99
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	by imf10.hostedemail.com (Postfix) with ESMTP id 397EBC000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:10:53 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=osAyTcTI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798683054;
	b=zN4zOY/ATTEZlwlVP8w2xk5Ko9nWkm7XDSIQWaj6YLTDlQScoEPwnZDZhVnZloU09o9b30
	Wfiw0xj0o+SVeRF0FWsme09zGw+zqXJY7Nsq0gmPzZnW6ADExwZNaQFISrrVXECT1VP7el
	15pOw9UZVY0B/wIoxfU3JrAKQ59jlgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798683054;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4tQJiE66L99OKb++ZCPhrLSJzKXvsZmomhaR76/3rSI=;
	b=l4YLbA8v8gJhfaO74T9/i5/F2dP+SW7ktF4FIHRXLoWoq06JfOLmL+dr52+l6qg2DNkrAO
	VvHdkuz1YXwOoKmL6b+pbEa5XiErn/a0QX07VvxESnG56O4WRqelYdY0bR9tRjvwEfeRmN
	ozo2MlKFqRP/WRbYJblQGkgyprc1gFo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=osAyTcTI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so3451109b3a.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683053; x=1799287853; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tQJiE66L99OKb++ZCPhrLSJzKXvsZmomhaR76/3rSI=;
        b=osAyTcTInf9Yy/+3qVbTzGVlBjHZ0k/cJSlZAbZGZHtY9gB17vBvBNJQXWnDd/x0xJ
         BNcMkhP8DR1CJA6NdinUPXA0nKUiFNJvLHF98rWIt2XlJ1vR3SQD/4iZEAiFmvEwglFH
         EFXp2LSFhzUtffeKdE6HFnCwuaH6frFP6oQxZysrUc1mudHhviXnIaKfAu7XaxPJJNgK
         /Jwu82gRR5xyfEtKM5YqEqejYQhiplSDqjwe+WnmgcW9svyV9dkdClo2ht7xIvhOjOFx
         QMAfGJej+21j04ZIt6tItFVjrdW1WhnstFetFezvbd4PK983NE7lTWdohSd29iVXmqKI
         BzTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683053; x=1799287853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4tQJiE66L99OKb++ZCPhrLSJzKXvsZmomhaR76/3rSI=;
        b=lvF2mCaynZTGfa6JCF0uW5uxabpNi60kK6O0FcsBLzu0AbvAxxJx9ofYpTTzS5NLVh
         HKP2r+0PZTxFdqILiWBzwziwJw1ifcOhjXdeHzlqLm/z/4o6sjh7MKryD79AFwcwiR3W
         KJddv1rr0BueDmM9Z3aqVwAAVra2vFKdJrHlOdeBHxNbgkvp1HVnzLU3JHPfYTia2L/9
         OtRo6pINTCjcayA8zWLMKGmhrucv13TPdTQKFcsu4PhGRpQ0BKT4ZdZtrmbdcLZYmPAx
         apdRbxfHDgo7ZQWiBzheGywXt5rJN2p6iDvtqQgFnEM+8nc5ZLffiM/7DYuwTRsAlEyu
         cGPg==
X-Forwarded-Encrypted: i=1; AL+hErFBR0bQpwpohIuGnX2uneiwi0VFQmoSWxfDWAv3Vfb5ChK8yqOuXzwqlgd2vBcqY9yQs7kN7+8etA==@kvack.org
X-Gm-Message-State: AB4q+uHLpBIePMvM6/1Qi1NQ8Ac0YUUyLmyyyMN2j+IdQHspJLuT3gtV
	kCBY6z519+WvfX1qtSRDXyGcMp4PKR4QtE8RSX+qYe4j1RDRvYvkCIdt
X-Gm-Gg: AZFdTZdAi2K+Q02QA7plm8hK1ig3KMW37+uCCbNCAfb1sC5l4bqy6N16v4AVMwE+hVH
	QbQxWZhZJJ3NotN8Cuag+l0UiElF0j473qLBM0Lz71sNDroQcO3hV4CxP8FFnO7H4fWo4SMJeM6
	HkIJWEIm8Yv7VwUBPp6wi/RrN64r2DSAZEGKh5uCcOEGWOFe8r62cbw4eFrZ2QddsX9NRQMeUwv
	XhSkbjYXSrpqq2W0v4ZPzq8Lud/0JMYdKSEJlOPnx3VHQ61nxEz5kwuxmUYbB6vEuR4eGxaEh1P
	YbH5jutp70BTjT1DSTlVEqSP/F6S1l8zhlcsQWEW/tCSuCRMOZLH1pS1j8yTbTbkrPU8QM+lmCF
	0Xo9D1oEKrNcm8wyC+dU9+9YYdaQrfUuXQ/nAX9cTUr1HLKavbe6Rr8VhJ15TNPlIKHPn0iCGWH
	OwBVcBiEtEG0DSIc4uqC4smK2vCjHorbMNNCdMlCca4BfksUpDg8pZxvbNCs+wzzD2Yb98nAiMu
	LpPQ5Mt1D+lOkuz6XUTPFe7x5nzAPk0llgYzhG0SvDCyNk3RLB7x3n6JzdtsRawGxWGE2iM/4/i
	SQUT3HZ4EJNARv+ragqh0gEdHekVMsj9yLt4YF2UndLCPHKfOmhUkR0jvCYByw/pi7bJwGapVhP
	vOELBVLtW9qey0ETirG/xc5W/TTAFyYck7oimNj82RDKoK4CPIrXsGJip/Z6I0CgY5KS5VjIwAe
	ntBFyZAKJATV8cl6TUiPHghJ0mxZDA3KCepho=
X-Received: by 2002:a05:6a00:b52:b0:8f2:3cd9:c2fe with SMTP id d2e1a72fcca58-8f274c0a284mr22149071b3a.4.1798683052741;
        Wed, 30 Dec 2026 18:10:52 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm25619034b3a.16.2026.12.30.18.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:10:52 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: baohua@kernel.org
Cc: riel@surriel.com,
	akpm@linux-foundation.org,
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
Date: Thu, 31 Dec 2026 10:10:44 +0800
Message-ID: <20261231021044.3705056-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAGsJ_4y=-yAX-uNpw5GHO-CV5X89tUEQUi5vo35Kg+K_Z4rW5w@mail.gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com> <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com> <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com> <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com> <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com> <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com> <20261229114348.262919-1-matthias.goergens@gmail.com> <20261229141539.721826-1-matthias.goergens@gmail.com> <CAGsJ_4y=-yAX-uNpw5GHO-CV5X89tUEQUi5vo35Kg+K_Z4rW5w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 397EBC000A
X-Stat-Signature: pci9zudheczyx5mrj4iciykpnx975515
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798683053-150587
X-HE-Meta: U2FsdGVkX19xOTbKNAbuWEEHWQALqkQDDsfh5Z+IHo6qZoGnl+aZQY3ja815ypTp1fBzuRAcuYQwqjqdRosNuqTxXH4dVCTTctgVVH9S9p7sj53K9RCNT9KTdgGMriZBhIBGtdn8TNc7xGAjU85HUqITm8MSMuLwNsftH9neZ0PX+znSH6I+6+Gls6GGRyWnC40W/aoBJTWJZEhV2NlQW81qiEugQZB8itC7Mu39WroxA1yMCwFiMhrbUBwakkMuW1KfI38WnxWSfYHLLyLGjIXLzHmVWKGCEyuLKG2LxRl6mLtusAJiuwj3ShkB1xMM2r+6tYPtC+XIQaKaDkHkdnkK/gmBJi5rdWo5uKBrKPa8fsnyS+jZ7YHR8lWi3XrMwvjW46465M3QTvEqSTX4vOVJ00Jp4I49nvVQuKbZtvwi5z8+leIgqKYRGL/Nc0XRpbSMgQyRZY1qFT7Vp2dU1/yO6F3a2HwJUKZj+zzR25KjD6IK57h2FeLMFT6x2DK3Fx8AgDxf7DR5A+CoYOHmKpyAam7xy6VTIP+k0JF6dIPct7VJQIWJM/0kldnwPnyz8Q98SP+rQH6RYhf9lYRaRbDIDwa6846cWkjm5ixJHJq2AyoNlqS+7uTocy4ffW1Nq7FOEJ3gcBie940gP3fNopmLnPX20NDdzeRPOPi6A8IK+z9Wk9wmGx7lo/nOXF0//JLv9ob0aOwVPtWmAGkFVddE/v9amxFhYVsJy4dRuiqKmbjZcXE3m9nAjAq3KUMCgZ97Qpf7kkuDVwNZYB/VWaCJlJXBVi7lyyen/7MnLchhrQPYPnx+metTpL4qncPNcr6jxZgeJ9Cqu2ftUM/5FFVDKGDjQaPduLd42oi7GzSBEweQ1oaiS9N5Ukf74Ks4YZLhPhbvRd60XpNNVLleqlYXaxAJ3onIr0fuR9QK7YsAXIJoXReEJnbjQNQB8dBuaZ89ZqlPm5j6ga5hOPn
 Gclfsfxg
 vkaUjBRO6c0zN3SaLmdxNHeS++fRT1N626dCwnWcEI5OBLuFBvXgRfx8a0bb5uWd1uC6137jz81V1dsJ1bzUQNjUuYk1p6rggw6I/ENSXSeZoF9IQwzPcZoqkp8VdDFhKuUYxtSNmMHMGjUuz8pazp/qFnXobr6+gJNsqKa3ZQgalMzD1vjJHhrVQIXNk0FopzxmftYSZF8kVYxqcL0tmevxSJzB/haG/6SPGvOjtHjYbet6vJXNIR/grvoNldqkjs157fnu4x8a+p+QBSAEIu3QhkH12/ke7rwTEaaxfwQVgOWOaIWlHY4+uE3ogpKNGRkSMW0PW/e80snUPfqs/s7U4iRrgKgN4Yvt3kg94RkTQ3sXWjlkmMl+bFSkfyDUydYWn4aaaaGPD4DHMaBClZxSrJob1Zpl+ZRfgfZdYOKB8a2L28mGmqp52qczB58b3VLTmRsU17iGQ+9D/H24fgqqfA6bMpruNY/w0aSK0PeVG2nU071NRw6mNPbswLIp45gs/9UX8UcL9DvTY+Cgw2PI91ALGLfRVzipdiyryNDwlxrF2rc8637Wtowf/IbGoRNT2VJB3Ly/E/EfIIF53imYzFHk1O4k88Yc1RUPfsHWwfv6S0KBVPvxXnarWVUq2FzhyjBWfxPF6zC0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

On Thu, 31 Dec 2026, Barry Song wrote:
> I'm not quite sure which Android version you're
> testing, but Android is moving towards a per-PID memcg model.

It's Android 17, the Cuttlefish build from aosp-android-latest-release. I
didn't check how it sets up its memcgs. If it isn't per PID yet, my numbers
for the classic LRU are probably too low for what's coming.

> So rmap lock contention doesn't seem to be much of an issue in
> real-world workloads like Android, where we have a large number
> of both file-backed and anonymous VMAs?

I agree, for this workload. MGLRU hardly ever got to the low priorities there,
so it had no chance to wait.

It takes one lock that covers most of the memory, and a holder that gets
delayed, for example a VM with one big process on a busy host. It does happen
with MGLRU there.

My changelog is wrong about swap partitions. Reclaim splits huge pages for
them, too, if no 2 MB cluster is completely free. I tried that in KVM guests
with MGLRU, with one 4 KB page left in every 2 MB of swap. Guests that
panicked, with 4 vCPUs on one host CPU and patches 2 and 3 in all of them:

                          without patch 1   with patch 1
  100 ms time slices         31 of 32         0 of 32
  3 ms time slices           32 of 224        0 of 224

Some other partition setups hit a different panic, with nearly all memory
under writeback, with or without patch 1. In emulation the cause is separate
from this series. Direct reclaim gives up before a slow swap device has
finished a write. I have a fix for that, but want to test it under KVM first.

> It could simply be run-to-run variation?

Yes, it could. I wouldn't read anything into those two numbers.

> For simplicity, I still think waiting only at sc->priority == 0
> is a good choice.

Agreed, v2 will do that. I'm only waiting for your and Chris's view on patch 3
before I send it. My mail from yesterday describes two versions.

Cheers,
Matthias


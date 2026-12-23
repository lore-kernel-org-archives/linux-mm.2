Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72826606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 19:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oLUI5FXk
Received: by kanga.kvack.org (Postfix)
	id 3D1E26B00EF; Wed, 23 Dec 2026 14:14:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35B5A6B05B0; Wed, 23 Dec 2026 14:14:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24AA16B05B2; Wed, 23 Dec 2026 14:14:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AC9D26B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:14:06 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 26929808D3
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:14:06 +0000 (UTC)
X-FDA: 85576198092.23.14E9531
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf14.hostedemail.com (Postfix) with ESMTP id 578D4100018
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:14:04 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oLUI5FXk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3eh0sawkKCMU0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3eh0sawkKCMU0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798053244;
	b=K+xxfDYGb6w8YxO9s7V2emxBg71HJ9iDbMGKbfgbLFts8WLMgfivu81hPHvSBroBPNOdbT
	9jpEEWjHhUoJkBmB1xII5KetiZr2+dqd7l5ygMUSJm7mQC13/H9vNLtZFQ/YCcN6XVqRzn
	skC8xPoEQdXj3MdKcgw8Htun4Ik6tZs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798053244;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9vCO7EYLJff3cteb1p1IzrXR8mHU6CNNL8zcQCMp0bY=;
	b=E77g5QEAVYu+9nQtUivF3iRSF3Y5nztmIUU64RvCeZkgdL0cA0/mJr8TdWRYJQ4PrvvRac
	C0hdrrPXLE3THzaIZc14KdKUXbkbxWfGgIxvwve6YC8wsz/0X917dydZY2V2/CKB2pC5E0
	CWx658JhxN6ERUewg1ZK0HKB2sk5W3E=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oLUI5FXk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3eh0sawkKCMU0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3eh0sawkKCMU0pyrs5lyrrzzrwp.nzxwty58-xxv6lnv.z2r@flex--penghuang.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8665b75fc7dso1387818a34.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053243; x=1798658043; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vCO7EYLJff3cteb1p1IzrXR8mHU6CNNL8zcQCMp0bY=;
        b=oLUI5FXkfG4kO94GnY+JsgNn47sXNuIIff1Lu88RZ03VMPW5kc8dZ1tswAo6IXTwhp
         u+e/MLdLCJ/9NI+oL9DzYvOAt0VrJ/DUllQrALYkt0wlZJSQeEjE8yhw2NxXc2b1lL4q
         6LbTo901RN4JbZeUl3LpY/8XCrAuJFFoUm7pek7OMRMFuixUq3dmpYUIUo0ILthPgaep
         KN6xKr6NZlwmsKS+QsNs5Vj8nBoSstzTYnOquPujZafEGQ5e0rFV1nKXX1yxRb4RpuMd
         Jj80lsafYw5x0hsJh+bbp8siGL/p3DDYBA/dW3IHyvUKjw839PmMvQm3no+/5WA3pqC2
         4aEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053243; x=1798658043;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vCO7EYLJff3cteb1p1IzrXR8mHU6CNNL8zcQCMp0bY=;
        b=0eHTcMqreqR8iJDeV78vJox5i291AOgPoGbzQtx8n8bTnLBiOsQ8OPG60KWects24M
         k4b4qqdsbFXdtDevPLlXpfQvFOgG9goOwlY7oljd4avLmoW1gjyr6WwYqtA3OT7U4rYJ
         H4OxlOII6pcj8d+qqIEGtmrqhDQZM0bfIya26Ma1FR4tbuGlo5RqGo40+XCvYAbljw8u
         fw1bEsKQXBSMS0dp45ZLcNcpBUFskFrfBu7ZNnXM9EyD/lPlD6NTCAsPwTGj/UMbEDwc
         77dvnrSsTFoNiULBWt+a13nUDgVnBY8A0pm+ELbMtlN26WDxwSUDo6uKIX6Am8C6sxIC
         kA4g==
X-Forwarded-Encrypted: i=1; AL+hErFR8wINVPGZEJL5DAu6Xuy6xHuF+N9ZbHmd6c3AtzJ1SwIcuD7cUNmax3deXMLBMy94l5US64Mzow==@kvack.org
X-Gm-Message-State: AB4q+uFuETZ5XdXcaPV1tXRiJAY9LMOjktDoa/W3tjteh43c89o34Jsd
	htocPeUy/cr5wqjzOC9oAdUly0hYs+mKVz5SR8FL10Jpb163Vc+mOdX36ePTXqzMhnYTp5O30a5
	z1d16IwvAoH3FXhCY6A==
X-Received: from ila4-n1.prod.google.com ([2002:a05:6e02:5204:10b0:553:ce1:98a8])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c1aa:b0:580:4fb8:28f6 with SMTP id 5614622812f47-5899e5b717dmr6145336b6e.48.1798053242840;
 Wed, 23 Dec 2026 11:14:02 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:00 -0800
In-Reply-To: <7ca918e4-e0ae-4410-98eb-982a9c43a3bd@amd.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-5-penghuang@google.com> <7ca918e4-e0ae-4410-98eb-982a9c43a3bd@amd.com>
Message-ID: <20261223191400.518457-1-penghuang@google.com>
Subject: Re: [RFC PATCH v3 4/6] sched: Apply rwsem holder boost to the fair
 load weight
From: Peng Huang <penghuang@google.com>
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, John Stultz <jstultz@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: m6856ioeybd9mba1necr97e7q5d9jg4f
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 578D4100018
X-HE-Tag: 1798053244-537329
X-HE-Meta: U2FsdGVkX18+j7BJkbOXfzDYIg9IZ0oBAOZsd6OagtNjCqC1H0QW/qMp32ZysK3sujrX6dT4+apjGO5aZh+DJuEzpqxqp8Ihdwq2sqMjk4RsZN8+Oanw2OmTHwU1gI8/SLUTjE5a2wPgmja/HwRXAm8BLdwKYk4AfI4EFrdQyzpT/V8c3xUJ24qA+IVSKwz1qXLuRa1UeO4hQwlq0g7U/SN/UDmM4ovXpB8KkSmyWuVoMS+9DvyHSVzuXCNO0V8UeIHMpZ2Pkf3Jovamug21fQFSdvlif+5UXzmCwNGJ83jgdP2pjwEtxQEqedWzz68yphLjmXrn7DNlN3fBhh8yq+s8MkZWt/LMU+kmfbfFkT8ogwS6VHThYSXxuKfh0PuwKDXTGd5aHw6UIpY9keSsPv/chu3Sq+kHsyiK+4/aOCKYkQg85LQAU2QiY1T9+MMXI1Hnv92pfpKDIasxejAkN0jYWDFMhM6OUoabJuHrf8vh/4tCgtLs0pxiX0tEV9C/xN3a4lXZtxSW3KAbNJaiq95v0/huSKw3dyzZPeCC8J0O1s/gzj0/Atjdsp/FCabMMp6tekNJBi1cLkp2us+Uj+szceOZt+t3lxbCId/xcW+etQW/Kv9CUnzK9tuYNJYxvAUcZOHMpOxPQ4E4lMDVy6aLWZo1K5+WopYAMKOqWGzFga4E+40U8h8aXl4E14vJ59oa3/NO+KRuYAYQGwsgBM0y8CQhj/n/HF7ZvcoVI6J7kHIIDu+4JcZU4ksS+dVHwRdRC+i6Lc0ZpmaDBqlC/eh5UnXLOGYUtFt6ElNq4fkfy1tOtT2AadBKsDCotav44imzOFmRn98x0tCVaXVxDqwzy2B2xAtrYn7m59J+bfG2x3ecJakUS+wjgOpxVXG5hbyb/uQSxb+z8VDtiIhGtWTxwvi9rbKc/EBbc4+MgF9oqtRjSOESV6TsDTbsJn7CCO9gdBh+SSHIoFOE3WY
 ETvVGzjZ
 VEI0gsY/kiY5A6iRoDCo4J4mLUV2NNsxchpYckmtD1dIXaIkOFbbQ3rx3EFT+wYjqvDx100z2kqChm/MzpAlwVml60qXWollWCWQ/6tIn84Ikh5gICeloqV9imMIFDIBjEHH8MB0Tyxl4+3YXbaUM1X3Eqzwu+TBX5Hmu8yjYFCBNOBsE3lMVMx1mqo1+sE1NhseOh7KLxjFUqeSgpOl8xKnrEH5Kh8Q5xw7v5g5HMMh2Oq7TPaiy+3/tvMCMLf2V1b4gs8fDUrfj3oPMWMkW2kdVJIwQgRBlQYbpQv8bndkvuy43VPdoUSh/zM1zzUR9LFMseKpNVU/4Zlx6kezqNtA8maXyoU98LkhS6/64a/ZAgAWxkZuXiKZIP1d4YmjKZAGDgrWZDsLLIm1fMWnQFo9uqoibRfdcfycGU/EEym0usL6+ob5KtvG5jRgtMAeWx8ZnaC19VcdHQyOEx3xfIMIrgEZVP7MqBYialvQrFr3bu1/8qUXCmymM6zqaIwDW8HGNM0pA4Bjf2MjPHdLeUVrDAupEAzgGUAhBOwQmt/pGR2/fxEI3xiC0uyaYu5WzcfxyYbI3XT99HX6YAr8Zz2Ze4pGH/eY1M7zziwhK1W6IzpmXEwuUfR445GKAwoNxZetDMrelSYQ3HQM5d4u5WACQPdPMDS6uToowTvcYO9N4wYvj+Pin3Jitm3cMTJFE8QMSCHjvwvsgzgwsOj/NmCAuHIr/IAQWWekho8gowhP+oHWopz/a8kH2FH98ACFMov/E1qYyjwAZ3dilfSP8p639d6/7H3GSklYr3wuqDM8CFEErMlJjNm7mtucWqoPk2izea3FvRplNOkWtThcARAq42A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 05:18:54AM +0000, K Prateek Nayak wrote:
> Your scheme works well if all cgroups have equal weights and
> making the task more loaded will allow cgroups to grab larger
> proportions on local CPU but if you have skewed cgroup shares,
> you are still in a pickle right?
>
> Am I missing something?

Hi Prateek,

You're right, you didn't miss anything. When cgroup A has much lower
shares than B, boosting T0's task weight alone gets scaled down by
__calc_prop_weight(), so T0 still stays behind T1 on the root EEVDF
timeline.

I went with set_load_weight() in this RFC to stay within the holder's
cgroup share and keep PELT accounting consistent, and listed that
trade-off in the cover letter (RFC question #4 / known limits).

From the scheduler side, which direction do you think makes more sense
for skewed cgroup shares: keeping the boost bounded by cgroup shares
(and leaving cross-cgroup cases to Proxy Execution), or applying a
temporary floor directly on the flattened EEVDF weight in
reweight_eevdf() so a contended holder can bypass a low-share group
without disturbing PELT?

Thanks,
Peng


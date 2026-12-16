Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61A0D606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 04:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGuqA8TM
Received: by kanga.kvack.org (Postfix)
	id 4D51B6B00EF; Tue, 15 Dec 2026 23:17:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45EAA6B05B1; Tue, 15 Dec 2026 23:17:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FF086B05B2; Tue, 15 Dec 2026 23:17:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 078526B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:17:52 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DADC3A0900
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:17:50 +0000 (UTC)
X-FDA: 85548537900.18.8283117
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf20.hostedemail.com (Postfix) with ESMTP id 200251C0019
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:17:48 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OGuqA8TM;
	spf=pass (imf20.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797394669;
	b=FhwGwia4qwzLjdHZNVpVDdQ8Ah5lk6q6r/ME98tE4QLovcLmri62PZAeAxarekv4aF/jMS
	iygw8703FWr8w0v5ir+Pso8y+C60jqsNyVzvjSKA3Br8tDUXnxykwiqD5SxG4azIX5zlKa
	E7AeTbyKU7Jz2pgbogqxE47aNiOTlQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797394669;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=/ZncG9HxzQD1f8Sxzl8mKyLRfwAtOQKxhepV/fdEgmI=;
	b=56EQiuVVCnEuVcYdMXD804OG223HhjugKAj23tN0XKJpKgs5MiRSIIybPffW0qhYtbT90C
	h8+Epnv1HH/8VDm8YviSbYvLy48cLOsslRJWCHRKzXcK3cHbnztzegof70+ssh1H6AjlrG
	qSkpQmlwIOtZG+cPdPpfFWbUpPMttxY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OGuqA8TM;
	spf=pass (imf20.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so877395a91.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394668; x=1797999468; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZncG9HxzQD1f8Sxzl8mKyLRfwAtOQKxhepV/fdEgmI=;
        b=OGuqA8TMpnqjBRUguyusOvyrojYiZ044jNh6OB4A5GNUx2JgN3sqbHbCcG0+7k3b12
         MoC/cVIwfkV1OhC4xIClvw6B+QqJC5fh4PdM3WnaefwXPLcjTh3fKogSe8Or+x/X2U8r
         bcbEyjQS/QgWCrHAdBIUE8glAuM3PbPA2CPZ2y9Zy5CeUR2UlZRMPuJBTu9CnqX2EFIW
         +Yxtat75NfDOR1ua07ZuebTjLE3FaWDBjmQkHZg8e/LHPOJuqUie+NSnu96k4813BRLX
         I0NbUzZiSxrj3ynZPQjuuViXMPxUYYJwQ+zHk+RHEk1Yj72dlM6c7fI2blDPnDsbOiAZ
         i++g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394668; x=1797999468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZncG9HxzQD1f8Sxzl8mKyLRfwAtOQKxhepV/fdEgmI=;
        b=Y6moqg5hvJWrwisd2hcH+YpqWnxJ0rg9cByNI26K8jJlj8Su7ZYSXqSAa5Iy2C1I7H
         N/IEee9jzDYX3/2oDcRANt2kPGHKjL0PSqZIhiZo/vWOXlu/vaYadHacaHvQGUnoGom3
         YsBA8nt7jqKKguetcq+IFhyKi3v1aSHhqPE1v2cUTSg3vdtJFdZ3vlqrNsEvGvxLo9wj
         yVRe+d9EtayFrODyat/gkQc8XHkgkWVW5tK2/WZaA2LkB22c+fYqjCb4UYR/K8G5ZLuM
         dmDzR5hXy9KkQdqbqiRGl1LbaDpnH+orc2FOZ74OoZ6CBoo96aRLoii7T8MLmt0ZMbfA
         eiYQ==
X-Forwarded-Encrypted: i=1; AL+hErH04ubzRKRNIg7g697VU7NvavmGZEoeebLa4WufcnUGsBN7khJaGHqtxjJVVOeuluyTFApR4VsN3Q==@kvack.org
X-Gm-Message-State: AB4q+uGzrsN4RXCPxi82uSWhZtCSpUSqPeTJjMu4Cm0KuQZF6+yPc9lf
	PqRo6b4tjZBgIFcLar7GnYDiCbKW6EGUpjQrZSO4nWX/ht4aup2SIUS6
X-Gm-Gg: AZFdTZeRHEPfJJB98RxGkjlbLmBLimOemplf6vjcfpJOKjY8BJ6o3Tu6MrFAwvmyK8K
	OYq7VZYJ/JKCib4A5BHKHVTSjVfv/K/Z27IYXggD6QzNIphUXSHmdPNIG/xihQ2SbjtQAdl+b4T
	sHQdvqQ5Q5v6+oPojDfj5MfJRyVpNmJYLOEs9s7ON2edI/vuoaJjLpOVcWD9wQMeTwNt0yexKeC
	7haIrww/aH6LRiPez1jr6nKEBErVmouTdsFzRRbcTIGevtjW/kMOuhFt99qyl7Y/kUc2X6M6rAd
	7C7DKCANAg1CQmmeLeZKLxk0gCMU2gumDQp/HD2DofPAH4kCET6Ns0Rsy2rXl9zUaoyDD+ICdBj
	Cu8ho0ZXO0Ln5oFsB0mZKJ67O8us0lpZV45xVV5J1FBodcUIBUxV3poOadHsfuMsF+v19T5VmK2
	U3UvBLGkPXcoTxGolarNKNzjau6wCxpjL5qiqF247bZlAtggGEoRPlJ+aJm9Vnnq54B9fmPw7Qw
	0JH7ACQvlte4meJNMO/fHCBKyn4LoUsmcgdUv4XjlTGZn0S64E7qtEt6JJSs9Xgz9t3UwmrpPr5
	Ak2SqJ7Adz5pSonYpG83aBw83w+hZRjB276o3ocAzWimZtghxMH+XEf2M5du1+g=
X-Received: by 2002:a17:90b:3985:b0:3b4:fa58:73d4 with SMTP id 98e67ed59e1d1-3b94ca46a63mr670346a91.50.1797394667683;
        Tue, 15 Dec 2026 20:17:47 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e36sm7146489a91.4.2026.12.15.20.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:17:46 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: david@kernel.org,
	vbabka@kernel.org,
	rostedt@goodmis.org,
	hannes@cmpxchg.org,
	akpm@linux-foundation.org,
	ljs@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	hughd@google.com,
	Alexander.Krabler@kuka.com
Cc: liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	surenb@google.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	apopple@nvidia.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	harry@kernel.org,
	lance.yang@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked memory
Date: Wed, 16 Dec 2026 12:17:22 +0800
Message-ID: <20261216041725.3378564-1-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 57phie5kxtw6uq967twjdfqdmnx5ge3o
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 200251C0019
X-Rspamd-Server: rspam01
X-HE-Tag: 1797394668-147139
X-HE-Meta: U2FsdGVkX199KjupmikH7/JJTOpQrQPWzxFeDBhHJf0fOJP0oKU4DwZ1pito0DuSbWm2h9VsAc9viuLaizXhe3UuogB9dGv0oix5cZLp+XSLUz1nDg+MnCOuPeQm9IyWe1MF4knk8wquH9yraQdZpRbBzYKZiLVCPKAR+H4gU9prehOVU6zFll782psVVsNz1HJB8+7U3Y5ZsJdwwtv6asDlVEfd8LggvK5zFbMGsceYuO0Gz+8PkvzNkXOlS8UhJOK5dOgSPE5moSqnEpV2LRW0KtK0hKJMh7SFRH7QecXpSNJFx5UuMvXT/HVTgRWHaVKD51uTGv5fyyvkNfn7khZRE6lAeSdKGO5R6tfA39JbZ8v4PnB5h7evixHij2rb+r5XOcW2Xe0H6zxa3ek/8KFPzCrd19YbUyR6fdR0DpmP1ua+yOQqpMLYuWqrOYO9R5rsIg76brf1ecOlz9MZL5HWzalo47eqA+qc7W5d/29o/tUTHLjEpqMyqChyAOV56/+sGXRGhptfqXyF+9asbIKUBvpqoEaAKmoC2W6imild48M9H8TKXwuKYc20tOkgeu3NJLLMgZFCXHSkSTEfdsw5f8cpeiyiXax5wDAZE4qs58PW57Ch6+Vntdpe/mTtCIvGVbJxe9QWDcl7C5StvxTFIxtjY529Dcg6CiKGCVuLfV7yUj/hkKZVHlzHciGYYzYoD0orN2DcTkg3UZ1KC7j212XHhly0ORFMCT4sTE7DXRAdXYjlKC8rYtlc6ck7kH/ccFlFq0JD6RqwiL+1tcEtybWXGX0yi6g72Jre66L9VSz7NU96gulepP7xxAKaBeZi8qGs8HkbJT7iMj8Pk6/ISMAV7PHJIkAAKie5fxwzEpqkMNPwU6l0QF3pems44Lam4KXIGG0+Ft+QwlsF8VrjFdUa3hgR0kfpEXrOZyOr00nmb49KezwHTmUxzrIUiNFYM0TYxqsbt2Sf84h
 C4bKgsG9
 1qBQJ6NGIFox9VGFkVd3EEZ4xH/iT4Ha7jGi0CK0eFkcItupewj0sua05+oXlFgudRKXoQhtmFGbk6+u36YyGxX2CYVIPgRPMWw4j4ewY8JBQIO5eMbn08HUGivwhwEGEIGaemPg5ovNJqQhhRM++ca2jrzNR2zCUbg2/rEpBEMH7qvJGj+aUaZzYS+HSl/DNhWJnuu6leLPb9/Oh9dxnFKuG9nk8AEz8Nj5p9f3jzzsZXZ/zvyz4EykgzS8G0d1gAP7Sw6KNf59QN9SXhdmBs4+L8PTMzUob2CjSkhtj5DakhzgDUsG06umvkZ6fTk5v6WH6m3m7CETSGGcZ4SK1Tl2/fV/HPR7Bk6voNhgU9ss3w+GaPnTvxKF9rbNS/IH+RGY+rWyiNyNzV4/qsUlnAWVjlei7jUD6UoGNac4CT4XYHgLYaEIA9uF752v7oo3UkLgIjfjHLM3CPaTni1S403jHbvC8c7ddPZyfqrEumxKfrXxTGJ96PtVyzaV1YLeBcbXHsCYy+iHKeQWgqoIoZdy5oi1VzFMXFL6cKRb+7DCJ6x3t1FnGRD5cnO1wq0i2Au5kktBC0TCw2Ck5Is24YI6sB10EE+xXfYZ4Lv5dwTdUbUFpsAI4EebrrIx3ZSYGKNQrbFr9W181kowP4HKtoov/Xy7ZT+xce5mwvV/7GXujdouKkVCF0epbykzxzBUXRnarXrPQzZJ/AtPcLiFKhY0M9WBqALNdnpDkfjGoIefcuyc0Ulk1TqmMXOQPyJL+gceYnhANIbDMXRssQGHtVwpda+9UqCFTztsHCxUywsbj4GxtVEbGiIDY9zEMEFyjRvXAsnZcLbFrLDxKK3oPfZ2xvw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Real-time applications mlock memory to avoid page faults. If compaction
installs a migration entry in a locked VMA, a task accessing the page
can still fault and wait for migration without priority inheritance.
Alexander Krabler reported stalls of up to 1.1 ms during compaction on
PREEMPT_RT [1].

Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
compaction can still install migration entries in locked VMAs and
cause latency spikes on RT kernels. This can happen in the following
cases.

1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
   which checks only PG_unevictable, can select a folio in that window. 
2. Even if compaction also checks PG_mlocked at isolation time, mlock can
   still set it after the folio has been isolated.
3. A partial munlock() can clear PG_mlocked on a large folio while some
   pages remain mapped in a locked VMA.

The series is organized as follows:
Patch 1: adds a per-task context so the migration code can detect
         when the current task is running compaction.

Patch 2: makes compaction skip mlocked folios and check for locked
         VMAs under the page table lock before installing migration
	 entries.

Patch 3: makes the mlock walk wait for migration entries it encounters
         when compact_unevictable_allowed is 0.

v2 -> v3:
1. Rework the first two patches, drop the tracepoint and defer CMA [2].
2. Retry the mlock walk at the same address to avoid double counting.
3. Drop the Fixes tags. The issues addressed by this series are
   longstanding and cannot be attributed to a single commit.
4. Rebase on mm/core.git for-next

Follow-up work
1. Address CMA migration of mlocked pages in a separate series.
2. Avoid unnecessary migration retries when compaction encounters a locked
   vma.

[1] https://lore.kernel.org/all/DU0PR01MB10385345F7153F334100981888259A@DU0PR01MB10385.eurprd01.prod.exchangelabs.com/
[2] https://lore.kernel.org/lkml/20260707125925.3725177-5-chenwandun1@gmail.com/

v2: https://lore.kernel.org/lkml/20260707125925.3725177-1-chenwandun1@gmail.com/

Wandun Chen (3):
  mm/compaction: prepare a per-task context to detect compaction
  mm/migrate: skip mlocked folios during compaction migration
  mm/mlock: wait for migration entries during the mlock walk

 include/linux/leafops.h | 11 ++++++++
 include/linux/sched.h   |  4 +--
 kernel/sched/core.c     |  2 +-
 mm/compaction.c         | 16 ++++++++++--
 mm/internal.h           | 58 ++++++++++++++++++++++++++++++++++++-----
 mm/migrate.c            | 14 ++++++++--
 mm/mlock.c              | 32 ++++++++++++++++++-----
 mm/page_alloc.c         | 13 ++++++---
 mm/rmap.c               |  7 +++++
 9 files changed, 132 insertions(+), 25 deletions(-)

-- 
2.43.0



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F16D7606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m9PSyYBt
Received: by kanga.kvack.org (Postfix)
	id D181C6B0601; Thu, 17 Dec 2026 18:07:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF0266B0602; Thu, 17 Dec 2026 18:07:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C04486B0603; Thu, 17 Dec 2026 18:07:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3DB5F6B0601
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:07:10 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A96A31404EE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:07:09 +0000 (UTC)
X-FDA: 85555012578.02.7AD29B6
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf15.hostedemail.com (Postfix) with ESMTP id E648FA0020
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:07:07 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=m9PSyYBt;
	spf=pass (imf15.hostedemail.com: domain of rientjes@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797548828;
	b=B72A52lBr0wOqd9YCB/IQAp2E1lKUUAX+raKf9wGnA+LLQL/maZKDTj3V+QOeQdlyjDxcR
	P/TN6bE3gIZd5XSWZxIA4PP/JgBhBurkgGEIS1XzuxlL0eiTi8HGL0WFY9Jl5TKkjDukMY
	WamIZREUyMiqjYgJJNQmx82OwV555kA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797548828;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HhPQMfVu6Qwkc43u4FLWhLXWx/2vPz0KvKCaZ/JUSzc=;
	b=K5ibsSVLiUzxDxUfu1q357iPlrpKvq5DJXvhhXxdeD/n4Rmx7PN0hBq3u603GR9y/VGRWM
	cdir/AYlYbgLvFJvPq5OQCtCQBCUdE4lRx1MlGBYqueChzX4YgiO2iNDguvOdlDIaWsHTp
	RKIrKiSN5TXgAluno/I9yGZwKyK3Kic=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=m9PSyYBt;
	spf=pass (imf15.hostedemail.com: domain of rientjes@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f146d5607aso33075ad.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548827; x=1798153627; darn=kvack.org;
        h=content-type:mime-version:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HhPQMfVu6Qwkc43u4FLWhLXWx/2vPz0KvKCaZ/JUSzc=;
        b=m9PSyYBtQRrwh+aygnyAS/FPz5Kb33x+5Hb0KbI/95kplTPfkhYvPhRoy4p2ENYgxd
         TDZZAkng3dcI0YMmt6IU/OgO+IgQlNvnAVs1IxDTGb9q13KuqoBIJEBiT04XQVTuAwyA
         mw1SbjB2BKecauUrYCBYJLk3oNmTS7CgVf5xTBnA/BIXYoiZ6Ncvzkj8Idjm4dYiKvlt
         BdYfFeRBAa6ZbV6UYIcaXyb3a8pPGeqii7tscXhPdbb/b1aYVgThej2LPnzOa6Y1C6dA
         eawD96Y1a/F5+vFH+/gxAdl6iLoXB0B0kDZ4jJfkDVHJfFtLCnF5zxBGMuYRrIkBZbye
         cEPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548827; x=1798153627;
        h=content-type:mime-version:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HhPQMfVu6Qwkc43u4FLWhLXWx/2vPz0KvKCaZ/JUSzc=;
        b=bJZNiVxlR6mpxMVRRtmlNnxNfpjunwZDETnFb+Hu0V/Lahh5024rqlJBomWgkJ46uB
         J7xlPXyB+5U49Y4Hn+nHjBgonlqQ68TnRFFskI+YRfJqu9u/4hNzMzFIuVsA/UOboBHe
         iBtA4E+R05KJ2HKLCRg3QCkEZcWujldhOY29wCxTR8Tzt3jyK5o6QZ9ub/J+rWxnSz0I
         uw8xgXlSl/3y6YPcynlc01s1rbnWa3aLTTdS0p9RwFfFEDW//tDYYNSIbygPD9QqiFP7
         OihhFLNh4K2qiB0G7xL0bKbwgnWRQ61jgw+/DItT3Bmy0u1ZRlALH+zQOOmHZoRD1QaB
         Mnuw==
X-Gm-Message-State: AB4q+uFGDLV9WOwllfZVWEwPWGy0Rp5XxqqYLlDEfj91YM+UWVFjNawh
	L9wHkIdpdRJQFDiI9tL/ii3Z9eKVzzZueCqT97cn5GJ6CjGQ0oIOK9OOL113JmAL7Q==
X-Gm-Gg: AZFdTZde9vBrU8uWWSxKLIPHcRYIWb0d+F9EQwpwXYFuDoHkqgCFSpT9LlNOdFSTNU/
	Zear3bMBIZuWDJ8bQY3ebGkxod207g8+OsgZPtOcAaZWdL+C5CwdfpEHDFYozXSjr5aIL1pcPZF
	nITZgbB7+cC5JDMz0tOXO0nKf9ShraWO7S+n82KeZVUMTl7huUZ2RfuSj0lIUTrn9eOKfHy9MIo
	5qlJ9zq62zdAdTkE1Z1KMd1ITsOhwJSgB5hKoXBwCndJ4oHeO9LIOTtjq/bruZi0qvfMuo3ru+J
	B9SBWAry7qKBKIMBpJ73p6Jt1rHf20rRLSx9h/wO7I7umoMtRkQPFWlaBu+QmRGbhURUHJ0BU2H
	eWm5TcbZiYYcw2VSZtC4ThA115bkvVyxwGBHM9RmlzOSZizsAAmjcGT8rre1yPEV0WzshmF5quJ
	hAir5vTAQ77u5r6X+qaWdhWJ368/UADzjenJJoqSbDe5zSt0onn4JE8z0kFPe0zohwvwNNMrrDz
	b9/LMHm3AZsMzEIq9mdK9o7N7sSfoNyRGwwTkXQ3Ousdo4wDpVc6kzIqmvmy2bsnpRBGjp6iDR7
	SuoPBd3uA2jSsKwnD1OVr/0h3fztDkg1hgBCe5GSKIlPkBgCpVGvFR1Dfp2w017jpmQOE073HxR
	KcD0hBJlbbIGMohFqgaWkPi6WqdmJPf8y7bymJBF2q83xR35QWj5VhOfue5RDWn+qaw9n2+71Ev
	tEDRtC49FB86LiijeiK1V5TlRcmh2AIzklSPjBk+wsrPb3Pv1MyJ9xRHCusCHqQfWxuZ0ygr7GV
	q+hryrGfpmXHywP
X-Received: by 2002:a17:902:dac1:b0:2ef:d8bd:38fa with SMTP id d9443c01a7336-2f56cff7e01mr76635ad.16.1797548825980;
        Thu, 17 Dec 2026 15:07:05 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:323e:5013:aba7:54f7] ([2a00:79e0:2eb4:9:323e:5013:aba7:54f7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7897bsm7090183a12.18.2026.12.17.15.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:07:05 -0800 (PST)
Date: Thu, 17 Dec 2026 15:07:04 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Davidlohr Bueso <dave@stgolabs.net>, Fan Ni <nifan.cxl@gmail.com>, 
    Frank van der Linden <fvdl@google.com>, Gregory Price <gourry@gourry.net>, 
    Jonathan Cameron <jic23@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
    Raghavendra K T <rkodsara@amd.com>, 
    "Rao, Bharata Bhasker" <bharata@amd.com>, SeongJae Park <sj@kernel.org>, 
    Wei Xu <weixugc@google.com>, Xuezheng Chu <xuezhengchu@huawei.com>, 
    Yiannis Nikolakopoulos <yiannis@zptcorp.com>, Zi Yan <ziy@nvidia.com>
cc: linux-mm@kvack.org
Subject: [Linux Memory Hotness and Promotion] Notes from December 17, 2026
Message-ID: <e03c6829-6d33-4cde-4ad0-4dc4d1553b2e@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E648FA0020
X-Stat-Signature: ad4a7rce9exifq3h4ikis6k51abyym8u
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797548827-380757
X-HE-Meta: U2FsdGVkX1+jVnOKHz19F3QGjwnbG0O9F+38DHswulIlkMpU3kjt4Gc5ffHsLbXZaUQenP4AGURSdsSR0ImVLWxQ6sGUy+tSPilBGW+np8Yf6WIqKlFSOj8PHPgE7lTQCGg97uAw/l/k82tj0d5SImBlCWiPcoTcOWAJ3VVR/hZAsLmbbH8yhpBfJ4n+dariinP0n91dWZGT8bjcpWQzEJhhxi1czf1/17nqIrD12LAyk3p6l0l0x92Mikg1pOpJ1osMR+/PQ+feukGP5I46DneJGahFfwwCu8dOyAWXTJpFyf1uYczt1wA8puD9ID2sIBuRE1BNjO92zyoW7sKkjWVDBgWU7pBVkCswqx28vtfakmHj3UEIusdG0/7MqVFvWZY1Y9VABlupiTIgaYhSBzTLUGoz4tR1k81KPql1KtfbYqEjBUGFPjGgqbQRSFYACUh//aToa67oKKQ9ZYjatYqn+tZ4P3qhS/f64U+VP+6lgvj8Y9J6EEA1Xf8noscsyqa1u5a467ev4r3hv2k5Z87XUcH5EZ4lWMwe+2lUuRRv7zBRgb/Wu6ucMwRD3N1X2sv495z8tjmI6J3ij3lPXLCjhpcaXTtB1vqwAno1qZlAespsV2npw71Db7GzJy+C83T2utQ2jcC3S9tln+dcGNQ6hpX0mpZjZFoHXmUeWSNEP93ZgZAb3RPQw9NRlZ9jbKX/uV+ksqSlIv5pdrgNYHKcyMRDqRj5s4+yT2M32CKclzi5DoWqs3tuyHoKATXDe9YlYE85/M8JJrGire9DZ1KY5Agf5AwlBiTz3imfHFfXIDUc+biHVYlVw6mfpWFYH/RtwI54Py1J1Q6SUQd3NdrxA4V5SlIKGRJW9gYYV4GnxHSlvn4M4osxmv5T1dlchSYeoJqmDKq0FFxvfVJrTGTluW6LHk8FBzl9xfRzFl32q4ioRwM8YvopGN8AEjzy7xvRic2z2IjRNABouPG
 gDqy8JIb
 Un/OFJYg/axMhoGtxbGNnRIYwl+MA0n05clI52X1nTvokQlNGdUksYXHFPCCuqC8qEGrVXjnusOS5vcz1TZjtTI1idYU0s/zW70tMoW57LjoksS3Xg0t/Td0ay5ymbY3PtJ8pAEUfmkj0nsd906+mnU7QjnH7hdwr5tuviPMnsmG6DLsW8JG93LDSaXy4Ty6U3xRQz5gZ6G7kOz4k8rMRsdWLHF2Tb6sIXc9Y8vDd7IHK6RiAB1CkiGa2257zlMyougIt0EhjAY3SRMdkv3cJgzklVYtcRJVU1Nve8C88SeSTu0aTPjm9gW+zyukny/8fQdLohjXMUdpFGdpXTHXCujwO02RLwlTGo1e2iI3OjMPtM8+jOrEnwrNrxFog8mbTadExwjwhAi8geLZUpmTaI6I+XpGAQzhvgHu6yl/vQ1f0FHxPFoTrDoNat/pZ4txtK8eFelW1xFc/rwMVRF9ZloDh2RlzqGIOKouoToKdmyq8H80/VSyfQWtjlseKMOIkm8AzmNGwaU4ws1Vd6VaJINN8bCePamQNaUzLGDaUWLs2900cu4ULlhxICqbgDmJsICT+XKaVqJzToUyCcE6rPEUj7VLDsigr9jkRXFJqiIbh7WoiIahrv+7QW3Mos+Wx5+5/q0c0xFvL9vE9PwlUYL+c7w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everybody,

Here are the notes from the last Linux Memory Hotness and Promotion call
that happened on Thursday, December 17.  Thanks to everybody who was 
involved!

These notes are intended to bring people up to speed who could not attend 
the call as well as keep the conversation going in between meetings.

----->o-----
Bharata updated offline that he posted the v0 async migration patch set 
last week, addressed review comments from Shashiko, and plans to release 
v1 with additional benchmark numbers in early January.  Gregory noted that 
early numbers in that patch series make it look very compelling.

I asked about workload testing for the v1.  Davidlohr stated they used 
sysbench, xfsbench, and database workloads for testing, emphasizing that 
high-level benchmarks trying to use maximum memory are ideal.  He also 
suggested database workloads.

----->o-----
Gregory questioned whether CPU cycles for async migration should be 
charged to root or individual jobs, while I noted that a system-wide 
approach similar to kswapd is worth considering.  Frank stated that 
charging to the system avoids high complexity, noting their own daemons 
charge to the system container.

Gregory argued that charging root acts as a counterbalance to kswapd, but 
raised concerns about fairness and preventing a large workload from 
starving smaller VMs.  Joshua suggested charging root while letting 
kpromoted handle throttling and fairness, though Wei and Jonathan 
emphasized that second-layer bandwidth is a more precious resource than 
CPU time.

Gregory proposed making folio registration failable to fall back to 
synchronous promotion and enforce per-cgroup limits during bandwidth 
contention.  I concluded that the group should initially charge 
kpromoted's container and address more complex solutions later.

----->o-----
Davidlohr shared a link to their CHMU branch prototype utilizing perf 
auxiliary buffers and DAMON frontends.  Frank raised concerns about 
hardware reporting false hits and high churn during prefetching, where 
copying a page causes prefetched subsequent pages to be incorrectly marked 
as hot.  Davidlohr and Jonathan noted that hardware lacks visibility to 
filter prefetches natively, requiring potential post-processing software 
solutions.  Despite these challenges, Davidlohr reported solid numbers 
without observing migration ping-ponging.

----->o-----
Gregory provided an update on a coordination meeting for private nodes and 
noted a newly posted series addressing compressed RAM extensions with 
writable region dynamicity.  He stated that the private nodes series is 
facing review hurdles and is unlikely to make the 7.5 release, targeting 
7.6 instead.  Jonathan suggested possibly splitting cleanups and logical 
renames into smaller initial patches to ease the review process for David 
Hildenbrand and other reviewers.  I committed to following up internally 
to assign a dedicated reviewer for the private nodes series.

----->o-----
Joshua discussed a recent patch set skipping migration during memory 
control group limit reclaim when DRAM is free, prompting a broader 
community discussion on cross-tier LRU management.  Joshua and I agreed on 
the need to prioritize memory reclamation over migration, while I offered 
to share Google's real-world policy experiences.  Joshua also mentioned 
Zi's suggestion of a weighted charging mechanism where DRAM and CXL incur 
different proportions of charges, which Gregory viewed as an interesting 
thought experiment.

----->o-----
NOTE!!  The next meeting will be canceled in favor of New Year's Eve.
We'll meet again starting in 2027, happy new year!

Next meeting will be on Thursday, January 14 at 8:30am PST (UTC-8),
everybody is welcome: https://meet.google.com/jak-ytdx-hnm

Topics for the next meeting:

 - discuss current status of CHMU driver and its integration with DAMON
   or any other generic backend as needed
 - update on Bharata's asynchronous promotion mechanism now at v1 and
   benchmarking results
   + discuss CPU charging for kpromoted and whether we want to do
     something different than charging to the thread's container
 - update on private node support and CRAM
 - discuss userspace approaches for handling memory tiering fairness
   proposed by Joshua
   + discuss adding source node and swap parameters to memory.reclaim
   + do we need a different tiering interface?
 - update on combined patch series for supporting non-temporal stores in
   migrate_pages() with memory error handling (series from Yiannis +
   Huan)
 - discuss Shivank's series for enlightening migrate_pages() for hardware
   assists and competition between the kernel and user use cases
 - update on Bharata's support for sources of page hotness and hardware
   support
 - Teja's update on SDXI page migration based on AMD patches and hardware
   issues being encountered that do not result in page migration
 - update on tier-aware memcg limits status and production testing based
   on the latest major overhaul

Please let me know if you'd like to propose additional topics for
discussion, thank you!


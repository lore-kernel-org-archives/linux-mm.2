Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 494D1606A68F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=j+Jlpgd4
Received: by kanga.kvack.org (Postfix)
	id 265B06B05B4; Wed, 30 Dec 2026 10:16:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F0566B05B5; Wed, 30 Dec 2026 10:16:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B95D6B05B6; Wed, 30 Dec 2026 10:16:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CC2406B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:16:28 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2851F80C08
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:16:28 +0000 (UTC)
X-FDA: 85601000856.28.2A76757
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf26.hostedemail.com (Postfix) with ESMTP id 87CFF14000D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:16:26 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=asu.edu header.s=google header.b=j+Jlpgd4;
	spf=pass (imf26.hostedemail.com: domain of rahul.priolkar@asu.edu designates 74.125.82.173 as permitted sender) smtp.mailfrom=rahul.priolkar@asu.edu;
	dmarc=pass (policy=none) header.from=asu.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798643786;
	b=vUZJgPtPwtNXM90ock4VQu0liOglYZwQFNhDMblM0zfg9ds1rJMrhjEEMB/3AbbFFN9IcN
	E2SX4U4HtNK8QMGCSlfr6FnudT+QPAsk6+gr1WTKiXL9CTEZrCcD1gbXkaImtj7eMtQ1IO
	N69Y4E87c/sOyaGISj33Ar62whzfjDg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798643786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=pICGcCMfhxshjTsrDlOn1bi4Qz2P27h7GJj9QJ+N0gQ=;
	b=W5wOD0rYFneq0XmtHyrwoWHHdZpIaXpwNvJZq5zIyYlUR1/0owR4eXs5Z/muvsDL3eAFAZ
	nbRw0gTk5wLV2Z6ajqtxiXqg/vQlcuAgtala4lPxTs1vPA8UzlFV7aw1qOyanTQ+5w6P6/
	RlXXmSvIFD3GWdfLLPs8O61qdLIhLEQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=asu.edu header.s=google header.b=j+Jlpgd4;
	spf=pass (imf26.hostedemail.com: domain of rahul.priolkar@asu.edu designates 74.125.82.173 as permitted sender) smtp.mailfrom=rahul.priolkar@asu.edu;
	dmarc=pass (policy=none) header.from=asu.edu
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a9e34b244so603721eec.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798643785; x=1799248585; darn=kvack.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pICGcCMfhxshjTsrDlOn1bi4Qz2P27h7GJj9QJ+N0gQ=;
        b=j+Jlpgd44R0rgkF1Fqx8wPduP08IfN6hpocpTuaC2oxjPSFRwT7OUjpL9LhPTp+fj5
         7DczCN2Az0wXHXo3n/RNZLyrscYsqAAMm6SHHcHH6CKPAU1IM4ZtiJuqFJnsyCxIXRcp
         s4tVz1/JEo5zZ4H98RbAIct/OfTcN+YOhxmbBhaAMhQFS5XkBYfTS7YpJjwC991eyV9y
         tk7sMWc3ACLI5W2JGwgQqG4c2X97xuJKpd/dQBAvfeqbSq1Tv4tf5jeulLvzq/PTQPhi
         cfLTMjLclWf/AdSKbJP3t5SQoQE+tO2NmJaw0eRge+Old4i7DjskcQ0jKk2y6jtW7Vgh
         vuYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643785; x=1799248585;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pICGcCMfhxshjTsrDlOn1bi4Qz2P27h7GJj9QJ+N0gQ=;
        b=Y68BrcISE+xoWyg8egLSLfUCZ5gVODTPMGTpQdKtxA9+vNqR5WEgyMxtYwN/BpwMdl
         Vr/oUPg9nuRcsxIRQOzmqDlJDM2P6y0soIpxLFdGQ0nw0sQ+wTf8PFUV9WEW6bhBD2z6
         /GhKkIyFZgLqCgMBOjdKUU/X6C+i6YJ+YbCYJSLyyMjPFcvv5oKYxE+s/l8/dTllMshe
         BovBl4wEX68kN/QD8TACIOPj8otml7OgL/UGX3m/d0RqbwApjbZ0DwLG6LQK2bs+iJ0i
         4aCyYVi1MLIEW71svKY/BJwpMcfu3blJimBgYR1AdjO3FDeMvlrXfcOO1Exl3sYZGxua
         I/Aw==
X-Gm-Message-State: AB4q+uEqP3aiPXQYFPX4K/cIawXrNyHJbXjSoAZc9RtFDrtb+GN0oVDd
	EuBrvoa7EZXAt/p5AJloyd1pdB3VSPEVIOTOfDiCilSObnbTqDDRu8POCsI2Y1E1Ew==
X-Gm-Gg: AZFdTZdVoi2DG/+HKqKa5JkVhbZrH2DJ8fhBv66N++aunxQqw7m/CzF3abMcGGe5rvs
	gpBUCLU6GxRhZKPtGBFFQohekUigS/trtWWXxCefYIFdXzQFbFW1/fucHPcN0DkMgUg9c+Vbjkl
	ueS6BZ6Yi7UXWMGoqXPCKC9rD0S2aB9BYBNBVn8SKHd+5rDY1a2daYE7oofbFgW1Ia7K81W1wU/
	wlXCTOz3as8AbnVXI9W9ux3USVkbDRWbpYsENBefVQ4YzDlsuyXolZyT2HUVphPAFwtXp9qN1Iz
	DpncveKdLHfw6mCroDigTkiS0Sdes+3AKolCJqvyqS/AsGhRrPuo/Kx/uwdrv8xRWEsiC3+pO13
	vu9CAkpcMK7mu+sp7gZ/YNgWplOT7mX+OPhrJR8WAdEGOI9+ony4Sfoe0cXt7m+Rn72sjH675Hn
	Ga9Np6ZSGP1AcWRVNrZ76b2+r59Qc0rizFLe1UnSc49TzEK6dDzaFLgORj5h1jvTmhoKKY92QZO
	zgbrbiIWuJxfFKmQOEzmKSwarmaecTCi46TE/TQeH5AjlPXSgMONy+Y6T19vLSaF5vfaCXF9B7w
	CtofzaY1o02t2mye+7sxMBtvsc2IkYg=
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38b277ec1d9mr48054790eec.1.1798643785224;
        Wed, 30 Dec 2026 07:16:25 -0800 (PST)
Received: from 22-vm-overcommit-sysctls.eml ([2607:fb91:4185:7cd1:5f20:2b64:a0bc:3a59])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm69612058eec.25.2026.12.30.07.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:16:24 -0800 (PST)
Message-ID: <6b352048.e81e5506.3d33.b9d3@mx.google.com>
Date: Wed, 30 Dec 2026 07:16:24 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "David Hildenbrand" <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>,
 "Mike Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>,
 "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
Subject: [BUG] mm/util: overcommit updates can invalidate the limit or strict accounting
X-Stat-Signature: 5bwg89hrx8i8atfbptrqcapcjgupjfoe
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 87CFF14000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1798643786-273015
X-HE-Meta: U2FsdGVkX19JghfGesWLZsjRrYTGscKFhZD8xkQwafOU6ewrKOQD5YQNWwY580i2CZ/NKlc3QMnthEmorh04HsM3zws9DSZ0EVmP4s8gBzAMHj9sBtKJnLe/5EAh18VkA2mx9TRzZKJm/yzrh/n0u8P1N/d4bwU5nI2JJcYRpMpUKWb4gxAhbL4aQ98/JCTVZ+ur8uI0aI1T/SV+n8226ntFMWo8wYHv7ED+aY8v2P8VBz+pbLa3/rRCtP1QUoJiwi50Yrr1wIkPjdtRQFqGPSGoGa69+RRS1OUbN6ujj9aGHtFhqbOnJkFL42gwlstuYuP0m9h/2cSTl9JbNuwQejVIZtrFPTtlOxwpVVyHzTXTW30o8Ko2S9MyC2cWgbrCV0U9YNpMCfafaNiGfSJnukAWwOa8NZjDLAml3oGTW2wyJZ0RE1ilmTQVpoUooprEULUD8JoZoTfC2NrUBVboVXm8rF/Ewdxw5qxY01EIyVNpCB+5AszeDai5Q5uIqd63iK1Z4m85lSrE+lK4cOnyJH7kuwETWrXiujpJfc832tOjM0cignk52TuLGjNe+JGGQH7CVsnLtW6N9r/kNriVv+5hQIXd5WVxmEm1j03MKS/mwNAIuJWNR8g5IrVFuKe45zKt30IBdyOqCpKcnd41jpxzxVULJKFkOSJASMbXSfYcqd8wD+CClumCLLs11sf81txmADRlm17v4tqokC1UUczQDLr3NGI4Cy4FDXL85NxbEosXOdgK8OOvf9Pparu8oECSjydjc3JAxfjyAXozLfVa9XF2h4iELpSN9lnsBsusyTlnDxLeRsz/28KFFvQBAVC17mX4hssFMh46/M/XNc33MN0kFsmkr6wrzO97jz1CDCfefMZB6riHVxaPcWy1SjkFzfUOxc7rCBxzK7TXLrgcTrvzioNeqWVlC7duvUWS3zV6A8XK+A+fOD5VJnO1/dFWF14iP0TU/kMD5os
 ymEz0E1X
 1lMHIpjy8MwgRW1H+0klBvLXQXujVcdEBbEO6QTgmVedyO6gbjjzXk4GZ7mbkNc5pjI8/fFAaDDf9TnSvVRyE9sVw0+RpZikwU9HoCkc+zXx0BGxFIxDyO4Y3g0B6CS2GnLedqRyE3B2zSudcLAXg05sQB3j6lUMA83v1dfEz+6MmsdMyoBxedgXUucHGHWsV837N2ChmNZKNZ1joMQO6wEqU7ym3gqueVyiWeNVLWb3SYtd7UDfz1HERNQtcl2AJzp/GgF4WmDeO7h78Ex3BCMxzpE350rEGQzZ96IgA6Aqep/lPCYHDMdJ11ME2mR+l/pFvGqhAZRmg4Z6CXdEi703bx+EmNAqRs84tP1jUew2Gq1AwCROWVbuJJCW+kf6zrnOnY7PZzt931g1KV0uFKQis6uQGLzu7zgvm1T5HGwktE2J6zI5qwgr5iK523C1CGcjDJLfaF4m6QmWy47WhOtBvejT8/ldIfOsE6Sz3OrMT2xV9xQqQbu/F3CDsbmWxe8pHKmsOeD96A9VqbUGsbjQjGM3NCXomv7fhb924kjZ/qkSjxqmEJy0AYiEJej7vr6G5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hello,

We have identified two races in the VM overcommit settings. Concurrent
writes to vm.overcommit_kbytes and vm.overcommit_ratio can leave both at
zero, and concurrent vm.overcommit_memory updates can leave Committed_AS
above CommitLimit in strict accounting.

Each overcommit handler stores its own value and then zeroes
the companion, with no lock. If the two writes overlap, each
handler can zero the value the other has just stored, leaving
both at zero although both requested nonzero limits. Separately,
overcommit_policy_handler() sets vm_committed_as_batch before
storing the policy, so concurrent '2' and '0' writes can leave
strict policy with the loose batch.

  T1: write overcommit_ratio       T2: write overcommit_kbytes
    |                                   |
    |-- overcommit_ratio_handler()      |
    |   sysctl_overcommit_ratio = R     |
    |                                   |
    |                                   |-- overcommit_kbytes_handler()
    |                                   |   sysctl_overcommit_kbytes = K
    |                                   |
    |-- sysctl_overcommit_kbytes = 0    |
    |                                   |
    |                                   |-- sysctl_overcommit_ratio = 0

Both limits are left at zero.

We reproduced the issue on v7.4 (87b69755cfd3) using x86_64 KVM guests.
On v7.4, both limits were zero in 1,791 of 20,000 trials, the derived limit
was zero in 10,539 trials, and 120,440 of 436,026 mmap calls returned
ENOMEM unexpectedly. In the policy test, Committed_AS exceeded CommitLimit
in 1,484 of 1,991 rounds that ended in strict mode. Neither problem occurred
with the writes serialized.

[   15.999168][ T5063] BUG: KCSAN: data-race in do_proc_ulong_conv / overcommit_ratio_handler
[   15.999177][ T5063] 
[   15.999180][ T5063] write (marked) to 0xffffffff8b69dec0 of 8 bytes by task 5062 on cpu 0:
[   15.999184][ T5063]  do_proc_ulong_conv+0x124/0x160
[   15.999192][ T5063]  proc_vec+0x502/0xc00
[   15.999198][ T5063]  proc_doulongvec_minmax+0x47/0x70
[   15.999205][ T5063]  overcommit_kbytes_handler+0x3c/0xa0
[   15.999211][ T5063]  proc_sys_call_handler+0x34f/0x580
[   15.999217][ T5063]  proc_sys_write+0x2c/0x40
[   15.999222][ T5063]  vfs_write+0x775/0x800
[   15.999229][ T5063]  ksys_write+0xe9/0x1b0
[   15.999235][ T5063]  __x64_sys_write+0x4a/0x60
[   15.999241][ T5063]  x64_sys_call+0x1565/0x2660
[   15.999247][ T5063]  do_syscall_64+0x171/0x590
[   15.999254][ T5063]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   15.999259][ T5063] 
[   15.999261][ T5063] write to 0xffffffff8b69dec0 of 8 bytes by task 5063 on cpu 1:
[   15.999265][ T5063]  overcommit_ratio_handler+0x78/0xa0
[   15.999271][ T5063]  proc_sys_call_handler+0x34f/0x580
[   15.999277][ T5063]  proc_sys_write+0x2c/0x40
[   15.999282][ T5063]  vfs_write+0x775/0x800
[   15.999288][ T5063]  ksys_write+0xe9/0x1b0
[   15.999294][ T5063]  __x64_sys_write+0x4a/0x60
[   15.999300][ T5063]  x64_sys_call+0x1565/0x2660
[   15.999306][ T5063]  do_syscall_64+0x171/0x590
[   15.999312][ T5063]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   15.999317][ T5063] 
[   15.999318][ T5063] value changed: 0x0000000000000000 -> 0x000000000019fb81
[   15.999322][ T5063] 
[   15.999323][ T5063] Reported by Kernel Concurrency Sanitizer on:
[   15.999327][ T5063] CPU: 1 UID: 0 PID: 5063 Comm: sysctl-pair Not tainted 7.4.0 #1 PREEMPT(full) 
[   15.999334][ T5063] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm these findings in overcommit accounting?

Thank you,
Rahul Priolkar


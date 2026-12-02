Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08294606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xw82fysM
Received: by kanga.kvack.org (Postfix)
	id 156386B063F; Wed,  2 Dec 2026 15:35:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E06F6B0642; Wed,  2 Dec 2026 15:35:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F119B6B0643; Wed,  2 Dec 2026 15:35:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C68806B063F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:35:52 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B0590120448
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:35:51 +0000 (UTC)
X-FDA: 85500199302.16.3AA7B3E
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	by imf11.hostedemail.com (Postfix) with ESMTP id 05F6440004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:35:49 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xw82fysM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of kanishkasolanki456s@gmail.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=kanishkasolanki456s@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796243750;
	b=vMAlke9rKJfCA16wyfQ5zW09brGCcw79uWj1iQ2rAdQ+rDpazgUPp/ctRTctBCbit83RkS
	1CIpp3izqEF5/tck/2iYsQgkucXlr/hwRHny1FSEhfOy0tWm+VAxDsfkfXiSLY/lsrJMrW
	cdD4m/gbtXAgQMY1o0JMzxK8OZbCCxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796243750;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=2+gJi9y4/VwlB9S5wuhYp2dqE++E5fnq2iH1XJoWj3E=;
	b=Sk4sUdE3RB9CEL3TD1opgKdzq5lJfmYElt7n8bLfhuCZ7VI0WyDlp32jTq07oUGX8QDh44
	6Sut/mnPMAt0ULNGTdBBZxR3MiB9aS8BR1FLeA0T7g8Qn5rHZ8tLS/QrsPCS/rbbmj5Ua6
	20RWEqFw4apolk/NkJGEOgvBnaz7D2I=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xw82fysM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of kanishkasolanki456s@gmail.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=kanishkasolanki456s@gmail.com
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so141861a91.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 12:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243749; x=1796848549; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2+gJi9y4/VwlB9S5wuhYp2dqE++E5fnq2iH1XJoWj3E=;
        b=xw82fysMolwAryRaGCzGsWgiu0mpxn/KSrPWILqXe150U964ZR+TZIxUEpvi2vlcHa
         In+D/ujJn9ZxLIClUkwGPkn7X0AW3t34tSmz+2ae1u/gvkHsqvWeOYo9eEQXTJ3kxctn
         dI6kP5/6AvCwp7ZTIet2Ar9xfUuOuM43MYwCGSPNS13YuJ8fv8OnpwSMmifZcvZLG/ca
         Wk8UYG0meV16kxAc2E9euUJHoD65yV8qNt63NYSKwPY0iG1nAglxlABmMkqfOWQD7o3o
         tRA+rHCax59EtI2XX3i0DfYGku+04zD9Btegzfo4/1T5NMG2inzGBZEYSmKz4FUxxx+S
         oXNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243749; x=1796848549;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2+gJi9y4/VwlB9S5wuhYp2dqE++E5fnq2iH1XJoWj3E=;
        b=Bo1dW8egHo00hwtUHD16pOkAfZOIXJUgB20jpv/xXIZPPylT9yUv1wJvGzBKCwXm+N
         ub64IWQY5I5Rtz3m9W8N9iWAB2eYVV/h2U2jsn/g0x99BuR2JVavbv1SqEBIaNUaFSdc
         qJor2tQr4O9NwO9IxyBm3a8HwnT0JCh9oXDtxt4SIgUvcVyAjRq9w7EXiNwUL0yO+pw0
         1AzYAfTJIc6My+b+IBP7GA2WQ3r41XerK6ErGcv0CJLVcjIAbzZWxMYDkTFQ3sMQHJqq
         LtQ9y8BRWPdANrTCnEYxHhBHvo9Oso6SkK3FBTLOyoW5Djw/JNoyRNUeb2TbmS3M7XTf
         Ktpg==
X-Gm-Message-State: APuU4Z9f2lrmMUrL7pSDIAqZrfp1KLpdEZXPMeNWFTmDfszF/9GSEpnn
	WiWxvn4Lg77bCHU65Qbi291QaTmIj6GuOvsFmRkdANJ8XAH69ptlk2xQegbaJWPT
X-Gm-Gg: AZFdTZe7r2ccVZAAc+W3tti6AtL8cHr3hKeAu3m6ik3JBf0qCS3VCLyCpfvczQrqFdn
	Zq49DnTzzBUU2U7JWPIFdhEhwgGLkbe5heFsFJ5tz2Zw44bkn2HLHBOqSkLZY8igGTGPYY9hza+
	9WYdKb2d5/3jc2180uU2CGuIU8NxufV4+bVWHlvNYB+rkcO/Gq/0WlaL9cAnCpLXxogFvtDiGkd
	SuOM/UJm7YIlMt4wnuBPKHUSORKVJBEjCGc1cH9TqTZY80QQfFNG9kn/RbQ5Yq77rhY4GHyZzKq
	q1qbpi9KuPkrV6bT8TR7bzOyYl0N1xFpvq6zY1g/+yzUKV/qfuhxt/IaQUOLfyKfZHITJjEq2a+
	PLMl7fJn363Upo5MCvPn54GMkB3tcjyTLMKFvdQvMdH+Mw/6yNP2UWFDFFsy8wXrggiA8cZB6oV
	iNFcCORZ20OfbpJJwygLkn+J+ozbbDI36VToqCziPIZND2ljkIY0e/0WYoCgxZpf5LsYIyD/H0G
	4iCwxxeOx1h/vFk00kqE5YLwjSGtXCYzWIq/BO0lxCb3iiPPBYjbQB1xO46dm4lt3mQnQYmvuDG
	2QCbSNXOlNJ3WgmFdumyj4esN8Wr1Ub9N8QTPKZKR9sPORiQzykI+cmbcun4vSLmyuRKXTjLC7t
	DpvD5kTkQWrT57W5wVvhSl1xf9nyi
X-Received: by 2002:a17:90b:39af:b0:3b0:a757:e370 with SMTP id 98e67ed59e1d1-3b41c982510mr27241627a91.42.1796243748691;
        Wed, 02 Dec 2026 12:35:48 -0800 (PST)
Received: from kanishka-Inspiron-15-3530.kiet.edu ([59.145.191.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm693748a91.6.2026.12.02.12.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:35:47 -0800 (PST)
From: Kanishka Solanki <kanishkasolanki456s@gmail.com>
To: linux-mm@kvack.org
Cc: Kanishka <kanishkasolanki456s@gmail.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>
Subject: [RFC] mm/page_owner: move save_stack() entries array to per-CPU storage
Date: Thu,  3 Dec 2026 02:01:51 +0530
Message-ID: <20261202203158.326966-1-kanishkasolanki456s@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: aczhxsgzmxugh853jstnrbexu5eqehwe
X-Rspamd-Queue-Id: 05F6440004
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796243749-917471
X-HE-Meta: U2FsdGVkX1+aKCjlGz+Q1P0ZUQjn6Hf0XpnYQwPYh3jHezDdhmaHWN0gWVzDUq+DU+Jmfeve8/VIz4upeQ68yFVmNQRxZgnLz7lCuryEJPqQgOKxtaiPaZ8jM94VEShLBr8mHNofz6Y8uymc2yjvErwTwYpr5B5eQmbpS7TksexX3n3rngQ7xptUrKVIub80tk+GgT7NgK7jverx/EUESmDP6DU+3R7BCyPqOb+WGeCsy26pgj6iU0oSWd5J3nH71PAfB/REvKq23dTe5S+rWy/6PzSpdpQeT5SgJJDYRhTeqw36Xox7TIFa3kz8qy58KSY//pRz0/dHuJY+nFS/TOoRQpEU6Xeijbn41hcjoZB23f4pR2TDdhQ6mRnQ1KDbQ9qlWJDbzyQGQI1c64Ybnve3gqJLJOh0/dS34Or0vHW74csCa71oMpLGknl56Y+vOtbveHNiOjPTjkf8nLtlZdFO7u1On+WmftgaNAJOc0ZXgc+9c5cwI0+N64YtPX24YSFfVtvU3I66WmRnhlwqpSLnkQJvjFht+PQqnpRJQWUdea7veZBqLJc66KLraub+jDlNdFiQXydhB7lym18Z23Bz20JMPfvTtpNvShuTHzCUIrQBMC0zixEr/yQ7B53AktWX7ZUS15YodfyDcU31NiWkbfmpGgNj78RD0OQFOUEtAkOJH7gz5jYhKv6mOEwyEWXVwiR4wbaQkkq/nbQ0waWl6saJ7h4dJNYoymV0lBagzH4SnQ1Sbc/iqHsHXh7PTMDSAqOLT3z3Nry5xKIPIFWUzqkhux8Rkrq0Ul+J70P08fT5cbgWCP2mfL8At4FSBQyFfL71SgKH1B5YhC4uPUADcZGzsfhf+CAf/p+jVCtzs5vtBRbBHOq3TAlZhRDpPQjYF1eeW5MI4cXHQvw02hTWmBlxkOBDn0GLqwfujalXSyvnEH3gCsUpCudT8iGikXoPKCzRga4HOEVmLi+
 Xqa+ksdk
 Fd98z1NAC7v+vQ4OdlE9Ifsn6FUY9aF83oDvGmMBWqn3lLBRMMCryvxgzqAINu/mqEnQGoy+9WUc0ZtUo27F+E5z8qNdJsvUx4d0ketPBhLma3Yp03uhtsyy4Tvbpj9+MFYqSTwbK49w6rc8/XZu4KAfP1LfZxuESrgpApNowGOcI2p145z9O9yia+QWzLChjxk3Ac3wO1yP2gfpijXC79/ndlaBaWcVQmcY7+gi6QEnOdIfeeocjNUYXnTkCHrh2KlovCBO+ZhHye9B/OdNY/TqyJOalOeejh8ibd48mcGmZbBf2HKRPF4v+SOuaZ4PKVt1Vmw0CpNqDJ/CJntn+ymhLCVcH7niWalwXfL36v1OL/Ud7HQ9GCl2V822V0j/BDoVcHNi6cVFxAaoa6EqK9a8cLxKF/g3JfUgmwZm9U+onchKotOcy1mSN2EhpoyBDRQPoVuYmiXjUG7hQMLPtxBTvWeex7DOLp8t4/Fj4J1Vd7HRmwUdRUkICPaOGnVwwvJ6tjiWS06n1R5nZNDXY3dTIxGsWxW6atDOEltQdFjn8QAqmOagu6Q8sRnzwhr7LYC8wbVsGTcrFVOZYNy/6cpcVobZ2Xxb3uev/VikCObdxTRtnYLK88gMBEm9NMLrnFc7bstfV1+q+hEU2SK/p8g5aDT8bugjsZ7xSSaIUtqlgt+8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kanishka <kanishkasolanki456s@gmail.com>

Hi,

I came across the following TODO in mm/page_owner.c:

  /*
   * TODO: teach PAGE_OWNER_STACK_DEPTH (__dump_page_owner and save_stack)
   * to use off stack temporal storage
   */

I would like to work on a patch to move this temporary array in
save_stack() to per-CPU storage to reduce stack usage in deep allocation
paths. I saw a similar pattern in kernel/trace/trace.c (ftrace_stacks),
which uses per-CPU stack trace buffers.

Before writing the patch, I wanted to check:
1. Is this cleanup still desired?
2. If so, is per-CPU storage the direction you'd prefer, and how would
   you want nested calls on the same CPU handled (e.g. an interrupt
   arriving mid-trace)?

Thanks,
Kanishka


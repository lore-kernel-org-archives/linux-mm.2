Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1710D606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Thj1u/RM
Received: by kanga.kvack.org (Postfix)
	id 0C4C76B00EF; Wed,  2 Dec 2026 20:19:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0756D6B05B1; Wed,  2 Dec 2026 20:19:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA8366B05B2; Wed,  2 Dec 2026 20:19:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C21116B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:19:41 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 63DE4120564
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:19:41 +0000 (UTC)
X-FDA: 85500914562.01.FBBB799
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9849080004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:19:39 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Thj1u/RM";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260779;
	b=Ov7ptxEgz/vF+wDg22lwobCDd65r6qzgp3y+qgOJWURgA5lCdAUjBWyPRmEsxE2TP+0H97
	rwq/Brhl4ltOctQp0Rsl5+X5eCBqIXNbd3cEhCrNQ100Y18R9/NNyLfIricZscDDrP1Roy
	iFcqZ9b8G/seDv6AXikau5e8xBQ11dE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260779;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
	b=apO7zWc+rYFmtgKf3K2+LRN5n6yfLfinhHqpTX1rg9cvhaadZmsfkUb5VQ+D8NYSFgoDve
	p5KFHM03TEniDfn/5MZOsMm41VQNwfmBLFAQki6H1Fuc/zUFVsK7YBm9hQ0wPuYVKRYkxz
	ERYoJFgfX95ELt7VV+LPJT9L6MAIt/k=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Thj1u/RM";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0414c1062so82904885ad.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260778; x=1796865578; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
        b=Thj1u/RMaSj6m/TzmlLuvsCPaaCgNdT5+07CFBSHTcvaNXd2crHlo0Pjb5sDCD3Y0w
         pshxzaKA/ILAJl931vga+zL/uOj+VaL8NxZZuiOhOVDaTTxvlgHPkbK+DMRPkPovbTpV
         PKxY2eaoGnvjO2DS/jAJZijZpr6gWle0YFxrKRs0/Zf0RWDdFKIWHTzwobBEL4XfOV71
         64R0RvxLihDk5Qu3MiY77t3MhbiLbv60NRsMeF1gEgeiJVdqNWVYQPJzNQU3nAgnegvr
         pddFobfzf1JZLRHgHaGaUOE6I6cnNE1GW3xg08rhsvt5L+Og7rsm6+WcHX8p2ga3tFKZ
         YtEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260778; x=1796865578;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
        b=h9Bjha2S8Z0VmFjmGeFZK7cvEX8vov3yyWgYOrhgWtZ6wdj2NcdcgkjQXDTzQ2R3SB
         Hob0Kx4KJkuCBqHiRBcWu4T/MXRJsA93owblqTDqzvukA/rrsc/x9zZsK2n0VP4IUDTl
         134S5yylP49cUE80hhB1fYOmqfsGWztTAq2pSP5+MfE5N4xq+hBW1+PcyE6Fqc3Bx1cq
         cE5UQMK2KYUglnwachaXIzF0UGxs/hiJPvFe6SmLLWLj2wHaZ3eGr2JR0RFkUx7g+f+k
         CI5vtc2I0nq837A7/3yUNnyq79urkcl7Jvq20y4TLgUgpKE2QTz4Yl++xc91uGENMY6v
         k64Q==
X-Forwarded-Encrypted: i=1; AL+hErEVEqaSOyPmhbHoxjgD7c93KtcXdT9V5HuIjsP7H4tZSjnRjtVfhH1FTBxPuBhkaMfKjX87HxHwHw==@kvack.org
X-Gm-Message-State: APuU4Z90j2e8g4CehQ3/Dhg7rdaR03+kGlT/ZDDs6Xd2wLDA6zwuELNT
	P9GMXNcfyGtZz6VlajIUPn6JKFkwNU9UZlfZ3pLOt79KDKcLDf8YTYLr
X-Gm-Gg: AZFdTZdx+0aYXJxHYBLhV6KTtK7i7nZ62B3ZYdCQxK8/PrZbZJzstbAoK+HfO9xz+fG
	ybUz2ELz536ALy7UPzg2Zp/DAWKtOQkQEOUjlagW6Rg4AtwMD07xAMUjTUInT8tSySZRPa80F46
	UliKYUMCkLDxQHJM+W4xy3COuYwwVOeKriGtFnujOJW7TiCjlwAB3Eu68K+gG1+JCUxt4LEivvA
	MEqQXX+RTuy05qzAIgVCXzZwgyP1tJGY37DQtIV835s/hfhTDBXAvd0shyD96T/66uPTM6B/eDU
	jQWe/Yu5obQELJ/gByS2tFnEPYN49mxEbflUgt4EtvPW2RjS9pqIOdsMUDED+DSWESVcQAcsBa1
	NYlVYxWr6nadNy9//7TxWlP5gHNL84rl3hXW+22Ruqkg2pVmaTIcTjESG7zu1KnJa4JQFujsTWc
	Ss6bfkUwehjNW0+AFRZUOZDtyTL6uafZ0wJrXtIhB3zFEQnjRWYBf2v0Sbb8+qz3gWOfRnSvoJQ
	q1OWCJ6qYGqWH0n+Cedj0DaffITHM9ksnGMXiOoPqPhxm3i2E9pJttchjpJKTdNc+gVZb5mttfc
	edTUmFrox7OePwAxp9Hru8E3To+nb78LtHZ8XLzYNim1flAVvA/156Vai2guFOAn2VHr8t7hppe
	tnObU70XEadbuhJ3KDScSWi+UP3dcHlWJkw==
X-Received: by 2002:a17:90b:2651:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b5b5f35611mr2593183a91.16.1796260778186;
        Wed, 02 Dec 2026 17:19:38 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm1612144a91.7.2026.12.02.17.19.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:19:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:19:37 +0000
Message-Id: <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Michal Hocko"
 <mhocko@suse.com>, "Christian Brauner" <brauner@kernel.org>
Subject: Re: [PATCH bpf-next v4 12/17] mm, bpf: introduce
 bpf_oom_proactive_kill() for proactive OOM prevention
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261202210415.517651-13-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com> <20261202210415.517651-13-bgardon@google.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: mdzt935dfr753hgwy6menih5k9nztbdj
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9849080004
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796260779-465581
X-HE-Meta: U2FsdGVkX19fG2x0O6jb9Q0Hn+UjYa+2DIZfMaqn1rjhy3BgnUZnemOcz9LgxLaqFUbGbA1UYual0XQqodSxIhNI/3h/WKv08MgY8g14hz/M79ndl61G24kjTNZn9idEH3e9xakXOX3AtZ4CTVuDA+1GPUeTx7Se51OyR2MoGUz/SUbD4APWaLf6wLSxXs/QDDiBruP8zKPC5OAVejvLAsWyMo/EJEiak1zrcBNrPj998IN2u7b3R4quIWlFOy8Y5DG25c3NvXp8kMtsr36QzwJ1yG+4S320p/N5SQmdIQbRyjtz+NoPfb/LGF+yrx7gP6oGm3vrqZHqEM0ZRVBezptOJRqUG1SbMCKqKGBCOxLAJCAwA6byambLQV76J7lKNKc8KG2TuULxUJ85UGUGgPwcV7Ncm4A0lqW3LsNg78ZP3E9Pi8EVcr19sbalKymL+y9EFmC7/VVN+ZBd/nUSyXtrGOjlbo7IbSqB65vw2cp9asi9m7kSzZM+awq/OZNM/UW2Z5xxP0DEy4JSKsiJ/xwoAQFSJMrYaGUBiywtkAexTqkhxKw0vPh8ebUBI1Zs0/qXYM6n0YfVKYXTRPK1pskHR/DLBaGThe+uaMmFNMtAsHFsPFy3tlzYI6cLXa2gT2prty8b0K0Nky7gel8RaBm1Aq1Rxg8XU7CnyWIIWfWhao9uiTBFU/OyEvdzsT6qqpnli8uVBMZK6ueUpRGyNPi/tdrytCH0/b8FWHJ9qG0zCcQFJ8b+BP3pEUN7aTpBPAuvICnlemQac45NrVHnvODcGZk7SnDdAcseoS1z0nUASmo8zBxwUl7L23LEBWV4BSOuGnRi9T01nK17mNtPodzNEUHTDvZxlmvvnp0iBGvzQ7LqI35liPn+cI++ilLYnsy/SYhkuJO002D1cE56rXoXUITPotc5nQatQVIlxrdMwOe6sSibMXZgivv1XgWzXDO1vKKiXdEewCq6Rzn
 32VH4zGV
 F31meMyPDkBV5TSvxaKMdrNnk58swJzFxgguRHg4ojWZ3XgPN9tRh0r0lg7Rl0VsP2NqGdqfTvTXh1YrCXB6Rja7GGDpPqZIl+3CHzaglm6XZ9qgO7EFhNzxNu9DwV4D4373aSuuO7XDNuPxEdZLvr/fMpIYQkSqFMu2O7VMEV91Is9rIqPydtpRPcpkWgnBpoY3NnQcdATCqz9pgfq8LshlNFZqX3vBzvNbfRpSQoJb2hYD5O/RVHeIIR66X0OjiwOjHLewyO0ruXQmu5vXxQlyeFl2ADcGtGl1zmZTdyvCr7gWI118vTN03gcSmUH0CQayCa9EQQWBVIrx7ej3TKJHrCJecXHiZ14JIY+Z598Dym9N4DssENEwTtgTNVo8CApfthRn+lKUTUIRacJ7X+eF46XmgGjkgWXudoT1BAVi5o8XwcANZQS/spPAtZe/lhbyF3hzVGMHCVbsFhGc+K6JR2c2o4Kuei8o8Nu1kpvBqEcZoCZEyn6YyV1SUNtYtWwu8sMNBhXsnx7qmBtVdM+PH5/20SaPcjB20jy826ogvGKYL61pDonMsRMDBvxna/8KiCsbTyV4GxH+N5bbWdq1QPfYGBu9j/bGhMvOWAwHe14PVms1xemjbnekhzj+m03hWc3blqIWE3jQ4Da3qsQPX4tNlgNK560Z8chOhOTLFl3lEBGEKRA1pr7CPgD/lsYs4BL1vRmzP5d/yN/uTzNJC1rcSVNT6wxGrkMInqWN3zcPEDfPu1uCnLI2MoA4CtdQbp7BbP9Qa6YX+O4JSh96wXKqurYosGS2wsewMUf8kG8sc+pQbcY7caIW9gFu5UCrJIL9xk6TrgSdP6j0pnhf7kA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:04 PM Ben Gardon <bgardon@google.com> wrote:
> It cannot directly terminate a specific task chosen by a proactive
> userspace/BPF policy.

It can with patches 2-4:

  proactive prog            bpf_oom_ops handler
  store pid in a map
  bpf_out_of_memory(memcg)
                            oc->bpf_declared is set
                            bpf_task_from_pid(pid)
                            bpf_oom_kill_process(oc, task, msg)
                            return 1
Drop this patch ?


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E655606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ufcK9ADh
Received: by kanga.kvack.org (Postfix)
	id 290236B05E3; Sun,  6 Dec 2026 23:45:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 241746B05E4; Sun,  6 Dec 2026 23:45:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 130B86B05E5; Sun,  6 Dec 2026 23:45:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DDBFF6B05E3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:45:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 67D7A40913
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:45:47 +0000 (UTC)
X-FDA: 85515949134.08.EF9A6A7
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7526340008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:45:45 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ufcK9ADh;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618745;
	b=u+P0rdt2H+jxfhhQ5Ry6QsvRUP9De/XxQu8mStDJl9Gh4tDXdvn1fy40/cVHs7fFwa8TlQ
	4aWIr9+7JWqSyQ70N6o8Ika+JviiodJ5yFtIXZaWkSHXu1Ev4q1Q2Xm1guOKoeUkTGfOyz
	7l+e54d7dv4JqskIlKfJLxAKw50FZ7E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M8i0QvPJb7K5O4AQHs4X5L+0gVKdVqUW34svAuqS0qU=;
	b=UB0AdxLXwOBHzYj1VQ/r1QXhLhYj/Swz4cf3Sv7zr3LpUEwpL+VHY7+/706SvfqjJ0t0tS
	Vw0rDHHXGxKF62tplY5bqyslnanSdegAE+NYUTADBfeM0e9/v+jvXnQLgeaGFiqfrsPDmu
	2S3Mz/fntMMDYl50itwxNfLvEAE82UQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ufcK9ADh;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db6d4054eso2644326d50.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 20:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796618744; x=1797223544; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M8i0QvPJb7K5O4AQHs4X5L+0gVKdVqUW34svAuqS0qU=;
        b=ufcK9ADhKSSsYG9jKuEDHjZnDdckr12Ha2U2Pr086YSmNfKSYtyjMq/RkDblKi6alT
         1L7GYDnYokFEnx5eCHGIx1Y1xwRaWBYAQrH6UfMPQODPRl9j0lsj5p9/5IFcfIxX/TlX
         f2+I8gWHBKeJ3heSMg//soaeNScrODw3qXBt0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618744; x=1797223544;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8i0QvPJb7K5O4AQHs4X5L+0gVKdVqUW34svAuqS0qU=;
        b=WmkWu1n3/1Ene3zLtBIW7MXU/W5HCTDAf53b0HKadTKRhyDpazuFteib7L1gSInk3q
         Jba2SzbDvD6GmGaZOnnZ057rNImF6gxX0TEZ07alqTzTejO7o9KvOwSNfVjflm/2q6Ll
         sPTicE9GOX4kqIfpqv1keXePDmT7TsgK6Q3wx5Vc58dtc1M+RZJflP2cdobH8TaqwEsk
         9ai5L5o9wo81R5Vrb72vxwX/KoWYCuoeqOACzgt4N5cDe/3YwSCGtGYTVrmoH0LMDc2E
         yo3ch68s2NGzBf9P1e8IZbSTkVxeXGNePcbXVbaJGmA9E7AePLM4GF+LvbHgX2mPA2iu
         CLpg==
X-Forwarded-Encrypted: i=1; AL+hErEwS4dDKt2iR3oSqRdNmxMqA53YJdC/L9FNyLqp6091l5PvGLIX9PlH1IuPRkR3MdIJGVHlw5kO/w==@kvack.org
X-Gm-Message-State: AB4q+uEI90Gj/+p6PGq24yseGM8VC6XjS1qeN1e1UTfKnPo5Wddawx2X
	hsGix48ZSw6hqMn+Fm/t71nLDi/d3iYGtCoHZg7jeEsmupJR+mlGZzvArs2aemQ0r14=
X-Gm-Gg: AZFdTZeWdwt/E7H6qjPuPVW/ukjhGQKaC437JXbbog5GIgu4/NYKQJVdR6nBhR5qOgf
	AuD2BzK7BdGcSiFuyZFmU9fQ1x3uGeI3hzeJRtjj+nz7rpJcjThfZ+oRWjBLc8iSeVq5xmsnHf+
	wFcjjue/3iy0GYxmt5cHr2NKQBg0eJ0hH/GzauE2aAsABhfO0GgXoIEY1G8FdZB8ruT2EPgLBaC
	/i4NFgLJEEQE3f4KEq+eVEbRoPSvTXHHYDjlf4bBe+EY5uXQPBOuvWwWu1tkZ8W4MZVjC/ecNE4
	L3H+Y/Ax7Sk33is9hWybEkmfxPVLWBcTjx8pQrtOeW8LW40HdHcU890Y1upz7fo9kT7Mv5BKvz2
	gddthlTj++cEPLTw6B760VsPjNCAZozMIqaiWDxOlsut9+Qz84iJLrZBClJoj24ZH31k/6NJbsh
	06SxsEiMpl8+J7livWmh7/bWa+2ZcYH+5wu1Ep7Pge3HxtiAQqIFRTmxqKa2IrOW4edqRZYgjx4
	/nzZahLQVvSorXzYGvc87wIVA1lQoMuZQ4Rii0LjJH9YUJMoh69yB3VQkP1lDWrwgDm6c0OPkwU
	e+wn+mqeNZQjlg+bVInmhI6jLynhncR8nDbep24E30RrM22OjgHBmXeEfmbHNgMxsHAcafioFR5
	kXW7TbvKzSpyEsATzH73aAtb/Xssh0xc/Wc3Ej3U6SBzfWuaf7P0L2nZvweOl/Of8FEhlouieK2
	R2MhtvU0Gj/xDG2m51ymQUExkdeapdPBXTFJoWDv0BLVPZZ1ZXk9v93Uta5JvT398ddOHSwfPvf
	EHyv4eHG/nfNwCdsko7BqI=
X-Received: by 2002:a05:690e:a42:b0:67e:ca9a:1f93 with SMTP id 956f58d0204a3-67f6ec63800mr4286626d50.41.1796618744365;
        Sun, 06 Dec 2026 20:45:44 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm4288260d50.8.2026.12.06.20.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:45:43 -0800 (PST)
Date: Sun, 06 Dec 2026 20:45:41 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
	linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
	when MGLRU is turned off
In-Reply-To: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
Message-ID: <axY59QWm-COPkVam@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: xhhbhoagu8pzo7p8tccn35dbjexa7kfi
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7526340008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796618745-262059
X-HE-Meta: U2FsdGVkX18cXi9rm7rfsD1+vAnCgl8zO6yVOe/9C+5u27HYeQdyR8Ymp7EVbsDcDccD+u6omPLZ0aZg3EuK9wCA+h/rd0HsCdFL/tEYXiSQW9BNu0rLoJglsR77WndhCRT6Hkm9qhBT+96v3KCq003oPTR+1cIqnXsTMkC4jUHzMOPwY8rg1NFJTHq8T5jJCz0qp3eyjC9G4Eb1829glDtoHYMWGS7lFVZmTX7QBUIeJ5uyHIuVilf2aNqdYcvnNqZmNmm29ScMdmmC+Eh4LsCPBM7UT2dj15pn8JKXcIPYZz6drnKUXDQ5619zyIsIv9mWhU+5JlzMpr2K5k7AXlechSKg4U47KpUNQ5TXRGnOIK2L1nhpxfs+hp4zD29W62QeZKiSG1CVW/YvjLuuetFGx3MC7d+AoUPiOBZT4+b89ZzrGbSk8EdtSzUDT1H7loqTi5cb5gCpM4nwpYUkaaybdoEPPkV7pIGj4/IrT1Y8OlwkzpfEHbmJBTot22lpFu6PGOWVoPdBrmNvOaUXuTRr56sEcANOvMs0f/F4jKM978jtkso9nymY1eZtZswY928i7w2SQOWk6L/Q5pKMhfzPA2+H9ugJyEWL/MOO3WkpNShPg//d2O1MPEp/qu+ZoLiCiYd/iVjs+LAuQGbzp3EX7P6JEBfi3HImzesY6yCcrLPO2OCKGjXsXqdEq7Ru11V6OXbLu0xpNvWgkVkAMw9PaRyfJdTnBgB9FhVZulUnDyYWvYxamV4BkT+9vTafdh7+HHAUm//opxNLzq4kV8Bx46/nDaRb/JiskbegPjct5ZEeDmqTIO2IeXY7zAVHAcTJkQmXfp3kjQmbzK5JtPEYv2tBfRgK+zd0VIMX78DnkqrTCI5TUTpQZjCuRnd6SogsysztFORPWjPTycWu3BwpeMTpzz7+CyY4yMC/BIHjtiMyTQZUz6L7id98PfxBNR+IdX6tK8zzEHIHYfV
 iqaMGRp+
 frUi+FoMOLE89hQViJo6jwOPqo8D21xVxWpiAbFQ1PNOBuorq6Ik9G421crLWGlFNiWufhQf8oJ6MlPxtL5tHdO97hZWNlpknKOT0cp0QcV65PKctUJ0Fttdb6k72Z1dbIUZ3blFYS5o8LhM6Qd7/CJ9tco9NkAPER3sFXOJbifkGW3ArHuf3FwkA61C9O4cnaHCAnIPJL5cAiJhHFHBLDr2jXvN5m3zeB8VYaqdoqFyIqMSRixuqWq+oLm98X/FZRZBejgZ+0OiMekvL1xeZZvxEpupwF+OD9ucvYzj63O//HORMDSNTuPtpZduMPzq9NiMwN7vZglKd64FlByy8eX2Q8k2wpWFUMBZszT/yGhmL3Fgn7jQjtq6ETs6M5PJ6fzqiam18FAgVjcWa4vxvJ6Y4gAWSK+9TNiCpbA5TS2TtHXZrqR1qjDnrX1D+1KsIG9EApdqUSFmuvYYiZrcZqiPNwd2Qp/6NqutRlWHeFLtT2B9vARGhjYQH6/BIRhRBrmWINrWCWyzc3vUStTaqVwNW3RHkb6AXfXpa7tJk+RZ+M1nVzdhgvlCyhyjerIYP6U+oAo4kiRa18PMoizT2Oztwmw8W0f/cHpiUvJ8motxYlEq0AaLbbwdGWRZejV+9pTQZBTyYRVpNBt81bG6pvqLzfXKPM94hU5VAZVsWRUlcMf6cu20xM9WSofo82bhVgRULKQ49kTz2JaYjQa4jH/s3+2kDfLlwD39z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

Thanks, I see the warning in lru_gen_exit_memcg() and the skewed nr_pages
left behind on the parent and have verified that this fixes both.

As such feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris


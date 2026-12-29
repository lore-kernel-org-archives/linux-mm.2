Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8738606A691
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 13:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WC7jSQsE
Received: by kanga.kvack.org (Postfix)
	id A9CAA6B00EF; Tue, 29 Dec 2026 08:42:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A25B66B05B0; Tue, 29 Dec 2026 08:42:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8ECF06B05B2; Tue, 29 Dec 2026 08:42:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6A0586B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:42:27 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F1D721C438F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:42:26 +0000 (UTC)
X-FDA: 85597135092.24.ECC317F
Received: from out-192.mta0.migadu.com (out-192.mta0.migadu.com [91.218.175.192])
	by imf31.hostedemail.com (Postfix) with ESMTP id B535320006
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:42:24 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WC7jSQsE;
	spf=pass (imf31.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.192 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798551745;
	b=JKCRsM9NaSn4KtfD7Q/2eWzYPvAU/p5BJW4pIgyAxAW6spMsd9PD7DIW3/yfjVCr98iodt
	+KAuUe4mah/TRbXZ0wmo29d0YWbq5AEw586/5L+LpAVYPQGZYAEmNlISpF9OpafxD78lSe
	+6ltqjLkmqE5TftNhHAESf0ePXpZIRw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798551745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jVAAd7crwwqwTwGvRsHdlLzGLCR2ZlCSv8e1SeQwp54=;
	b=FOqSDHgOIUMv/1ZLWdqU3IKIUMXCONvT8/H+CNI6saXhYEJuarhhW8TJkAGx0n5yqTQ/js
	8pBsbrxFQXQcwj+uf+JwixYMcVryE7e6g9vWa1tSsod9N5sqCYUlJsoNa/38UbBGXYuMsX
	GbJgzOJNS1ZXJ7YA+YSdb9CDGNf0IQY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WC7jSQsE;
	spf=pass (imf31.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.192 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=V7+1e403zMpFKwwA0DshEufTpo49eWBw44jrHWQV3hw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798551743; v=1; x=1799156543;
 b=WC7jSQsEN9fd+wROKhJSWOmBL5YWSYw6tHs8tI56v9QHdPRspDqbIROHAAIy+1V0P4iFEFIp
 x4CYKYh7agVBoTKHivzaKktOHqRswPALBIYt3G/4LM6Nu22ph1suyU4V36aWG5ra2iSfwcNpj/S
 19SeGNuWcoRBsiQBH4aVlxD0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a679b8043629320a;
	Tue, 29 Dec 2026 13:42:22 +0000
X-Mizu-Trace-ID: a679b8043629320a
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH] mm/memcontrol: cap mem_cgroup_get_max() and fix v1
 underflow
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261228233155.4193992-1-roman@kernel.org>
Date: Tue, 29 Dec 2026 21:42:06 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Michal Hocko <mhocko@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 David Hildenbrand <david@kernel.org>,
 David Rientjes <rientjes@google.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <38F64304-A0BF-4E04-8884-B66B83C6BA6F@linux.dev>
References: <20261228233155.4193992-1-roman@kernel.org>
To: Roman Gushchin <roman@kernel.org>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B535320006
X-Stat-Signature: 7s51kchga6n4pspmtp31e7qebrhqehx4
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798551744-52439
X-HE-Meta: U2FsdGVkX18k/AIroTwMSmNL7F8PAQ9sud20CgaJKWpGZBq2BlzoE38k98vlzlpqeIG5H9YTPq43UzAgvDOMrjeyqqIv21+CsfcqIQ/ky9/0SWcSoY8XfYAB1Fn1/mtTexKu/md2gfqbkiHw5o3lNz2CwsfcbTcRV1zE0G/Ylj6utW5K3j/rHuPzvF0Nxg8uALRH+obx4vYzJ7iTEA2h1TMiiFrSVpwVCbC07O5pmkMTPFsgh9z864BYAZIdFuuKbU5IZxMT62AFxRcR+ub703LFEmw0dCa/RZZ037Pxy8jrkCe5GHpFCkFx/oG/Kzn9mQ5huKImCd2j9VMcHPYYDTqxAqc9OG/sWggmt/2wvSVZFAbcdwZRno8taJZdbwIrFs38lY1tZMFFCVwKku2ILpitafry1HgAJqigD3ldX9cJdDko5RPnzbUk3vV6yLsfAHh7eG8BwtMEP1Nv6WlL8Kq8/+2VJBrnw+Jh+tHDGIOl9kqs2zLVmQ1Uv7hJwvb89xYLFqHcc3KmvvuPVfSrCPrHHQ1XUXmKY/1Pdb8tnM28gEllugQUS26l9IcSeWvxb9XK65hDBBFDNZWxbo/ifdHh7M8N8wFMTaA+FM5O/qXsTVZ3OYveAosmK9yeqAAmCwbYSWRlB13xAa7tOzhuagJwZzsHdOYPQetdGWOfTqBkTvs/gy0mihHkPcSBGxlzUQo7+GKxCPHSyiKPnEsP2F57tePO6EK721UmINzH24bqWb3crHlGlAlIJMEVHx4PKGZYdcx8F4XXMso+XkNaOjmMn5I/x1eJ0K/LqNj++d4yOlhERQn5pQ3VfEQjlZbSz14HOFZ7tT/bxN+/Vj/CRRL12cx7x8Mcy7zIBAy13S47ip+b9C9+U7LpAc4HT8vC8Do0TAQB3SnwXi6nkA6NpUsnAWaYUQ0W2nH0/bIbc69SNBxXWocoXtXyQCYaxUnHQVtsdmrF2PGz9bXc5qX
 WpRAwy5Y
 19a6+x2JZdxQLHO2L6bHjKudHbZg2iSsoFpiYknwXpE3rH5dbPgw4zlT9FJse/AmFF4TdrH/FRaiBb/nDZZMMwOzUGCO30ub28Dce/9lV2f6O1JDX2ojrzlu0EuGsIbRhNDkmKd4E6WjaTs99ZtqkVvge2BtH3abJI99QlbHnX7kne1ex5vDs8+UMiRmgbvyAH+XWGUXxS8Y3DtN5RrtX8f36SFWvFFk3TjrGAh9u1f8DOOfaUOMCDy4mPSaAwi8ZSMEBRiWBvIH4B6dpTtojls5bpf0b0YAByDWIyqQBOPLj9MevbKkW54Dy4PV+Kmm4YEM6PGD0u7B9RndRAmvVVxJbB/hd7VWyKhCmcVXnrVfKXr+lwANZ2DkmcDauRuCZNCK6CFdcDv+0QWunwYWLmSbGA+KcHvan3wg77wYXY894u5avP6UJ3PhcyRkcHlBv/kJ4iCvEQYk9JBPrn17CXAjxiUmpFWuOF0Z9zBvhGtc8wEeqcGZbOg6BNALLfCMM44wTdyGvEUxVDeOV392Vqy5NbA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 29, 2026, at 07:31, Roman Gushchin <roman@kernel.org> wrote:
> 
> A concurrent memory_max_write() setting memory.max to "max" without
> oom_lock lets mem_cgroup_get_max() return PAGE_COUNTER_MAX plus swap.
> On 32-bit, PAGE_COUNTER_MAX is LONG_MAX, so totalpages exceeds
> LONG_MAX and oom_badness() can overflow signed long or wrap negative.
> On cgroup v1, READ_ONCE(memcg->memsw.max) - max can also underflow if
> memory.max and memsw.max are concurrently lowered.
> 
> Clamp memory.max to totalram_pages() upfront and use
> min(memsw.max, max + total_swap_pages) for memsw accounting, matching
> constrained_alloc() without counting unusable host swap.
> 
> Fixes: 8d387a5f172f ("mm/memcg: simplify mem_cgroup_get_max()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-290723@kernel.org
> Signed-off-by: Roman Gushchin <roman@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.



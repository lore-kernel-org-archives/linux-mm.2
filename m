Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCF54606A325
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bchKCT64
Received: by kanga.kvack.org (Postfix)
	id CB30D6B05B0; Wed,  9 Dec 2026 15:50:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C63A66B05B1; Wed,  9 Dec 2026 15:50:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2B856B05B2; Wed,  9 Dec 2026 15:50:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8EDFE6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:50:38 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 238221604AE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:50:38 +0000 (UTC)
X-FDA: 85525638156.23.89D5508
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	by imf07.hostedemail.com (Postfix) with ESMTP id 492CE40013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:50:36 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bchKCT64;
	spf=pass (imf07.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.136 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796849436;
	b=Ss2C5PF5JJ5E+FSOc2mVLVc0+z1Rzt/unDAYiRX7OwRePV72OGfGjvreIdxjawA+WXPfZP
	gqOPOfgy7d06KqrjlKDTblI0K9M81nIsXGNJLq6ET/djHsbBNom3CXdVbZmhWPyduDtXiA
	bJEk2e951ZohkjpG08YGGY1x5hjodP0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796849436;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
	b=QIIUiPJOWmc0QqOn8VYQ5Y2w1+WJ3/EGRMN87GrGqOmlz/SU/NIlgwroZO2LjR/a1/GzKW
	YMBGzdUnCmjI6F0QAHkJ3Bo2AxsYENgZVyTZhhnuMAFhXGBLpmvF2igmfeLQwkhGKxUvlm
	mPLnNQoL0tBnbvN2hbxLN0JoTQslhTQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bchKCT64;
	spf=pass (imf07.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.136 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f8.google.com with SMTP id 00721157ae682-8b35e6f613dso3670497b3.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 12:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849435; x=1797454235; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
        b=bchKCT645pGV289bvhWWKDuy/BJc1pZPGWmVa/QFNl/Mr0b+QwCCcORgFSpmRAM9n2
         9aO1/sv3lYvjRuy/fwhCPXKt0t6RTt2ECz/P2/fvGbmexrOUE5WmmQwrWXFYUXbX8/js
         8fnHRNEJ2WvQt+RsEa9sJXViOGFNwgOkbgEXJhyDT5cFF9VTHV8SH4BkXyXQhf1Z2Fpr
         d0QvcFsXMmkc5k88/p/fWQBVXlVD3HVLyVyqUS2IvNfqT9f5ymBEVRDyU+mTPQVCjGHM
         m/YSV0dO3iLSraER9WJv1GM9qMhGAQHu+5jBZcuCtsaD4lso4SL0bxIOeGXUVHEuZeIa
         XkyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849435; x=1797454235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
        b=Ayo78Sv7qzYQ72ockfqXMVk4mQ73iJ7LM8gi0l6wkyIs4Sfqz/apM1skblIgJiOORJ
         mERkxo4fxfSIhic2pZ1R3ocWjxZVnfxVFVMu2Z5w3sRYJg/2oAO66mMIkSSy8Gvj1tfT
         umB1MIDEc8y5OleomYvleRr/0C8x8TdBjrs6CxMLHdt+4aksZjYabpE4v4yV+UeFWD4U
         a5sm6GlOCBOg5CstI894DY9uyZSmns0tzPz5hx6OOxsHwIKSUoACbUt48qdNOJh548/k
         BRr4TPsuVUNL/IwG93kJVHp2Brq7DaYn9Vu7lvcH8Hvk3rB5CsbA0Ggcbs3wqm3z/bWa
         jnOw==
X-Forwarded-Encrypted: i=1; AL+hErH5AdBy8n+KNnFfqVju9amkGlbkRqbqC3UAe+2lNOo0lILcY3KSO0UOrW9nngx0S93Ra4nivdMmHA==@kvack.org
X-Gm-Message-State: APuU4Z8/Ju9VKxJj0IuBweA5hgWcRuPyD7eMX424cqzMxzp1R5ElEHvl
	qAJ7LM5wbaj5UFt4zvNoRwoduE7DpG6CAQdNGK+JgATqr0N9u24HBfO/LpV9MYBourza
X-Gm-Gg: AZFdTZe1Ry6B7jrEPLxKMJzUY7RyBuiwebXa9XUGyxLQFobF1NMCeiM3b/AUkBbBaRb
	xdfkRP2I83Vq5zquZuGAYDPfM63gn/tHYOVQ3ZQyV+17gm2k1ODsNSB6JdpShCmj0tDAC9nxzyq
	P/UgshOTW58ycDIlk5IHCCbjjasjOJ9LQdAEAeJ7guJ7M2YJgRTuXWBHgHc9BlhcGCrfB3C8JXh
	bjPiJmz7vHqMW7LblbePXxXmTpCcMwNqBBG7fWaIhhhsITa3HOAVwlG8WRqVVZRogcHJGV83Nwk
	dQy82XmENbxCWJbTBgg/T5QDnCRIWtW/HvrX/WRYXpqxoHoT8p4cWVnTIw8IUeGSGtU23hxxVMk
	0ZzJWiY2ZQwxfbLlshmz2YkZREWlycALqujdx5rQ3PU4F6WZIYTpK5em8AXfdLV5sbADr4jW70e
	MbENhBy/jKkr9VWCxHaoi8DDY/WrPG8hDReXLEjowGWaJsu0c0MihpOd+lf3ht6LXNzgjIvJcDC
	uVZPMffDNxN+0pXU/NyKFRP2HoLRVilzysR9SfAiHeOLrpzpgz8DaUfk7f2RW0aO+huX+RdfnrO
	teOHnjQZhXvo9XU4W7K6doPEZZ0O+ATK2mWf7642imQNSrSxFpF04B/iOd/m21yxWFaZhw==
X-Received: by 2002:a05:690c:5716:b0:8b4:a76a:f628 with SMTP id 00721157ae682-8b735aa5fcbmr14556667b3.20.1796849435340;
        Wed, 09 Dec 2026 12:50:35 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm15029727b3.36.2026.12.09.12.50.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 12:50:34 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: SJ Park <sj@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Lian Wang <lianux.mm@gmail.com>,
	David Rientjes <rientjes@google.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Wed,  9 Dec 2026 12:50:32 -0800
Message-ID: <20261209205032.95343-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209153911.ri6bt5hhdmnetwu3@offworld>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com> <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209153911.ri6bt5hhdmnetwu3@offworld>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xq11xi6syirqf9o38rxz47xewuyh6u4b
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 492CE40013
X-Rspamd-Server: rspam01
X-HE-Tag: 1796849436-345243
X-HE-Meta: U2FsdGVkX18poeQIRk4qqne1iEJnwuwD7E24ZQvOT6TjP4+DIXbAfBRdZEMzENOG829YDa9pkFg7tFGttj8QDCBDtJPkcgOY9nUvglGA4SIi46U3AYfnz6+k9mDig32NI/cNBf0LZHDqo2CZ7qoRlFNY/k83hNtNW5cGHCqY3rCjsKqwNx6njHypjUXWxRXXmMf2uu3/C5FCAc3GolOiTjXB5+Bp1fFYb/P4wUWMa1Nnvqu/qhJVhx3vZ4pVj0aeMRJPAY91tBJ04vABM1xqVm/2L6iR57K3vSR+N+lD1wpo2K+56broBq76K10BaJQLA+NlwsDnfy35OjI1wNzlyPORJ8SfFjKTGLW7XqxahalgJlH8jViotGGRWyrGV2jBW43P/t2ZXdBNqP0+4xU7eNZz/latKP1lnt2jooAAqql0hNZyLAF+BQfIANXiEfYpEpGX+MegEb/xoTneNzoQCat9EscjHsPZU14Rl0g1Ugyz0WJotEyBZS1D+eNwzZ8wiWQ8isgL9SFI61Gp49kyZnbR/IQYDW7hTaPM12VIP3i4fCy3Sa3bT3p5dOB41uWMdmNkPD1KIiRuNIpRKrsCJ3Z0bXQmZF3FCg1y5Y3Miu9lcuMFCDoLHI8zHEREzDxETOo+43eankKGIXpBNEbhs/g8y1N8xno1e+PUUejZmu31nuUpqfkR1iZamJNQ88mqvIZdkYGfEIrwYDjDrquN9GpaGX8gqKCBiFMnI9cweOFx8u6NoYeFFuK/oAwBIuGU8gHkmnHnt7Ylffc1hvXxYGnpVBamwAO6yyYq/5tL+cQUjzsRmPi2GjuX501j8DzTuMyNvFZS+bydgasMfgMK/4b9HEoenotPZzGWS5r+NHpJr+tcRG8tpPQQ5SrO/aAlIfMe4Ze70QbFMpp/kor864/r7NkruNTv0VF9zVCK3VtGfoGURS/8fu2R8kivzSS0ELimFNZ5RsvJeinXqWb
 aqePufdo
 UuEqCfl0SKeCk5ZR1Xd2lXV8t7wN95JtZSkKdqKxAoXi5Zi6PKzVrXYlcJt0ELFgDKuZsEwcOBg8fR76GPjBimFFuFsusP6f/Zt+D9ABTqAL/kYUbNfVhQeppgiUNo6bno1D+fvVyXK5EYdMQQHxerZivzblMr0Q+RquGVbfyEfDkCXfjAB0Z7Tce6uE5NTeIouzZb/gNWfoJGSqYqFdp2IwKHRDChdceZOBJIQHQ40S5r3IMElmA01njJe1YoJHQD/38t2/LS8BCtEdP7FEaibT2aKJQ2Td8ajkBp5id12VMydiCyO/kPA1tohzCB5a8GmymNQeddmvA42T5NjHsueuo6WcERVMQOJFnlfjkop6JWGOf95U6xfISsyhWQMUu9wDeffMNkZkrTNCNJMZ2gcVsSXfDqjB0/s2DUL7IcQBduMl82hQidcQ8RXASvyy0W/DqX4fMCVx2UzT/hqTC/s5Oq/T/kHVm0TdE4FnnW4Fstq64gbMeRczexvcgiI4K+b8yj96e1y7gwVnHJk0rF/yFRJK9SCOhEIEjyh5oJQdpmOccVYsxy37iTuOpEC5IsXrpNEb5gZkTQx+g+4qcoiz3ljkLwF2av21PTZSnIGcLzsy4h1Xap7QfejF6F1CGvUWvQxa6LWgW0dREIhf8qWOS6tzxfjkg17PGXtwf2BxRh54yf2hd6oCK+2hXijnh/xnxmFGXKOT31IgHFotIFrHqQUdom5tLnGjd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Davidlohr,

On Wed, 9 Dec 2026 07:39:11 -0800, Davidlohr Bueso wrote:
> What changes in my approach is is underneath the hardware control
> (config, enable, hotlist read, interrupt) is split out of the PMU
> into a small per-instance core, and the PMU becomes one user of
> it. Then other kind of user is an in-kernel client, which gets
> the hot units as HPA ranges with the count the device reported
> for each.

Thank you for walking through the design in detail. Keeping perf
AUX available for userspace there keeps the perf record path open
for CHMU in the same way it is for SPE today.

> My series has a DPA range to HPA ranges helper in cxl/region that
> does this in process context; it would fit on the drain side of
> your path as well afaict.

That looks like what the cxl_hmu_dpa_window() path needs; I will
have a proper look at it once your RFC is up.

Looking forward to the series.

Thanks,
Ravi


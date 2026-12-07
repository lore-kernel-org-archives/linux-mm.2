Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21B04606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asJmLSSy
Received: by kanga.kvack.org (Postfix)
	id 973A06B05B7; Mon,  7 Dec 2026 05:19:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 924686B05B8; Mon,  7 Dec 2026 05:19:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 839C86B05B9; Mon,  7 Dec 2026 05:19:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 670766B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:19:25 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B74501A08AA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:19:24 +0000 (UTC)
X-FDA: 85516789848.25.170D5E1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id E4F114000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:19:22 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=asJmLSSy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796638763;
	b=z6VcZh2S0FXUAUaHOjQVatyKJ0vThwI0kPwvKWbxRBifJBJRUH68IEjYArdZY5xIZEXHpq
	b7kBng1jLUQ+9oVrmRF6+ObC9AYec05iFjjF9ZQOrj55n5cX8tmw5cTOQdNagPB8feevnr
	qIl6knRTRwq1QyfazJQWCE1dGuj+44A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796638763;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=06CZm4SuOmgk5IBNUgyWAk4qUXEsSzACqX35frqvArE=;
	b=1qRYPThFLnQGr4XHg1vJLdZ5nW1/p0mSriAPsIi4bxKuB7Y/tO5tAGYg4misNfsaNFPjt9
	qifC1XrwnvEGdYNPFy5B3AOCIMT1CgeqCUp9vXGKAylpdg8OxeDUJAUpqbo4ikg/c1HhyH
	HyK19AJdjfz5ffcb6ykZFD3zSwwGNE8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=asJmLSSy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 497FF44081
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:19:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DFBE1F00A14
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638761;
	bh=06CZm4SuOmgk5IBNUgyWAk4qUXEsSzACqX35frqvArE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=asJmLSSyILzGE0SeP2Ghn/Qm4ivurVYiVg7Mz4TocLHbCA/SRysLzHFHFtL0M5i6Q
	 /kiB4tjpepYVft04kswByclO5REvu4VJlDidwT/+bzGWrSm1qJgQCnqY9EZSdj2zxA
	 6oLf6oc4bEAhqvqjGwTGKyF9TOf3mZBMkMeQzmX8c7zBOoE2vQQaf0ccMNFs7jkAnk
	 XoEILejCpySZheBAV+3NNUoo0bnqb0XUo6QJ9i04HgtEvpUwxjt4sLU45NOl+PSX/B
	 GU/eEnlkCKPp86SjLRc/dklq4yGa3U5diTd3C0N9VDp07Vrk2iZD9Q3IhcIEtXnS7I
	 7gh43YtJiktrA==
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92123971d1bso30164526d6.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 02:19:21 -0800 (PST)
X-Gm-Message-State: AB4q+uG+HWq8fphIk5op3X2gg/10rNF5Ccl9F2TY9Lytzjfx89yq9in+
	trS0ug43dsObq+wzR7jEs+juj/km5l3S0AkJqumYdahbNJGzOkLrehed8p5o8mgVuAyQUdedtbT
	n/jU3utCHGnUP7FkuD5TZ3/+QHeD3Ggc=
X-Received: by 2002:ad4:4ea4:0:b0:921:dfc6:5f43 with SMTP id
 6a1803df08f44-921e23b0815mr155166776d6.7.1796638760631; Mon, 07 Dec 2026
 02:19:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
In-Reply-To: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 7 Dec 2026 23:19:07 +1300
X-Gmail-Original-Message-ID: <CAGsJ_4yz==eroo6ioGnPDNW2n8Fabg8xW1QBBb=7WNOTHO6ENg@mail.gmail.com>
X-Gm-Features: Aa3M54puEXoo7Iot8674uM3A369nuV9rYLtVRmTSDjpvh5a3jYNLkEb8gQJxdyA
Message-ID: <CAGsJ_4yz==eroo6ioGnPDNW2n8Fabg8xW1QBBb=7WNOTHO6ENg@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E4F114000D
X-Stat-Signature: no8ox556tzjssf1atda8bd84cikeot4u
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796638762-292937
X-HE-Meta: U2FsdGVkX1+/dm847I7mLEbV2XwB9XbcvTlDb/ipEMpbFoUbBPI/caSTVL1IAUZ6POzya4jjRQ5FXhRtqcpc8eCSoPp/MDjyDZwoBpVnl8Y7lhJAMp9GkC8kNy8KxaOrCcD4ZMXu1zF/BwFwsKE7K+qTuEkFjXX3pfiHSinS7DwWsBCLMknte4fythI7uz869l3Thz8vKBNbsbu6BVqCNuobcW9kBEuOhtawyNVmZfGku18IzdR4wn3z3BTI6nZ0YKcH4Q459SafKG5eRi0xPgLhb4iocTCusarPvAbjXadUrDvd/FfdyD5XlR0x21CCd/ISmmyBrn/wR5bMTZD0U13wPNpC5MuwJjYN5taUBaryXyU1oFtORx74vy9k7JtTO5QNMhbGI5A+bl8EXWqfw1y+C9JLDr0Su/ZVGMDqVhr1l7jS6QUyYpJdVxaJyE+0TpY8lHiYKoY2c/tFsGTpWJVRRPh44yKePAHClOBovIGquQssitB3zGoh/ueEa1flftjsjwf37XUPe77GvHFtOxbw5Q/RfbhQDy4caTF4fH1V91VqbsHnFVRngmoqnI0AuGeYGKgPNSvfYFHpCggXocCXWOefKlZTQ4kWfV8uMhMZb4D49xhDEHf4og0iRm5PSp63Ri9uAFIxnwGUMvjeJl5yRZ5qh/Gy1j9FTolbBWg5hgjHraBk2e39DkL7kT1YbzgJ6V23zR365avIf14oT0N5zmKuANMAdGzVoKHMV9r0HuUurQVyqWCfou2+hiDVoHnDsGGXuOt4ynuNabuhzfaK3jpsqh0HiGpfZvAuxfPQXkX/U1E1CBNpjw1yglpCYnoYKUOB9gCu4x5eBtjjfcuBsaJZdg8idEboinwLb67XMsCVlg5Rtg5/DI2qI3yDSu66pOPzmRKTGr+4VY5azcVU6v66bWWQCK95cSDCwwK5PwpAs4d5r9o2tFhsFZet+3mkaBvPBFB3aZfa5cq
 SOSdwwgi
 neDX9UJdm68rOPOYViDT5xHTJJoZxh5z0lPrS1y4p4Eaj7x6UZZeJzfNEF6DK84HJZExWh6MGkVFFUwpJrm8jY+JhzdMmE5I2BsNXki0WN3SnDWMVzm/wSMasz/FYn93BQAziYTGzK9A36gb7Gz1ppXf0wThbJdbPG+bXajOuGU/5gNykhsnKBpeG6/gK3w1MvFTxNo7e4MIh8A5PF2eraQTKeDdYg2yIie/v3FAyuuwRg5jiK5UBQIZjaCwJlmpzb+WxJQKxRGk0fih75KA0hWapxTWVTJbiaO7Cxg4HgjNPNi8j7yGFe/LEIkHtWY6ZFnyKcGODrB2rHSFjdIYcMeTgDsorzQbBYcw7Yi9lc85I+CaXq1jZt4vsmXixwpkjiwN7nPJa8UlBc+oejNb6K9zYXZnTFcL+KJfUoeHZEi3VqYxRQq481k/T3zh5/Gzp1jS1TWFjUR1JchVjV4KQqkL249uF526LCy99thPv3Y0WTRmwwNswUiXgawlnR8FvTMv5op+WRneHzC+xn+Q+upMBUwHgVnUUi8Iw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 6:58=E2=80=AFAM <tarunsahu@google.com> wrote:

[...]

>
> Questions for Discussion
> ------------------------
>
> 1. Are others seeing this in production or testing (either with small/
>    moderate CMA like 10% / 64 GiB or large CMA like 90% of RAM)?

I recall discussing this issue quite often a few years ago on Android
systems, where physically contiguous DMA-BUF allocations were backed
by CMA.

However, I haven't received any such reports in the past two years,
probably because more and more devices now have SMMU/IOMMU support,
reducing the need for large CMA reservations.

Thanks,
Barry


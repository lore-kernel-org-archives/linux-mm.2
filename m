Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CD5B606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjKEtahD
Received: by kanga.kvack.org (Postfix)
	id 42C016B05B5; Fri, 11 Dec 2026 09:31:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DC8D6B05B8; Fri, 11 Dec 2026 09:31:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CB426B05B9; Fri, 11 Dec 2026 09:31:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 081C66B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:31:24 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8F52240A39
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:31:24 +0000 (UTC)
X-FDA: 85531940088.20.E81818A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id E993C1C0015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:31:22 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZjKEtahD;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796999483;
	b=40PcOYkZ5Buc4eAdojobEHw+i2k6i88B0UArxAjELiQep2lt3h6BWud+vUKkVGmyBoTmc7
	19AoPOTTCbsHffDG8dg2Uv4TkMv3x2K5Vv6HvUN6ZwycZ93KU9pXvRC0Mnobyb7FjbJt3D
	WYmAQ1+Mb7V5CHTfiUaVKwXfiktymyY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796999483;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b9jhYpgvhcxh8XQcwMfzmKJYwz8itYvcEXqNmTSgJMA=;
	b=GeYhKOpWCRH1Uh/c+wt80fFgxn3NCMbPu7mRgPDus9fjCwAFN32ZLO9Ml+3P89iDX6Trkl
	T+K9TqemYiOFg13RukYSeafkLNxrnkYs9KD+OXpzt7AbJbYod/cb/kOb7S02/0u5V82zuY
	fErjDZayzalHDnQiXHEnmAr2I+9stS0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZjKEtahD;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5ED2162DE2;
	Fri, 11 Dec 2026 14:31:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2062E1F01566;
	Fri, 11 Dec 2026 14:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999482;
	bh=b9jhYpgvhcxh8XQcwMfzmKJYwz8itYvcEXqNmTSgJMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZjKEtahDFKI1uc9Ea++RUfqYBTWLCR8id0lLB0Nv0QOhrzcGJLV7U4dUdSp+y2/eR
	 zSt8NQdFBySA2PjFfeBODjGsfzBLUgR8lmzt1JkoyFe3n9oAQ074Tndxa+Ha1Dq3jr
	 WKlWWq2Tf6UgXxzCecTgmv/xrSX5utbpvTv3AqMlIp5FWc0woeQbYJkE1G7+9iwJh9
	 sN/tTl31Kc9rb9lIxlBsWICzopSyxG3qyzWKsAo3s7AfwB6XkZqnWJxdAByUA+sM9l
	 OALyuySJTZ+NsHqLkSeOXbERGmKhuhuhDeUpZRe4rZevG7LdeeslZtYNu5rGMSq717
	 5V3iwLf6ZXgmQ==
Message-ID: <sashiko-outbox-263689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] ARM: Pass unmasked fault address to
 handle_mm_fault()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nam Cao" <namcao@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri
 Olsa" <jolsa@kernel.org>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, "David
 Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Justinien
 Bouron" <jbouron@amazon.com>, "Russell King" <linux@armlinux.org.uk>
In-Reply-To: <4ce48b881d7730ba98140085dbd6cbae4b8ed5df.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
 <4ce48b881d7730ba98140085dbd6cbae4b8ed5df.1796911662.git.namcao@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:31:20 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E993C1C0015
X-Stat-Signature: n9wys59er873b374ezjiaxkhaks3gngt
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796999482-310475
X-HE-Meta: U2FsdGVkX1+MmHzVzKD4T0h/IAtKoyn8QM1AoESgrb2YP56cqPJrGgGR0bHIlfyKFhv4QzAdblo/MQ8ZKpGge8qNvggGsRJOv13AFxHTAbxmmmMOTwVjtRBdett8ms3lFQUdFJ0ldWfJe5DP+0jBEq2O9tt211p8KxClnz5YbDhcQfIN6lvzGGbdYs8nf9inqp1SXWZJH6myCYoDTufH063jUSewnw+JKuOYJZIh2gBWMu1H+IjBJDim/VsUc2c7NUopexkOXfbzDJ3eqyz4hQpno9YSgKeGFW/rC0NQPvyiUVBQGEuSjuIQhCm0/X61mBm9hitPwHFPmqLvr0hx2pw8NH7U1Xs0uyaseXg6xfXYWCrwBe3ho8nQVxTPwS078XctaX1RiF4OyMEbCJgIYZe6GrKP3K/mnPJp6Sqbi5lSviMn4FeEobtyeMOdrB7ly1quGK606ZQQdRYKKrsmd/bXJkW0HJYAXLoh1YneGR5OkCOh0XN2MtjSwDJom6YR0jXdOEowIBmNR5ro6tgk1nvymxOvtLNywumOpQQDXlkeRbHJgBmbhaNMZIeegX3MM909g1uwqj7MIyZjz1eQT4QuolHQBQEXrg+qRT3O/v2UVlIGTBID1MhVdc+hF+1x1eKrXNrBeCKfoQyJcww2BMTrruj/1W5yhsSs4fr0EYmr7rNCfRtv6eCuKMQwSsOIdZKGLRIQ6fPLKaOacXi6lAcGAgG+H3vR9cmVDG5du42R4185oWGfe0EVUs7uzAst7qK9OprfVcg1bPaSs0v7ZvjZkE6z/dXY/jmEzSwkfFiW3n3tf14ZahsdrDtZYVLiRFNVpW1Em/61JlYBvBhtVn0j5TFviE3fy9CLUasKOHjcpXcsJc+KhK6HGRa0LFhdx5Fsy6SKdoWrNVxNpTH7zfwsjURq9tkwutvXdlm3jimaQ1tv7ItGISLkBQCE47ZEr+7uRXqS2tBkOrb7q6W
 qU98iS/3
 87w8zGmFhhTPi0DSE+4CYldyPmkuBiD8vqSslXDhu32hfhImQr4OIwZb7Rd1FMRPz9jiDKrxdYLMp21koIvQkA152LeSuaPYc6Tt84ON/uLR6LkPk656GAFq9JA7Zw0RVJwln4ukoiqpXTj1jxGdVDpG4cuSKKcVtBP99a23Fhut5RbIXrQx02kBBLCEVW6G6SC90kRJMYrc04KQMD/2i79X+ZXarVL7tr4mBBmotJIeskdgIGYdmZrVZWBX6iJfjnH6zt5wLHER8AKA6RkhknDr7Nmfr5fkGtNUKX1+NP1LMi9EDXdyD6wiCklfP02tOLt0RJgi+ksDG/sNKczZEdNTiaVS1pcDQ55crp0Kj26jEkoTogUAVXLfku2pq2YXxLf0Jwuq3NIwSMgFE3ndZzV451Y8OwIr8jNUvVEM52ZQ/ODTjtNw4kOiuTJiMRxQM2paOw/RQi9VZApZMZN4/YuikhHv8v7U0ay+brXzj8W7jYTWX3675J5BxGNNMdLuBufXlk40Hso4o1Ytwvcg6iD0a9KI+SL8ThQDukWjlV2bSV4iCrxGNjqPQBy+k1wBzWSbisP6k0/pXCaPVgkOBwuyuvEDMjjGRYXzbBUFBPy46wCdaWJqWDJLI0nI86U3rFjqqADbBBRxpCx8lxn4pPpPBuZyQXbrGETg5vl7XZOaweD4ycbFr6V9SKI6tq239/P1siOMLzHQlYdll0RGrk0H9gIw9grcj15CEJ7YcO1WXz1kNiOS5uZyMAP0vecxNPbN7JO1ZHRXqez6WWueePHMksPpBxGPeGnx6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: missing Fixes trailer for commit 79fea6c6548e in
  do_page_fault() fix
--

commit 9da487d0777731867998d18f786a4dfc46ea759f
Author: Nam Cao <namcao@linutronix.de>

> ARM: Pass unmasked fault address to handle_mm_fault()
>
> It is not necessary to pass the masked address to handle_mm_fault(). None
> of the other architectures do that.
>
> More importantly, this causes imprecise addresses to be passed to
> mm_account_fault(), causing PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN] to report
> the wrong addresses.
>
> Pass the unmasked address to handle_mm_fault().
>
> Signed-off-by: Nam Cao <namcao@linutronix.de>

[Severity: Low]
This fixes a regression introduced when ARM switched to generic page fault
accounting in handle_mm_fault() while still passing the page-masked fault
address.  Should this include:

  Fixes: 79fea6c6548e ("mm/arm: use general page fault accounting")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796911662.gi=
t.namcao@linutronix.de?part=3D2


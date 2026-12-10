Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41F29606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVrMFo/s
Received: by kanga.kvack.org (Postfix)
	id 2F41D6B07D5; Thu, 10 Dec 2026 07:14:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2CB496B07E5; Thu, 10 Dec 2026 07:14:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BB1F6B07E7; Thu, 10 Dec 2026 07:14:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 98A966B07D5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:14:54 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4E1341C3F4A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:14:53 +0000 (UTC)
X-FDA: 85527967266.10.D676AC4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9151FA001C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:14:51 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nVrMFo/s";
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904891;
	b=TZeRfB34SYGL80XJ6fWZe1iljhSkAjLZZLRO0eFPY8o5uWRjkMvPfZ+we37ZdZca7mqOr+
	a8G7npQ0CSx6Ac+xAzOcI81pXBqRfqKVDe+Yr3WLeu2sHOoBkV42FU0LtLOeCQ+zPsrXMN
	z/MfI6Nv586oZNAmMhiEOn9aRmjKYMM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904891;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=85KIWRp923E+eCMPkzaVPdnd3V1ECMFicKrn1of+Z1o=;
	b=zX8xF5+dqbnf9uRYrTsIMh0hlkq+6+EN+mNNgjnWDe7iqugcMSUEK8CKt8yRFvUWL5v6fQ
	9QcFE6tA+xMZOq866Rtxf53YrcrR5yU3+o83whTKOVzpNjbErJxBs4/EEQnNE8TMmeTuuk
	kcbBTNRPhDIiTAZh4YBAmr/ooxbNd3g=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nVrMFo/s";
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3722F6121E;
	Thu, 10 Dec 2026 12:14:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0CC01F00936;
	Thu, 10 Dec 2026 12:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904890;
	bh=85KIWRp923E+eCMPkzaVPdnd3V1ECMFicKrn1of+Z1o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nVrMFo/sAblmQGC91LdSKzGvr6n8/7PjjflBo0brc6ftrlVEiahc4J5akZRMYDceU
	 MgzfPA/WBKlb5ohk62qOlyEZpfVGEO+XsJ7mr/FqR4CohD829bgFcNL11Hy38VP6Fb
	 EhPJAECqiY84XxplC5hIiZDgvb7YDgrfhgM8xhUIf2bpyzReKxVbnNMZEc+6CSq/lm
	 ig3Mx3VKdSMurRmEBCdtX8aS7H1XlFIRjn/D+Z1uYTzb58gV9PPJGYUch0eLR/uHLc
	 JID3hu0SbgBvvkc4LDOfEjMajwaofX/Mu9Q9nAWJP2gycvxC/uP+/cYs5bp2qWfNfs
	 wfKT732CU4l9A==
Message-ID: <8bb59c84-d2ac-4d67-9acc-4a884e57a902@kernel.org>
Date: Thu, 10 Dec 2026 13:14:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>,
 Tarun Sahu <tarunsahu@google.com>, Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com,
 sashiko-bot@kernel.org
References: <cover.1796764025.git.chris@chrisdown.name>
 <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
 <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
 <axmdfizO_6qL_Hgy@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axmdfizO_6qL_Hgy@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9151FA001C
X-Rspam-User:
X-Stat-Signature: rgbu1rsux48b1t6crdk4hqjsqrimnk35
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796904891-908209
X-HE-Meta: U2FsdGVkX1+OaGxat26f/ml11J1MvzmDjKU6r+5DwNmok3pDmlC3zY6wYxzNlFcvI+RjQ+NLZrk84owj0f3wT+/51FTknnNttVN2Vi3fmYLSrC8RKNMe7DrtfL/2Hl+/cHLj9Sb7CzdAvRNl3ou2lEurnJTHC/o1UE/MBQWvAQHsPI2QDswmHIb/+QLK8y87DHU3s7k0oqYf69IDrlE7A3hbqgwGtgEKAFw6fbQy+A5QSWVh5QmDP6Xo3JbAk9g2ZoWyoHTQ0YXmUr6tU5rbW5WU/Sz5aZiPa8zcsGQQcHG99rZ+OMS8u6ZYHQ3Lc8AhqvFX42P6slahPE4pbOHnuu9cQIdzasOajHxVpx1YcKlN6QZ4Z6UndHVrMEp0Cae6SkTdHqu6YrshDHhWlm1wlIaKXYwDGnT3BBzIPOm4j2vtveE4Wq8hPLgvbsFeAOfMLApjfYJN5wYVvRNTClgk9nUxPjTr59ThUc0gM+PUkM1Dgai1xF6UDAgMgocjPsr58/qyAkBip+EoT7UA5sKvSSgDOWjT6B/znSQugCCniLFiak2NEjmytgW+W572u7N3l1R96LmFVfedMhxHqTblnZsfCofrfZDNoiBKiRL2YNX3S88twB/+QQaa2f9PVHdewhIXImXTO5qaEm0JFdFTvUv5BqnbWNYRWOFzKGC4ZSGuWuipsh/tTF3LB9h5tIDhjuTNyZ5KgwBUmQAOYoVvSN8IpVEmvPkd36EE/q2rf0mo5fhH81/L5zjNuU/z8bfJH55MSM0BcPRzI11PRjx3k4mbfL21D3hqEYiDcodZCoEld1jh+Iahn9fP3AQKNS+wKjakqkqgdfsEgTiRZA7v1XW37ZTHdyjufPRZG4MpzxsnQiVvJXvmmivqtfeba7h/q9gDvIpzryhtaZ5nCf+XNBlc+/AMWLbOLh7X1VfO19L/pWNpN5OJ2/ZGudQJ7uFgZo8Vr4KAs1QMdEkx/1N
 oHitrx50
 qaeRc9lNIjCT2XBCeh3Vob1njoWl/h8g0V/TpvUkT6JqGZt8kB3s2D4qo21yqKVK7tAEjwGhHxC8dQi3ZPoP4s9oly3Yj8ltfnplMWOoZXnhtSk/ddyShL79g3tWbix07ks9tVP6hI9LmzaQloGYl4dA5c3ndUHbm73In9EnZohZXPekkzHfdXvcyK/vgXidBkBSrlC6pH8yhOLEdRmlETzGCPW8wdoMZJM45ynlHWQY6ugtLUMHHNzVc1DUOEaxPDlyzHZp1yo58kIg38gYLmLnr6gaSutYAAR+R3jOu/VIRPOFFSPHlfkq6Hl67+k9ivSmcQJfvSbhXYu2f3WzK/FSh7LtICDSMNxtAWhwEDiovLKNQczfa4OmuSb+QFYtOs5m9ynh1u5m0Nfc6koOl3UfjQCJ9a8DPSP0N785MAWSNd8fLF2mjr2DLn7G8z20cdfWpH2/3voasO7zsp6Rosxt29LEmdig+vqktmGvEoHvwXbI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 19:27, Chris Down wrote:
> Hi David,
> 
> David Hildenbrand (Arm) writes:
>> It's absolutely disgusting to leak these KHO details all over the place.
> 
> I think that's fair enough. I have also been having similar thoughts when
> working on the other issue with memtest= [0].
> 
> As an experiment I made for_each_free_mem_range() have the same logic as
> memblock wrt what it will and won't allocate. I think that would fix both
> this and the issue in the other patch I posted (although
> calc_nr_kernel_pages() still wants to count everything, so it would need a
> way to ask for that).
> 
> Mike, would you be open to something like that?
> 
> For 2/3 and 3/3 I'd like to keep cma.c out of it too. hugetlb_cma could
> allocate its area with the HugeTLB memblock allocator and hand it to CMA as
> an already reserved area, which I think is what Mike had in mind in [1].
> Does that sound reasonable?
> 
> However more generally, that only stops the NOPRSRV-only mode in memblock
> from spreading, though. From reading some archaeology, reserving aound the
> preserved memory early (so that memblock needs no mode by the time hugetlb
> allocates) was one of the options when discovery was added [2], and in the
> end flagging the free blocks was considered the lesser headache.
> 
> In general I'd love to hear more of your thoughts. I have a lot of interest
> in improving code and semantics interaction between KHO and mm in general
> :-)

We tolerate a bunch of intrusive hacks in kho code because we are told that "if
you break kho, it doesn't matter, the handful of users will fix kho".

Fair enough, it's some corner-case stuff.

But I won't let core-mm code get nasty because of kho :)

So any way to avoid special kho treatment in core-mm code is aprpeciated.

-- 
Cheers,

David


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C2B0606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOsduwgm
Received: by kanga.kvack.org (Postfix)
	id 3307F6B0804; Thu, 10 Dec 2026 07:24:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 307C56B0805; Thu, 10 Dec 2026 07:24:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D0526B0806; Thu, 10 Dec 2026 07:24:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A160B6B0804
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:24:26 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A9437A8274
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:24:25 +0000 (UTC)
X-FDA: 85527991290.10.DA5E3CE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id EB39980012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:24:23 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QOsduwgm;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905464;
	b=Ller44fw006Mi1+Ye5PgTVT2VhoC3FybbyY3EdyntVVk9u3qb/Yl4qCFKsGcB94O+wN8wM
	rl2pea2Z5kNGsXqh9HTZ8109urKKBe3SQv4JV88tih/Cn2peDaSyNY7+Ht6NWsPMp9wYHG
	imV2l7sOUdu2pgfABD1+v3OZNwwfBcU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905464;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AvSMIWuUTmhVeQKn46f6+EP9+KfIHqaz87DVtfkLZRE=;
	b=a7Empfy3amZ3NyTEHNb8PNA+Qb+7W0jfBOofh3Ovzk0wgB2asOTk8r8oQfZ3N3m6kFXw5Q
	EbfuHU+tJfMqdx5P6yu4klYOe1JWBvzsLjy2GGBTFxw0sxrs+NTK/0wuxdlB0jVQzG9/D1
	Gu5GaU/JEaJgSxYPeSnu6LTIk2TK14s=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QOsduwgm;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CE3F626CE;
	Thu, 10 Dec 2026 12:24:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65E4C1F00936;
	Thu, 10 Dec 2026 12:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905463;
	bh=AvSMIWuUTmhVeQKn46f6+EP9+KfIHqaz87DVtfkLZRE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QOsduwgmIBeJOG0OiZ1vNDCKIWFDW6Oo9KdmXdUiunWvmeeHddG4YhVaHYpK6z1xs
	 SVEsMXl5+HdjwEwX8BJdhOWX1qea+3yxl7qz9v9o0K919r+Hv3vTV+aDf3IVYp1j8N
	 81/qMDB9T1+74hRsciPQer3czykL8sgL+oFQm4U6e+NuXWRZIYfzl7rODEQUuDFHG9
	 Pz3+XNDl9yakgO73wS67gTTU+FZNtRmjCcAv0E7HFEAhhdKtyCNmn0Mf1k0MihhYWj
	 BCY2pVFXH7c0oQmn5M2A9O8/FKmi5n01Ad+9zCBXM9pR+g3rc0vsEnbifxLSaP8IKB
	 GVEAcFTK2DomQ==
Message-ID: <8eb84698-1b67-4dba-86e4-e253aed8682f@kernel.org>
Date: Thu, 10 Dec 2026 13:24:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] (no cover subject)
To: Avi Kivity <avi@lists.scylladb.com>, linux-mm@kvack.org,
 kexec@lists.infradead.org, Alexander Graf <graf@amazon.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Avi Kivity <avi@scylladb.com>
References: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1yws4g77oz71d16rrcy4hx4bregr98u8
X-Rspam-User:
X-Rspamd-Queue-Id: EB39980012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796905463-413764
X-HE-Meta: U2FsdGVkX1/EkeH1sMk68dWf6mAUBg7vDFHv4oCzcZIJpX8V/cCBrKspnEXEPGVSWjMkS624RyU6n+YjS78xLXhuYnN0ZFL4MgTm2Q9hAsjLIw02jIecIAyeracfnuphSRb1BwZ8C6d7czpAKVsApsMLgTo9Ioxi0RR6I4LGarSludFukZt1eGtbcyCe+KpE2TQjJHUplwZ5PGgas/QVijnOhPd9YPSxwLx80qXCr63n1EMDKzYLz1ufA8xOo4GiHaKw98iQhsDjM4q0k8FTbUVcZF81VLc/ZS5ikmShjgjDVq+QGY9dd8toKYeaWdZ0PeRt0TTGY5Jj7RK0OzABAN+cdABvdRB4ooWP8AweawArr+Ulu3yvJSPx7w7msBXOhsoFsYxqHvjGM1UcH0TMSQFa890auxmtj8DiwTgLhQm0Pj5/wqI595Ix5vSzIj5sfdgYObMnVIuObwWC5R1bzT15kMoHc9xDhqv+zTstbMYFxwfUgt+sKXic1Qz0V80YYbrh2xUTDeAQqRZ6eTm8BlkeWszW+CWF+m6r4Po09tDHWw045GJ2OZGgckkNIV6ScK57DXs24GyU9c1dm9SRUb5kOrrQsG4ssEure2lx4SFZ4j94y3HQa26NBvrhQlRWbr+OmIB2sHEm17PdcLFEjmEF5MXl/w13MJEVRDJMDK5OuTirTeRglmBTrPsqPxj1jAz4L5wX3P/zr/TL+o0BTA3GmvD/FzAf1zMZKkyOJiYl2hxMYIrKxv7I4Xow1N4O0BKzkUE7RmP4LVBOHIHqozY9KbN1JWA5ngP6obVMjk6rQFzqdLNFpb8qA6aN4B8WxFVvKRSdCqubAMH0Vg60Bv62aNkCs5PptW8CO2K63sdllbcYAqaC/93sBo+QD1whu8hHkqP0ipBDH4xlisvn64JgaORHr95E8JhSvSpJTbY8IKcLrIsdKs1eH3NUD3xEgEZlnfDPBPWKt24JE5h
 MmtZt9qJ
 hGnsaNTAlIfLA810yV4WZpAn5kIXuOlsVzM+IjtWdO2cIgIcmWJVjsIEgWKp7hP1XRe9QpMYGQcJQZ2gTvaBiY++jhxxpsuhDfx9stqEdcui8YhQLWr93XOX/ZxJaH6WnEimjVR116qiXtiPVz+VSGSiQEptYqSw2jdjrTtkKHQ1qINYqA1ExUZqZjCOLmQepCFLQYIMGqwXk0BBc9/oojpkM/0EkBG7OCWN0kQbgdS1OeGI7w0CNkCGI9GLJxqWp4jJLDFuJHiWNe7RqWlw5ynXD3tQZYtMfI0JMJQeB1lqeI/P/ZO5vJR9Jh2awSWdn3J+R3t2PK8KoyEDSu+mOy2lEwzo/ooVYSoY27Nicq6mXX0ktI7+HcjCCc+0k8J3hl/sefJ6r7XguFveLua4ONOkgtvsJLPFxbt9gTiu0yWU00HjByVKxyoph5qs5luNZio2gH3Kp9T9OTWuFPU45Qt/tk/5hofmNGxIm3uwMcXlrZ1qRaVPcOO0TXaVvGTm3uMVKya2AmnfrV8eUxEezP+Ou0To0bHq+jt57fuR6nOlMysyNOHYmmWZmCyn+2/Q6Jqz8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 13:22, Avi Kivity wrote:
> Changes in v4:
> - replace release_cma_pageblocks(), which took an arbitrary pfn range, with
>   struct cma_pageblocks handles: the page allocator sets up the bootmem
>   areas (cma_pageblocks_init_reserved(), or cma_pageblocks_claim() after a
>   KHO boot), decides then which MAX_PAGE_ORDER chunks can be released, and
>   undoes exactly that in cma_pageblocks_release() (David Hildenbrand)
> - KHO no longer touches zone->cma_pages and totalcma_pages, nor looks for
>   CMA areas inside bootmem
> - retested in a VM with the same scenarios as v3
> - Link to v3: https://lore.kernel.org/r/20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com
> 
> kho: allow disabling at runtime
> 
> KHO requires a bunch of memory to be migrateable. This conflicts with
> applications that preallocate and mlock the majority of system memory;
> they may start, but any reserve they leave for the kernel will be
> shared with this reserved movable memory, and OOM will not be far away.
> 
> Since distributions are moving to default KHO to enabled, add a way
> to back off without resorting to a lengthy system restart.
> 
> This series was developed with the help of an LLM coding assistant
> (Claude Opus 5.5), which drafted code and changelogs, addressed the v2
> review comments, and ran the VM tests described below.

yeah, it was schlopped out too fast. Please stop :(

-- 
Cheers,

David


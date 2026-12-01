Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35D4D606A68A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmtQpmvh
Received: by kanga.kvack.org (Postfix)
	id 3F8BA6B05C9; Tue,  1 Dec 2026 12:43:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A8BD6B0610; Tue,  1 Dec 2026 12:43:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 298A46B060A; Tue,  1 Dec 2026 12:43:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9940E6B067F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:43:56 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 288721A0E78
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:43:56 +0000 (UTC)
X-FDA: 85496137272.17.67FE2A4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 53234140009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:43:54 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lmtQpmvh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147034;
	b=UmguEEL8k/2raQAjTEsZflxbCwOWplFRuTE8bWixsICvvRiO5q1mDWCh8Tt5fuPzf2Zs+y
	UDvVdRiAVOrayvilvatAIhZ0O8VIMiptYoffVL7XdZdKseZPOdy0tZYl3G5FW6rao8w1Sh
	arX83sygFVcr8okPciN185OYRCgWiA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kJC9CGKSQNDc2IQz6BePBShdXX2cmdXHgxd9pbbnP8I=;
	b=2t8UMeHBO6iFot3Y92VQ3ocI64Xv96TGWsNJ6t0gLZFJv+RvICpmKbvrVwpKqnCEFe0xzi
	Cmd0ohweEG2PQOrdYSa9h3oMbrtEE6o+UmO70uxUN7b7xv7x6QJdgf1o5t/J+9zPaU/vcU
	H2Q0bR58QtYBEpYOQNfmh9Hi519vKzA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lmtQpmvh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7B889412A6;
	Tue,  1 Dec 2026 17:43:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0F121F000C1;
	Tue,  1 Dec 2026 17:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147033;
	bh=kJC9CGKSQNDc2IQz6BePBShdXX2cmdXHgxd9pbbnP8I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lmtQpmvhwq9edXxg5EsEMmJHzuZWjjRuC/lt65SwW7nW1MVrZ6MRXxdxN7zRPKK1Z
	 8Pz/QhAYgt2TRPfbtChOt6ogTdNdhpglaBIsiuJNNbJQ5TuoWjhXTSYcf7nio+PVQp
	 HwkGPDA1Q2N/VWWgw3p9367YwBi3XdVADCU+blHYEuXQC6TskttjZHhh0X7MhqMjLI
	 EkZTf95YdMnRkPWt71zCXSuIKZUXfJA6OvTmvZlOG1Y2I7LGKQxTLC5oz3quzaWHYf
	 y/KjES8u101EGAdd34Y/ezqkUFynjrtZWOvULTa9udBTAqpI0Yct9w/2H+ffJ2BFOH
	 iFAMXIubDQZGA==
Message-ID: <16696177-9351-4c36-8f32-23e92c08b736@kernel.org>
Date: Tue, 1 Dec 2026 18:43:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] page_alloc,memcg: add myself as reviewer
To: "Harry Yoo (Meta)" <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 91munzdawshpk4xgwfe86qp5gxmtszuc
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 53234140009
X-HE-Tag: 1796147034-733740
X-HE-Meta: U2FsdGVkX1/5NRsigQUK4dEM5FYmba7UOQR93AfKRSzI4RoMRNgMPqLn62bQVGwc5t7zvku0VFbrYoeeciMeBKX3I5ayh9SKtpLnHhMzw7UThe7RSP78ia/rWpuFKRjkrPB1UhCrevedtCqXK/Bi1N3tLs6stdIIOK8guepb9HPsIadj7QnjEMg0Wsprs0lzCj7HCx5cMUSg1litdN8WjTIsBeVCdOBrMAo1NCr3lmLLyp49RcFJAJfSF8kuXvP9SQdoM7qnwwIBqdwbSlfOljpn5mc3/dV1BgPI0NECffhnix76OohKeyRcsCOqgJxU8IOUqyTmaTT7id1IeJI9AhVw6Gvh0iAwTC2r0Tmw1ON3T7NIPZhGijsv6tTi5vdRHa3+bxLGZ24dSupq4bShGaaE6EHBkkbwWOWdo0EisluNBSMTBQPHktso7s2KfWAOjPEUJ12CpgKddabB29E/88WFTUfWjV8LotpK5KN/vOrO0DIec6yBcIuMa63IdDDb0jP+ogRwtwGWhN/sJhR2sLHxS9RyDXwE+HrGJnDxLMdqQaexoo+uK67s9iAZNLLmC9j5iWsjzU6dzK1ZckmqP0HKWomB6o7Rp51iT9sXMV1M3enMDvRYkQ2+TJl/i5Pma33VEjPjTm2Xv7W0q5b4LvdG5shImre5xnSnJ4C2XUD26RbyKsXkuQe4e3bYhTsBmPpjNaXEDXuDBvGEoQO+bkDQdblJm4K/d8DC32VTC61RSN783q0mem/0vdJiSe/Hvxx29Si5tsCRVZb796d74KSfzZgsJRChAxmVTdm9xsNbnaYbBk+lI9C+KdqLQjfyyN5JXYH8wVbFGZQzG7DFqH+bYVgYb1jmBf5L4en0lKC/6XJ4fase4ZiFIhwjq3X+xmx4mYDAoFmSvQE0iWYhSP/o4+/9E3joL3toPwIp8fnrjDuGQa7kL57cviEAkgzm6PDjhv7DUUNYStiKGHG
 ANtrXDsj
 0GvTE84oymtitsYH7HpCiULmcL5E6doxSv6n1pc3R4nF+MKLSopi5muEGqKXrnjGHTeL5XXMoNgLT1xUX7lm2Vud6X8oeTZEaYyQc1fCDnJ8UnqD5u6Yg7ciSp3P9oRwi/AxNI4ryNFjuuHsk6SHHLBKgWWriF0LOUbx8c10iliO4mfJsUrHcGekMDsSP0Mht5kNjV1veykFakswi7Mz3QODfulHiyUKmMagMNX3qU2+VoO4Re1TN3IcehjffYUAN9lNUB7kQSoPIdG4O8UJXE0gU6u194KD5avvN/W0rA5U11f+Ryt6Fdz534OFYg/XI3jBa2c/41YizOCIoevTbhKXN+yJcUNlNiLDWFG7NQXluz8yOn8Ala+jYtR4USyq8W+sBSWMzbqpcFtBFvs1iQDA/04nieWQVxGcUV7EzwtLIUoV1B+SN6q5UJD30FTK/vB3hHWmlUDh7v7B0UZnFeoLTDxzzTWAhU1vqDWVyAfeaun4pMBKYrZbsk/50NkaQ03LQ6kFWR53X6B4aKf1T6lF0wo5NW/K7BDyajgkHc+cSLy/9evJeAE2R8w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 17:04, Harry Yoo (Meta) wrote:
> Looks like I have decent amount of interest (both personally, and at
> work) and some grasp of the page allocator and the cgroup memory
> controller.
> 
> Let me add myself as a reviewer to help reduce the burden of reviewing
> them. I'm pretty sure I can't review everything as my capacity could
> easily be saturated but guess I should to keep trying ;-)

Great, thanks!

> b4 prep --check complains that I didn't write proper commit descriptions
> but frankly I don't have much to add in the changelog, sorry about that.

Ah well could be also a single patch with the first 2 paragraphs as commit log.

> Thanks!
> 
> ---
> Harry Yoo (Meta) (2):
>       MAINTAINERS: add myself as reviewer for the page allocator
>       MAINTAINERS: add myself as reviewer for memcg

Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

> 
>  MAINTAINERS | 2 ++
>  1 file changed, 2 insertions(+)
> ---
> base-commit: d2e5fd43304200927d92c50ffa8bbe8420753f88
> change-id: 20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-cb44bea67d40
> 
> Best regards,
> --  
> Cheers,
> Harry / Hyeonggon
> 



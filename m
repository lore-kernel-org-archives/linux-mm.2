Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A26A4606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InDC03Ou
Received: by kanga.kvack.org (Postfix)
	id 967026B05B4; Mon,  7 Dec 2026 14:41:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9180C6B05B5; Mon,  7 Dec 2026 14:41:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E2CD6B05B7; Mon,  7 Dec 2026 14:41:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 45D3C6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:41:38 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 687FDA8737
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:41:37 +0000 (UTC)
X-FDA: 85518206634.19.0827DAA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 943311C000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:41:35 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=InDC03Ou;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796672495;
	b=p0EF/oHqoIUrQ3tZqNe9Wnj4oTRrqwwmxJBT21AbfIMAEdgrIBlNRHVJ+7IeMFGlaQ+srw
	GcZ8QPIa8NKyMhQJncKkIpWVfFbI1zkldfEndjfE+nlZheBIH1zHtJGze/L+V3BRhrRKo6
	oeL8ToSLNCTfhVqeemgZebl1K1oyRys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796672495;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oRCGBbIdZSbWl/Yk/JDW8+tYmceBlm9THBfdIaXZbWM=;
	b=VZ+Y8XMaGEh+i9smMcShWahNZDyIuGh0+A0FbjUAJ3wUziL9wkTh8fK1JCv1dcI5O5QOnf
	9G/uUSQgJOEPfrtS/t1tgPOYv268y9kR53vZCFCkjwvMsb68AmgcYyNkcajB4Bf2xJfEI2
	MZ3AwASqgMPL/WZrBpNsqg3UqYtDK3E=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=InDC03Ou;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A343460A4E;
	Mon,  7 Dec 2026 19:41:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2842A1F00936;
	Mon,  7 Dec 2026 19:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672494;
	bh=oRCGBbIdZSbWl/Yk/JDW8+tYmceBlm9THBfdIaXZbWM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=InDC03Ou5KDsCM9XnSn0b3JN6FuSxPalfxGpeevuPSJU3RHLaQWNckXlcu4eqKHfL
	 z/ExLvV0joBECOg8cRpFfOlA5RPpAhJVyQw9t0FvGaYfQhklFxhuLcqjRIuU7SVxAA
	 +iIfFaWoh60MAuyaFRKZ0r9TWLMpNPfnMdmTgavFW+vFvSRKma7e9zoPdWTeLiBAFj
	 5aWiXcDHnwZfNhp7wyhyYTg1gKceEOoQvlVnJMJ//R/U73tisxX3m8mwJx16BcjQDQ
	 ZqbSng6GhIWGG69qXovOVCbzxP1LnDPzIpsw4o1maPkJp6tplMWyKirSNX3cBaU/yb
	 wjRItmMXeiaWw==
Message-ID: <b52515cb-ac07-4cb2-b182-89b01139a006@kernel.org>
Date: Mon, 7 Dec 2026 20:41:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] mm: remove unused vmstat and folio refcount
 helpers
To: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Matthew Wilcox <willy@infradead.org>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261111-unused-sym-core-v2-0-3edc7fb8581f@amd.com>
 <179456369702.3609.11370807693107108517.b4-ty@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179456369702.3609.11370807693107108517.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 943311C000B
X-Stat-Signature: 1h1xoqzeceriofxusb81c4zu5nzzhj54
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796672495-782346
X-HE-Meta: U2FsdGVkX1+MABt6wvx5IrcvWdiZhpablJVi2s0398+jGISkb4y9Z6NTkeVkQUHhOTMw3znu4hdSLCKyQxoY63Lm+vfgiZMSU4Y/qHkoPSCALCHmaLMEqWzWifPtmwdYaE0LV2YBgNrDf72qPJ9EnDhTtQsavGzhyhgxNeF/z1/n4intsvTU74LUJZZqvjGShJS4hrIJZ/NHlAjSstjkqJgIGA0AgZRV3sML0EjfxKvDHVOPtjnxNqbf+fzx2nPOI5yk9FWhzUH86IkmchmGnJiUIiQyTckF6CKgQ9QOq0P5FewXBH8gBQiQAegdrMMGI/51+1rC4Kb2s8hNBPK18K1EmxYE14fhW/YJlGLoA3e5tvWrAC2n10Kcs88dN32gFHv4DGfhwmKBRXN+0Clu9xDwxmXQWhDcOji4RktII5iUqkW0yw2WJopP+49tVZaEQaOPFR9LnQejarpFFV1jAN+Gjo1qVYo3cV3lDFPnrOtPqoXrqRapi9jb7aC6WQhC0QG8Rgok+0Q5JOgJIFo+wn3DnDG15xgLvET6Kob6ucb1yVLe/tYy5tpeayX1PSRbkoxy76laBIuiEzZkmGIl9FZ6aRglfyO3fJc/6NxlfEsQAjiuyoeL18s5tFBYZY2UOFPn+VOOGtmz6uA0Pj/Byut6DTJ2y+xa6OS2u5V3/NItYxCUfEl5ktdfjHWfMIJN8E46dhFeW7KOve9A05gtkQJQuhAI75bcR8dgYP4eBxuQLAk0ivVolopXJjFjmFUri+Acxqo72bvsq3jyvTIO21jleacZbD+Fg/2pwJdztHVaqvMvjJ9JOd29jqBZeyb5h6hS/w8+raLlgs+FYje9OMNqIYat2bpLEvffUqBGEzUi67WQvvuCpCctgePbcw78t5xKPbGe3Hbn18VZTdfCCLFOY2wlsAPJ8AtghCo0n4vcSQ6Vzu+ERq5LsebrtDY34Xqq73AET8hcrJbEMjD
 XWa31Hee
 t3CMOKRBjpIXwTthlbeNYSbzJ0yi9D5UHMRSPL5Z4OBdtTdfciGsT69iF2M0YwUncsiNvn1EN9NouEIvpcEsMvdzi3Lg8iQe89bqlEOlhhjHOyNNKTcIg7T3myTMWXr34QYhxWdo7NWQhjtyUssxkwsGUbIHLGYKUVv8TiMuh/cidXut2hgIsx0PPk0qmFtA2FfaMkLI4stNciqqf6PeMP6NBCsxp5IL93JZ4R3jgRae5zacW94wt82M027S1fk1dZskyCukrOhCs0H0/hsvkzVh8QH2HLWRv3OjqY1nKYanUgLxJMmgOIwM6kLvC8m7NAeyx/KMZnecmYayQqnHUj+Y8W3uvK7vM3M3j50D85MkVlwCU77v2wNBzASejktSsLsFfeV2jbhswi8MdZsvrDV/P7AVh8FzarUQF070W1drsBKH/QIFI744FxKVKt6TyFzEQJS9I8ureE1VQQe1ymWKPFL5/zKAKkalAOAFe0hunLWOAgewAY0hnlq2VbOcI4YJ1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/13/26 10:54, David Hildenbrand wrote:
> On Wed, 11 Nov 2026 03:34:32 +0000, Shivank Garg wrote:
>> This series removes ten static inline helpers from
>> include/linux/vmstat.h and include/linux/page_ref.h that have no users
>> left anywhere in the tree.
>>
>> I found them with the kunused scripts [1], which I wrote with LLM's help.
>> The v1 cover letter [2] has more details on the scripts and how LLM was
>> used.
>>
>> [...]
> 
> Applied, thanks!
> 
> tree: mm/core.git
> branch: core-7.5.misc
> 
> Applied patches will appear soon in mm-next, followed by linux-next.
> 
> Please report any outstanding bugs that were missed during review, so we
> can either drop the patch series or decide how to fix it up.
> 
> It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
> though the patches have already been applied. If possible, patch trailers
> will be updated.
> 
> Note that commit hashes shown below are subject to change due to rebase,
> trailer updates or similar. Further, this is not a guarantee that the
> patches will go upstream. If in doubt, please check the listed branch.
> 
> [1/2] mm/vmstat: remove unused folio stat helpers
>       https://git.kernel.org/mm/core/c/b5466234
> [2/2] mm: remove unused folio refcount helpers
>       https://git.kernel.org/mm/core/c/7b474ef2
> 

Dropped for now by Willy's request.

-- 
Cheers,

David


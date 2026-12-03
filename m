Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B3AD606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOtw5SKI
Received: by kanga.kvack.org (Postfix)
	id 143206B05B5; Thu,  3 Dec 2026 03:31:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F44E6B05B7; Thu,  3 Dec 2026 03:31:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFDBB6B05B8; Thu,  3 Dec 2026 03:31:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 22BFA6B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:31:17 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D6410C05E8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:31:15 +0000 (UTC)
X-FDA: 85502002110.20.6ADB96F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2475E20004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:31:14 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cOtw5SKI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796286674;
	b=dQsLpMvE+tEcZ/oC9WUY+Ivf/q+fX12L93obi5J6Q28zi4VQ4AAr4GcrlO2iwiL2AeDPBQ
	bCVXN3OYIMoSzQNAPWrL9507l8NDOuR6epen2M7ZswZFPpySnExQiCWVzh8Br/PBj2gJaO
	EV9RvVd1343fW+z7uy9MpU1tMPcfOM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796286674;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xXc4Zttg/dpPwf1RUHTnIHXI6IaiTa+3GCvqII4jSos=;
	b=ewZwesJGbnaXby7sMZGsBHt/FxqCVfpNvEB9O+hZkbkIMC2ubJD+AMsJThI6Gp6W2lSxDK
	UdbjjSPpBP5VnF6cmczNyGLz1wkj5WX0gwyplxwN4gz/3RgPCIBtYAlVCWo9wYNEis+hJb
	QCXaDOQJ//d9TzYSkHmDqXpL+l25FaE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cOtw5SKI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 94CCC60D79;
	Thu,  3 Dec 2026 08:31:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33ED91F00893;
	Thu,  3 Dec 2026 08:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286673;
	bh=xXc4Zttg/dpPwf1RUHTnIHXI6IaiTa+3GCvqII4jSos=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cOtw5SKI80k3o2l/JK6Qd3fM1TXxl6M/kAhYWydLl12MSkGxqnOudWc2Kh9dP3LYs
	 A2db7ucxRonefq8QBO3Yhri7cjEw3Howwo3PSHxXYpuWUnkdl+yab8EVBahx/hhd8m
	 evS3C1PsTYJY+4d22iaIb6ac2nyv8j7BQ4CYUjLBf3LesTFKHg1vS4CdE7c9PIGC7Y
	 JPXUyez1k12ZlpZho2PELWkJKYD9/fNXcDYQ5dszxv1fsV5YhndniRw/JYvuBBhi4e
	 KDd/UFJ7ZHLwC5NkxIlhs5KIq9P0jzVUozyrEq+rr5HxoOnI+0OMrfspwTTvywRSQh
	 QdrghOocVUl4w==
Message-ID: <cd1dc451-84ad-4abf-89b3-2571470838b0@kernel.org>
Date: Thu, 3 Dec 2026 09:31:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: use softleaf_migration_mkreadable() in
 change_protection()
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Tal Zussman <tz2294@columbia.edu>
References: <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: f8jsjrfjqqnnr4pqai7zwwjxagaczqmd
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 2475E20004
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796286674-716978
X-HE-Meta: U2FsdGVkX1+UHiH5GfDXbLfCkBB91XhcA9oaCv0oLsdTDOmKBmIflB3qRWY6J1AxsMLURcoJcgGnqryXUQFX9mSmNbKHhUY1KsDBFuGYGC6FcECVbq5IXcnmscZ6CVLz/bMHO/lyRrDy83FddRSFnA0AwqRpE9GjCj+v4nxYLQ91c+EoMYa6nqfadI1cZg1hz+viDp0RVRA2x92bRskBO3MDf5rS1XRcG8XenrDyjn4uWAVrO9hIJpeojDyjjd979x9qQ9Bn4FDdGNl4AsamhN3uaJuJwmyRWRkOOgq1c3yfq5Ai5QK9Yjmgz9D6IdZEa+z0Uexii022gRYsD3X3X6E693NHVspugHlxoJAE8rYmri3JZMS83HbGh3kHOX13XlhyabAVqCWpn3bzYD6ditzWh/frT4PlYnjSm3JLzKwBPpYzPNd8QtqLxMUPRDPDozSrJmJMEK7LCv+cXKTQDjtWDNwkV491V8gd9AlvS2pG3RaFAm9wkbTqrrfK8iezEednwsAF3nxCJ9HfjaD6sx1U1wuusfbYlu8u0j7ErXBOU01r0mEx2Oj8C22pffAWwFzo6lxMpln5CVBoC8hFatDydGI4LU8TkU+qZY2RvQBcQlNsRqDO+kWdQzzMUfwv/mgrz0jpTKo2TV0jaMgJrnF1DjHAlPDRqIAq8ugHMuR32xrx6JpF48W/96UxTJfbiUPAnYvIK//rGGx3UrINQsQvwKNr/ebo4p5ERYrrRVlhFPmlDmZ19xqAaF4C1gv/hABT2gb6rXftzs+zi4uqvMZfAaOIGTVb7Uh8g1oFQHgZqDq3invmJo0TYhKraF8IKlYEakvpOIgCSEVjAZIHWW+TQAEBnFvhiTDUbrGH8rbFYOmn/G7buCHaCURZsvMwFw6ek3G7sLihY+kohsxtW3zjxW4v5wK4OtkOcSka2kwycPy6aWhD/T42T/kMUKG0lq9G8/gpPs6VEJ9qCE9
 uaup8B4w
 kr+X14qj8A166c8KXqx+WJsLI84WTK4BRJl0EgVNdRz6/B2dLFT6MsHuXXEmjOKhEZ3VfEL7fNUcl0Fl6UcQazEAHydexo7ddmP0SCKP1fjXo0C1CqfDZAdu+qmXRi6Zd84ee6UH+ZBrYLSzhdjsaqzJ5ZpCngLn+HXwBqyrDIWGoHnGKV16CpHXFKvsl2IsGoMC1+UvmLyu7WbbDgnWdhqa2VDybowcYpVxqvDyBC0+wBLWbeXze7h3Od25SJnwXq1E4pCKVzscDzquMwjpMacwJt0z0JiZ2A0BgXe2fSKJFrf1qIZJOAlAHW+c/G6TGs5FfyrwAo/HQWn46EKBanAk1qeYW/1xhEgoW3wNLOjNMX9RiqP6mKCOmIkRSI4V0i7NEe2pQ1MvaUt2/yEBEg3pyN7gyOk8iMnbxfxgPNGTVsOfkZNZ646L5IvkT8xLuTHEzc7hDjMBVZK2jL1wNC+4aSDYSP73Q9EOaW9NMoV6HgmbuShcUIDaGZrRc2a8eMaFwunIfBEj7GTF3g2T+VZzye7rUoom4qUjB3rZsmbHmgLM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 05:59, Chris Down wrote:
> change_protection() downgrades a writable migration entry to a readable
> one in change_softleaf_pte(), change_non_present_huge_pmd() and
> hugetlb_change_protection(). Each of them open codes the same choice:
> the new entry is readable exclusive if the folio is anonymous, since a
> writable anon migration entry implies AnonExclusive, and plain readable
> otherwise.
> 
> PAGEMAP_SCAN's write-protect path needed the same downgrade, so
> softleaf_migration_mkreadable() was added to leafops.h for it. Let's use
> it in change_protection() too. Each site still handles the soft-dirty
> and uffd bits itself as before. hugetlb_change_protection() only looked
> up the folio for this choice, so its local goes away.
> 
> The other places that choose between readable exclusive and readable
> migration entries, such as try_to_migrate_one() and
> __split_huge_pmd_locked(), carry over the exclusive state of the page or
> of the old entry rather than downgrade a writable one, so they are left
> alone.
> 
> No functional change intended.
> 
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  mm/huge_memory.c | 7 +------
>  mm/hugetlb.c     | 8 +-------
>  mm/mprotect.c    | 7 +------
>  3 files changed, 3 insertions(+), 19 deletions(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 4fc888ddfb69..ce028838bdba 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -2704,16 +2704,11 @@ static void change_non_present_huge_pmd(struct mm_struct *mm,
>  
>  	VM_WARN_ON(!pmd_is_valid_softleaf(*pmd));
>  	if (softleaf_is_migration_write(entry)) {
> -		const struct folio *folio = softleaf_to_folio(entry);
> -
>  		/*
>  		 * A protection check is difficult so
>  		 * just be safe and disable write
>  		 */
> -		if (folio_test_anon(folio))
> -			entry = make_readable_exclusive_migration_entry(swp_offset(entry));
> -		else
> -			entry = make_readable_migration_entry(swp_offset(entry));
> +		entry = softleaf_migration_mkreadable(entry);

softleaf_migration_mkreadable is not upstream yet, so this change best goes
through Andrew's tree.

-- 
Cheers,

David


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69E70606A33C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aStGSPWA
Received: by kanga.kvack.org (Postfix)
	id 4090F6B00EF; Mon, 14 Dec 2026 16:43:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C8386B05B3; Mon, 14 Dec 2026 16:43:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B84B6B05B4; Mon, 14 Dec 2026 16:43:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id ACFE16B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:43:05 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EC8B3C052A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:43:04 +0000 (UTC)
X-FDA: 85543914288.23.9D78082
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 079B31C0012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:43:02 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aStGSPWA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797284583;
	b=G0g7qigIL2TP5CuaFE4XWn/2zwCJbXDiiH8OLklh4t8Y/2pvBqVXjRWDIhAH/BIsdW+U6k
	c9lNbaEmmw70ljCgInT+O2jlIHAki1S4KvmsdQf4vYzR3g67ut2SPKDbtasLHyiciBLjbq
	zEoEHWHVKL9GuOYDtDjN+cLmBN0Vy6E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797284583;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5eJDFayXyVJMYTOAh0llPFrOQbnGOkydOiPwacqNnIg=;
	b=8EI3Y7Z05aqFxpHK5ZPpkQGD4niS6WuhyFm396vyqAfY0Rjuk9Az6fjYHv6Ooyo/2NyKEk
	DkgjpB2StXqQePVIICOfSynI+Ca8l6L0oDPh8n0FXHIA85NEvjM1nuagNQHQFon8B/xAnJ
	PH0W+Zio3ahjSqt+FHfIdP5gia0Jf7w=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aStGSPWA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB77A42B0E;
	Mon, 14 Dec 2026 21:43:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73751F00936;
	Mon, 14 Dec 2026 21:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284581;
	bh=5eJDFayXyVJMYTOAh0llPFrOQbnGOkydOiPwacqNnIg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aStGSPWAaBbHgpGTGKC5hqCoC/y8zhP5yoScDoEmEtVOnrOSCQhck8J3tSlxfwiXo
	 OM0oRlAEStrsSwF1BkNbeu8e7z7pZBILsbMlt3+shMUdQHV32ZWTtuzQls5Gk6TrRo
	 jCiv+W3st4YjChulxGroUQmh07rgfaAeiN/WnPtQFsPwO0EFyezr4azmM3kL6oNbpF
	 ZSaU8NyScQCzHFSomEFKYbrFpSc14WuZRJWA2KyyXeOR6SbtZdpdIHXZ2Y3f4rhPl6
	 0oFqlLCRus/peM1EiiGfrNThkwYHVnKxKfkK2EBQMSQI5tqUqRMXmSI6DnTFrVnsdM
	 nq4eibA4TmBqg==
Message-ID: <814a668e-38b9-48da-be78-fe3cf2641633@kernel.org>
Date: Mon, 14 Dec 2026 22:42:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] userfaultfd: keep clean THPs clean in UFFDIO_MOVE
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
 <20261213-fixes-uffd-move-v1-1-41bf8de56e45@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261213-fixes-uffd-move-v1-1-41bf8de56e45@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xnbtuztxgnsxciozox794cn9cnmsfc54
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 079B31C0012
X-HE-Tag: 1797284582-141562
X-HE-Meta: U2FsdGVkX19CAxP7Hosqgs8bqsuzJUR/LYkQ+4/yo72oDYNYvIlJTIDhCiswo7WqfzoS1byyJv1zcUgW0sROjbl/YQ0tiXVG/EHn5INBDXxhVVzWFJCiWJkEBZipBANPdtS9lE0fe6NvOoVIW9AaZcBJDUP71eUKcSY85MOYC8VSbSSNLz7CC+2WtPv09pYiKL45dK0Blg8KP37bdGsHemjqHuPLa98ZgbcTUFP+KBffhH6zFlgIGQ5uPQ8eZ1j3E+7tK9lr4zQOZvwWK9OAPdfZY6VeSlZPMFpnALrFbvstyrATaUbdmDhkSGXLAIMciJs8kdPXKnoASajrWd1qesFOhhujoTPBZQ51jetC5A8XGfKFP75boL6Qj3/HbSTVeMBVS9KBe376Ln7p7cVdkar+MU/fXxpQmTAO2I/83AF3b6JmF+AkuaOyLkE+ljC+64u6p1VgWk6aMln1r+PFFHzOFBin5DIH9l4GTgYlN3yMCHkzzbTIXDuwZyGfi2QETImc34NjuGaFO18rcNwHNwAiTfMozKGeGjMm47N+taaFCfl0mRq6Yhr5btQRk77QEhPo88YSRsa4Lxx+BKoDhQdyrM649IPvrDi6ENTw4hn4jK5Byyt60wDxv219JRTnSyKUuR095NBQ28bY87DmmXjeRXoiKdZFxaOTx68xMYJ70VcpmTgMaJtCdK4rrVU4Z8HO3nAbw2SV4fwmTaZosfykdOYANtkUvmKSUCuCYNuY2UGF1SjAmzxXidEBFQfiINi6LaVs3IZ4e1fc0Qsjyufj6G5sQJ3dLUgVD+lRnuf31YKJM5l60byKqDLwd2aVbnUIWQGWfSOzlbSKBDh0HgfiYGdeGjzmZHO2hNsXADehBrlT04gcwHx+9YTq98YA6QxUZ+ETa9V5z/hzQovroOnX9ITmtV8DCmq2bgkhLye7bTx1e5G19+A9s9KaMio8ghvjEGkaPHG6WEdadqM
 6QYaZu7U
 hzKOfjWzcWxetGZQfDUISrrBtvnAA9JL++zk+FGXIu1Lu6+7Z//cZqmKp30XQCkixIRF9D2DBHNY+DccO394B0R0WSaJfKTJRoO9a5yVjSdOsSMcC5MHVEBx0mcxCAXmqlJNk6XZUQdzvmk5B0QFZrEonzjvfIxjXJx848Qa3rv6/FMxHalQXLwWlX0BwPisO+ji6EfJxUJdMlONnD7LtYVWBKwGZ95FU1klh4njF6DJ+v9BigJDOC8IaLIn8PjAALmlYphxKlQzzEEjA+WNhHkeXfMJwEZBmlpl52KC65W3OlgBqR/E00teK9/9nh+WCPznXa9xA27T5RnbyK+HMbLQ3+LTWYYG6qdZiIXZvAiFPDwP/4dZu5t/hKzP7oLSln4hEuo6UGjX2hHnnP/nr7DGDVqkk5LLc6w7x3O5BjspTVdjslBJNilDDz+6/DmRg/5zNVTAE7mciEx4Yv9r2Io7I3zmQa/NCrre+L0Ljaet0Qk/CywnE0BeuyGxLtwBzb91SVOpDhz5O5t6kufR43HSvo6TmO5asBrPQ45zUc8RL0mtpMxh/ypIUawYnINAzxckIZjqjNELiSzpZJHXTxJzsIqbq7zQ09/5aCMDJz8tDP/g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 10:39, Mike Rapoport (Microsoft) wrote:
> Since commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for
> both present and swap pte") UFFDIO_MOVE keeps the dirty bit of moved PTEs,
> but move_pages_huge_pmd() still marks every moved THP dirty. It follows a
> comment about mremap() that is not true: move_huge_pmd() keeps the PMD as
> is.
> 
> A THP is clean after MADV_FREE. If it is moved before anybody writes to it,
> the destination PMD becomes dirty and the THP is no longer lazyfree.
> 
> Reclaim then swaps the THP out or keeps it instead of discarding it, and
> smaps shows it as Private_Dirty rather than LazyFree.
> 
> Keep the dirty bit of the source PMD, like move_present_ptes() does for
> PTEs.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-de372846-99e0-49f6-856e-afb1e25d81df
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  mm/huge_memory.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 15acb509d3e46..5c5201d590188 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -2983,8 +2983,9 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
>  		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
>  
>  		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
> -		/* Follow mremap() behavior and treat the entry dirty after the move */
> -		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
> +		if (pmd_dirty(src_pmdval))
> +			_dst_pmd = pmd_mkdirty(_dst_pmd);
> +		_dst_pmd = pmd_mkwrite(_dst_pmd, dst_vma);

Yeah, softdirty is handled correctly below

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David


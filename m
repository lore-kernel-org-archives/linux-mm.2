Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28297606A696
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyX6+Peg
Received: by kanga.kvack.org (Postfix)
	id 1D4F16B05B7; Wed, 16 Dec 2026 15:31:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1ABAF6B05B8; Wed, 16 Dec 2026 15:31:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C1576B05B9; Wed, 16 Dec 2026 15:31:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CDB286B05B7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:31:12 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4FC71A0BB0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:31:12 +0000 (UTC)
X-FDA: 85550990784.20.D1CB9B7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 64D6F100014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:31:10 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XyX6+Peg;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797453070;
	b=nBsFFimmaE8ATPUiSsgZLuZkN7IkMOwerpm/nnrQpP+vtIOMezRhqE7qZgINdTNbAw9ZA5
	zWkP9NHZO7zrGTDHcdKlcWZEThA9wO4NLX0M2QauDNAVlRbReKa706xCXsFO2wKiw/OUxe
	fKSP3KMe+wepb6YNYGhh50O2cZsledA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797453070;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DQJmQAVtu23WCwopBu6ZbR4JXZluJ1FMK4yYAyMBEMQ=;
	b=n0733rnAxvlOInUyX4lHCaV+3k5m5GU5V6s4M9r4qeM7pbk6CsFBCmehX2TvQdM3cg2QAS
	3TmcwMehdoBvGZ5yYRtv3dlVuKqmB9+oSHNdpnWsQoBeM8uM5Ei6t1kXwMPzFt5LmubGLo
	6UHpPnJocv2iukcpfZA9EY1FmO4Qbhc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XyX6+Peg;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B034143A12;
	Wed, 16 Dec 2026 20:31:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13681F00936;
	Wed, 16 Dec 2026 20:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453069;
	bh=DQJmQAVtu23WCwopBu6ZbR4JXZluJ1FMK4yYAyMBEMQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XyX6+PegTuwQg3bPJ9l4ZLXM1Lq3GIH25+jqScYcMhNPbO+rzpY6sCUaEtPXOq15R
	 8xgpuHuqgeBmBd+CFgi94Mc5vtv74ToMeMNTqtA2kLKgXYKa6rGToZOXzZ4F8cspeJ
	 R10OTApyaGBlTqvaYoe6V1+C3rieKYUT32MqouQYu5zqke8YMj4+syBB+0uXsZuEnf
	 5w1MOX0qM9nfvaeEuYTqUEOwc1p6wSsoZPqGtd03YSAFi/7NJeg4UPnLfDZI6xJIoj
	 rK6o7QD+Dp9x8P6lAPdGcVc9aYaqLikq81lKs+yGZwklfq2RrO8jwsVzIsB73h8bCm
	 Pt+6A97ZSWO7A==
Message-ID: <1e82acdf-63fc-43ce-b57e-ba9022a0b9a3@kernel.org>
Date: Wed, 16 Dec 2026 21:31:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Hugh Dickins
 <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hang Zhengyang <hang.zhengyang1010@gmail.com>,
 stable@vger.kernel.org, Rik van Riel <riel@surriel.com>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 64D6F100014
X-Rspam-User:
X-Stat-Signature: t4rfqa43ik68bs7hfm53pde8r7pzm8dz
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797453070-962525
X-HE-Meta: U2FsdGVkX199jNwCkFd8ScNNsSkyNrMJW19jQOU8FFCH4YT+3vXmsTWml2Z99Syd4bQqu+PqyNaB6E8MftemUqr8zYQKYyW+Hmts22RvW2LZqGn6W2L3kkECcLn+eV2J7+29O/2yHnPIwaguko/tKAAB3MmNXLiiGsIO763eiGGvyUmdo5kJlQs/aDoqJWbTdoKF0l0gfUe59/gUNQIPO2gjdN7UXpYawNwfV8S3T/RbUByfJH96Zm7iA4Xo7ZnMUFsNVdFgwrb8/MWo5EWnYWwXbtiSLbp5Gg7Tq5dHRmgZMql7DSoK1XU7vZfVcdQFBA/18YzxcfeWnn5zMSDNRRsQUhvttqIkHDmVd26imDsDNxqz9ERIUYbn3q1Xaaff6hDt5HT4xdUUVQ165JgyI1XJzNd/3Q3LjLZ2CRHoXUT2hICfo3sKzS+27168/H05wyKUWwRkJx4Dvs8/q/YlEwc1kxU7nbMFRJHqzQDWWo4jehwWlvbvoVpIheNYXDYF/RuycVL299mjeHuRrorNR7v+2N3sEBpFupPEOUIH01Xn8DZ295goLPkNGPqNJnHIJ2ENpripWXFDrzQka8KUNQORcBjtFJfX+X8u+5N5aFZmeEYYkpGCCsh5lnS+JOLN3MEgV4w31nSs6EqOuNVK683tUStCziEK/edKxu6WeRSrcwP96+vcGlzpLx+ZZ4uZpotYerJvElXbGHit3Pxd3Cko7u1mP3GsCdMDFYpJyXDpMg7X6jrS2H7pWzCqbADQlZF3DThLw6pcZ5bxQJPyRRNck0MFRCA11MMuub5GP9ZHC6rGnJdDUoz4/sQUlafYffG8PJe0ysNLxC0+a/W3RujoVRvoSElbl1g7mq94/FDruJxCCSSqnctC0JQfxSb7SKiEJ/CABsv2U4+pWIsTj2o6rqh7BO/fb3WEGSAJxiedz8NiqwlYBxO2kPBWCAzw1t5GZLTNScS2uuynaEG
 ACrJ8pqp
 sTCbkNuMKrHYvLQKjtWj4r+GAQU1ejvOVZjc+ibV80r9QbqTCOYAnXVr1uSEaWb5m1Y1A0RUEN7z98tkEa1KiSN6RjDqEyBqk0U3yUA09H1G2gk1f+FmMbb5/ioJY2DFitEcWnk5oEbHusGDWK9L9sUCzRekvfDbnPkS7DMZ3LvtalCE/NALHxKrMzOlHSagQ1BXuLEO/8IbPKkdUPsHqiHHf2lnWG/NOkILJIS68FotU8C7hBH+3Xerusn1YUo3oMfgD216v1XkDy72A5GeyHsOK2CYgCbNFJgy/FDzm6axsKaGFtdItGgh+oDDsCAI4kJAi0HTZ5fRFSpBujeI+DIXXAf5Vp7RycbLUfmkV6XdFvlJATGoG7hvOhrUENJna+ur4prKBRHp2f6rd1C8DVUb1M56WXEuziUdPC1HTfNjtQxmmCH1THTjMGcNskWq94vcEin8odZm0dl2AQSGccQPG+z2yt77XRSYzuztIgK8SxIA9cReSB/2cTbhgD72npBJ7QlyHWvry7ewfoy5HMuUpohFpm3nPfHDOg0oJt3vePcQP22VVmm9XqM7ATSrczds7l7RVk8Cd0VhIHAFz58cVGvzPazn82bqjFASz1AUoa7gYTmW1Tjaw4ERWpf52rKnfCq2BwnFUaIyqvTknPhPZ+IrBzBbkn0NN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 17:46, Lorenzo Stoakes (ARM) wrote:
> A swapped out large shmem folio is stored in the page cache as a single
> multi-index entry, which however contains the swap entry of its first page
> only.
> 
> mincore_page() as a result incorrectly looks up this entry for every page
> in the folio's range and checks the swap cache for the first entry only,
> thus misreporting residency.
> 
> This is an issue as the swap cache may contain only some of the folio's
> pages if it is partially swapped in.
> 
> For instance, madvise(..., MADV_WILLNEED) could read in only the first page
> of a folio, after which mincore() reports the entire range as resident.
> 
> Fix this by introducing shmem_swap_entry() and using it in mincore_page().
> 
> This function looks up the entry and its order under the i_pages lock and
> offsets the swap entry to that of the page at the specified index.
> 
> While here, de-duplicate shmem swap sub-entry lookup with
> shmem_swapin_folio() in shmem_swap_sub_entry().
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> Cc: stable@vger.kernel.org
> Reviewed-by: Rik van Riel <riel@surriel.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
> v2:
> * Factored out a helper for offsetting into a large swap entry and used it in
>   shmem_swapin_folio(), as per Baolin.
> * Collected Rik's Reviewed-by, thanks.
> 
> v1:
> https://lore.kernel.org/r/20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org
> ---
>  include/linux/shmem_fs.h |  1 +
>  mm/mincore.c             |  5 +++-
>  mm/shmem.c               | 66 ++++++++++++++++++++++++++++++++++++++++++++----

This is ... mostly shmem.

So I will take this through core.git ... once we approach the new year :)

-- 
Cheers,

David


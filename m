Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5114606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2himrIp
Received: by kanga.kvack.org (Postfix)
	id A52CC6B05CC; Wed,  2 Dec 2026 11:31:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A02B26B061F; Wed,  2 Dec 2026 11:31:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A3306B061C; Wed,  2 Dec 2026 11:31:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6B3626B05CC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:31:07 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E6FAE1203AC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:06 +0000 (UTC)
X-FDA: 85499582532.02.AA2BD8B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 32C1320011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:04 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f2himrIp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796229065;
	b=x2g5cfMFG/VncWKdw3VJ5GvNr6oMH3wA+j+aW1PsohnxqWATE3jlCaciqSxvke2G81gTlj
	oPdoYrC7yZKi5YyCEsB5IfnalCYGb7nsgUksbenROlXHiTZ7UpKD2QzQC9EHbEyb7qnNSf
	b4I3qCTEXYvqNy9Ld3P/zsNN1ZOa8qw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229065;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zdv95RHbLZ+9jKO31idgsveC7Jg4CcV688aeIvKq+7o=;
	b=3rnnfPmSCd1LvUkGLlb9/Tc7DAEGjkOGTbcgXbot286aRNZDv6MVQiWiO1ySjdqmvOn6xr
	njOrQVQCt1O94zd9DbsBzw4OxsSY7YA12IW7rM1IYjjCoZxgX6Xmyoe3k1P+evOiJHOVnV
	ddhi927J12E42rgG2e5i2miBMBJll7c=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f2himrIp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5BF2041F53;
	Wed,  2 Dec 2026 16:31:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901D01F00930;
	Wed,  2 Dec 2026 16:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229063;
	bh=Zdv95RHbLZ+9jKO31idgsveC7Jg4CcV688aeIvKq+7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f2himrIp5jegCTvXVVMgAhzqSOh8+u2CeW6J7RUirALNC3nicMPoV5ywqwXsi7JnV
	 /qBr37eA04zK6i03v+JP5FF/LFP2RgbIFLxphbDtWUn/RYyjk1XI/0RR0S5DJAzY4o
	 lYMP++yuCh2tr8+qp1uogpRCO6jPx3fw4gRRKLuSCuZWK1Hi7IQatez9aXfrTP+dnQ
	 ybrHYfHOg1vweDcSDoNNBgUeO4R17n0R4t2CB6rTi9nyoSgfy6u7psHgZWGJ3AwkxG
	 pN1EuQKw6HYy7eQ3fjv2BI2iIdqJMJ8OX10rvEiV5HfiqPIZzjTCqQ0i9m6Ne/HqW4
	 4kOJyOCoUClcg==
Message-ID: <sashiko-outbox-246219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] mm, oom: add rcu_barrier before hiding victim
 from the oom killer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>
Cc: "David Rientjes" <rientjes@google.com>, "Ben Gardon" <bgardon@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, mhocko@suse.com, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261202095450.296675-10-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-10-mhocko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:31:03 +0000
X-Stat-Signature: eqbxib7s317gfbcsch3pqez8idxkhhrr
X-Rspam-User:
X-Rspamd-Queue-Id: 32C1320011
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796229064-895519
X-HE-Meta: U2FsdGVkX1/+2gBLOQjq+kZoTJVe0JMoZQaZCa2Re+6Iv3X6wMaqL0sF54zt+xbstqB/qK7dgb05/xq2EjLa5mboLcEPi+91r+ENr+nITw03WG4CquNLO0dcd3iDsfB/nQG3qGy/KBB5wgs2o1JfuIr6FqX7AALUEySgigepa3yELgRapiOQPI0oORcigzp0i8+EiGr+eUTyFZXmTSKmDUPM0ZT9MfzKepaAllxpORe5RvPwSisBKW39sWwBNqs8IjB4kAmwt+Vx4LkkyWws7Qes5KMoLZyQ4U0WxfDmH3pFgFXLFqHxSfleFfMQNMT1nFw099SCexMLFrGN/Qs/4e/Sw8usJVrxeFh0D6W6epHTQfpdyIN8TfpGvYLY3+SHZT7cTmvMDyBf6G9UdOMaPqQzY9hdyYMT69WiCAv40TzF9Dt2xlewAAdUikc1YWuWGFDPfyPrnBQ+h4Pt+YeOokoorrXJTIUvAKD5pYcIYO8MtwzS8X89e4DMOKXgvs6ODrH8tTzAAQYqLQv1R7s0eFfhWVrE4BYnPTlEIPCQuDN3B65x/FZss1Y76+6aKsVc6+yiYPCmbBI8jc7jIDIKLE65dvQqFubSP0NQ+ZNyFmHky9rXaKCHaS5rDuiZ4WxjwLrzbniN9+nq2cF2kJkBfHZ/QoSS7oRqBVGkXfgvHmgXBoDvTv/M5zTB0rsLtecFyLcnQEji3LHbvcDLQT26pe4lc5L7YsFPWLY02WJ+20XP9vCbi+A3yoM0WEdHL7RY+NCjbkr6sV+dQ4b/dNzNIhQxocd58isIv3yO8L1QYGfhnuYAfqkYR0tkYBpG9b0XMkJHPHhvXabXAGA8NVKrbpb0dYw7SSgaDBlhOV+k6D7S28Vv0PtOJQg0MrrC0Pj+mc8E1ViG3fPk16HojxvphaGMtInK1qdOrt1OKlQwM/tS6H5Yf6ZrAOA3siPmMtMEKk56iCULwAvCq3/09GC
 km6zdIWK
 NTN9CMkfcmlvpph1mHSizqJbjs1cAKD4RO/W7//uSeNkW0WXyar/MQGswD51wdxI3BSOyd2twD2SUKhhlY089+vGkwlvFFwGv3uSjTbx4bPd2WJA5/evgUoSw5ZWOfVBsAQxfNIqNqAiqdEk/fKCcnXO1CdZMSFpcjyO6XUSGlCTbzpuvBrWQDgTbdqwEpFnynLPPwZ5qz94czSAekYvE7UG0dRFoHVIAo7J937E9Jly4Fb3h0EOspt1xwVlRwwyLDTuHyp7UOUo1t6xowAqdxlf3zmLmoRif6+alDHd+HBUHC1/RDnq54AEyVoKgJUdvsA+1xxzK3v2SmBoa1eoma3cCU4ot4ffOVqST223SoV1RIku1bi0KU7d9JaHHRpr8nGM4YnefMOHMcWmY0GND1fYrDsh9Kqk3jIBAWEDOCssDr/E7VeQrCvpjz2HGXFAwEz2sEevOkL/SWxT3g0chizFz4325j1DOggS/XvWztPhgpVLujp+YiwID16UbqrXS9imDBtNcSLynY11kMe8/OPRPrke65KLrg5TUuDoQAw6U2FNl97C+Z3FTf92yCLTnWTP3+Ge9qGNXWOTM3RngctxN4bxrFkdXRGO+ggazPvb0huYObNUAL14qjw5ZknhenaE4WAKvdNa2drs7ei/A8lLTfLocyjrDrsmxtu1H8GpdDuzoW8lB9Rio4U8pOMNh3vViembm5g1QxaMUvvGAjck+aUITK00FYWtITxrpqvRzK1GMGsOFLQAoKThfuAvGITQ7vryFh+VvDDJOCAO/znnN0nnHSe87zlC7rqjRSMyt6U6DIe5TxyRDFAXybgr1CtfBSWjIvEXgCidVHOmTiyhc4A84a6zwTvdMRkjsUi9tjKzSxoCjC40ERd1ZfYcx1aDPc+P0daojzBRZN+Wid4vHM0iEy5DugAsI7y0+6ucbGcs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: exit_mmap() delays tlb flush and MMF_OOM_SKIP across
  free_pgtables()
--

commit 1c8250a513b4c920254c3d354feba98a795ac23c
Author: Michal Hocko <mhocko@suse.com>

mm, oom: add rcu_barrier before hiding victim from the oom killer

This commit adds rcu_barrier() before setting MMF_OOM_SKIP in
oom_reap_task() and exit_mmap(), and moves the MMF_OOM_SKIP update in
exit_mmap() after free_pgtables() and tlb_finish_mmu().

> diff --git a/mm/mmap.c b/mm/mmap.c
> index ec55ccbb88055..8974405faf490 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1317,20 +1317,8 @@ void exit_mmap(struct mm_struct *mm)
>  	/* update_hiwater_rss(mm) here? but nobody should be looking */
>  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
>  	unmap_vmas(&tlb, &unmap);
> -
> -	/*
> -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> -	 * killer will only skip this mm if it's already freed all it can.
> -	 */
> -	if (mm_is_oom_victim(mm))
> -		tlb_flush_mmu(&tlb);
>  	mmap_read_unlock(mm);
> =20
> -	/*
> -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> -	 * because the memory has been already unmapped.
> -	 */
> -	mm_flags_set(MMF_OOM_SKIP, mm);
>  	mmap_write_lock(mm);
>  	unmap.mm_wr_locked =3D true;
>  	mt_clear_in_rcu(&mm->mm_mt);
> @@ -1338,6 +1326,15 @@ void exit_mmap(struct mm_struct *mm)
>  	free_pgtables(&tlb, &unmap);
>  	tlb_finish_mmu(&tlb);
> =20
> +	/*
> +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> +	 * killer will only skip this mm if it's already freed all it can.
> +	 */
> +	if (mm_is_oom_victim(mm)) {
> +		rcu_barrier();
> +		mm_flags_set(MMF_OOM_SKIP, mm);
> +	}

[Severity: High]
Does removing tlb_flush_mmu(&tlb) after unmap_vmas() and delaying
MMF_OOM_SKIP across free_pgtables() leave gathered data folios unfreed
while blocking the OOM reaper on mmap_write_lock(mm)?

unmap_vmas() clears the PTEs and leaves up to MAX_GATHER_BATCH_COUNT
batches of unmapped data pages queued in exit_mmap()'s on-stack
struct mmu_gather tlb until tlb_finish_mmu().  Once the PTEs are cleared,
a concurrent oom_reap_task_mm() cannot reclaim those pages from the page
tables either.

free_pgtables() then runs under mmap_write_lock(mm) and takes sleeping VMA
and rmap locks (vma_start_write(), anon_vma->root->rwsem in
unlink_anon_vmas(), and mapping->i_mmap_rwsem in
unlink_file_vma_batch_final()), followed by rcu_barrier() still under
mmap_write_lock(mm).

While exit_mmap() is blocked in free_pgtables() or rcu_barrier() holding
mmap_write_lock(mm), oom_reap_task_mm() fails mmap_read_trylock(mm).  After
MAX_OOM_REAP_RETRIES, oom_reap_task() sees MMF_OOM_SKIP still clear, emits
false "oom_reaper: unable to reap pid" warnings and lock dumps (regressing
97b1255cb27c ("mm,oom_reaper: check for MMF_OOM_SKIP before complaining")),
and sets MMF_OOM_SKIP while the gathered data pages in tlb are still
unfreed (regressing a35b6312255d ("mm/mmap: free gathered pages before
MMF_OOM_SKIP")).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202095450.2966=
75-1-mhocko@kernel.org?part=3D9


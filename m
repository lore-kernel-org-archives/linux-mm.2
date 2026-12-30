Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 127CA606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnlJMStS
Received: by kanga.kvack.org (Postfix)
	id 1D58A6B05B5; Wed, 30 Dec 2026 03:02:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A65E6B05B6; Wed, 30 Dec 2026 03:02:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0950C6B05B7; Wed, 30 Dec 2026 03:02:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B4E7B6B05B5
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:02:58 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 38558120B53
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:02:57 +0000 (UTC)
X-FDA: 85599908394.13.0F13667
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8A27AC0017
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:02:55 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UnlJMStS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798617775;
	b=dzZ5/cmA4sUfDmVugWX8zJUrCLAuCgt8d4MgBgK/7h4kLD32c4zbfTgbWGGjSf9bUlqQQm
	74MIAhnMWB0QNArPaoElXRLjPDfL5SKPIjrFFf4/Vsec/RO2Qjum0VFyN1hrp5CAm/8SoN
	DB8/TtRnTHZX1Kr1BPaFzrHT+DFP2xo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798617775;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DbimlGfl7cjT4eSqjtzIj4Kuov4dmz4Q9Fev4J5WADg=;
	b=PckRAW8TZ3AGao9M3wIDNGd//KNCA9jamhIQv0IuiHkiND5H8T1UUt8rz8BxIOWNd5NSZW
	Pl30ySc5eK1DTSG99eUK9W7KubUG1fCo86iyZgEt/+theoMUxDC7UJrZP1Y9kxQTrNpZlo
	f8y9IhqHr4qtXOqWdCUBFKiWlKJkQ/I=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UnlJMStS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F3841601C1;
	Wed, 30 Dec 2026 08:02:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38431F000D9;
	Wed, 30 Dec 2026 08:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617774;
	bh=DbimlGfl7cjT4eSqjtzIj4Kuov4dmz4Q9Fev4J5WADg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UnlJMStS1IWkKMvf1vZLgU2uZV/k6gqeV4qG0BT794lmCnhuq5aaL1YlGLhBmokll
	 kjF+OIDECT2xLEcQdxoHLBpFuOKw1A9jumo8qLmNYqW1XaAkJBvwAk6l1Ln9/fFP5i
	 8LgTSsd4If0xhKkYYVVSTwBn0frTA1BPRV/MgRsQRfhyOOiHRQHRbGFCvvXkCANfpc
	 Sd0RQwVpHFwKey5NxX1A7U+Khfa9LXGnCqXcSJDtTu9gA39+Z9gytPYtyULffveW+V
	 kOt2HQBbzMQ3Hhq/ZloVBHyR/q4OCatjdSrVGuZXdDSFWjPqh40c/VsaGt0MxbsTCs
	 LBtDW4E5sO35w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 2/7] kho: account restored vmalloc pages in
 NR_VMALLOC
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de, 
 dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com, 
 pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <20261224202839.438231-3-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-3-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.12900014454240923729.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 734x15kag91axhogikjm3wqzsgz89fob
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8A27AC0017
X-HE-Tag: 1798617775-430216
X-HE-Meta: U2FsdGVkX1/hMYFryv3zclpupGhIWI7ZCxZa9UXZHBdvGTtjQp/PDXWJQfE0SVn9EcwlpaAWTaPS/Alu1U4DCFnT/dbd3sFerZFC3at9KfgP042hly4y7KpFIu9q4VKXgyXAW/EUDOc3x1Ah2UP67gXQk5sfShpGq1avyoFrQ0i787mcACumg6mNjGE8T/Nc9/64HYK1Xcng+Dh1rgDGdvw0WLzdASd2AytNg5RurQ/Jb0vzeWKkEQEkoyaCxYihalrfFWxNyuS/oo1gfkor/iUtjr03/YqYlalxF1WuD5ze2wBNpwgRQoMzm1MEoLTe6b+HiOMIbe4xs9cfm4w3ex4B/r3jceOjX+oG2eEDu2Xqs6o5qvyLfX+ob/VxDREKngd9wUWuOZ6qxzvpIYJ7EdXkCb6fAMB71U9RV0JyLrQj5Eg4+HjTJzwkvHj49R4CbvkmItp7KOnRwT4LrVRwsDYFdpooAYmiewKoqxpYtv4s2554xZ6gUnF5CMlHmwJfD9sxx0LGyr54fLG8G7ckpPsqIuJg+KkfI0dAOQ+pFSfHBgRmZqCZ24GPvOl7gal5IYS4hAaHUxlTZZrDTAMfftRfj75wVBC6wrRAF7F95KPfzgH/cXTSKlUSIeF3tzykpAqPOq83pgdMdy09Nnlr9VAVJmDVVf4fq6dN8GPPk65t3Gz7twVPiWkyAM8xoVA+pULD3/qQKDa3WREludVg5eTZAmmpPfUvDSWsFDPA9TCGUFTtrcwmVrajsRETVDJaJpDEncnqLyKXeCHoarEX8G3Ti1bU98c1xzutnJCXEbpWZJAKIaf8eJKQ07t7cCZV3wT/wqaCJxMJd+5D17SE/E0uy85UHBY765a0sT8REHjlJOkVLcgEzQj/kK+5Rl7S2vRhFB0oIdWV5zQccazQF1YC8j3LDnIBQGRTW8J37MjOjZRIK6w2iDwTizJiHlLWG7SDEqoWu9RRO4aPh8+
 PWlT/NjQ
 DrecV5KmCtChiqPAvA4LtUvR0s334qUp45Nqs6SObbMVLGqpG3J21KaU7YBn36gwJcmpUBx5+ZtkCcVf3phYyw2O+KssVDcQSOd8PCWHczT4wqYL9Qi3Wfv6pef0Ot9B/JFoQkRYbUCp5WitIMCjfPCdgR85Fi9dmXph+6sUagHJrsTQ7d+0JDa5gieQqoYOzjVpzRs+XBV5cPRXOFVxLKqaDaFBTMvbvIeeOoU1yx8zjTGIJALcllLwatZTjwMOZj1b/pL2EYX3leCsVEI2HuezBfRKevCBDksh8v/VtXIvRP+EAjpcoyVrt9tKbL+g8J9d+JfLI97H4vkd2XXoNRaym0tcfZeFYi9+2I6wuiCA48TR81eHbzoXu0RMoLXZebmzAa3h7IJcVN34CbeY2t6AULvaiSKFnVjXHZhlyB6+yUZ4YJcg4BaizahHMgjwCz58wITTpfZxVcVh6UlFP9dYmWiZzH9T4zW89pDBQGk2mbFAAxNb1iGZ4dg5eD6kFs37GM6Z9iz83ib+Y+E4exTST10lz50cEATOQAim0PukMFfs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

> Restoring a vmalloc area bypasses the allocator that charges
> NR_VMALLOC. VmallocUsed therefore omits the restored pages. When
> vfree() eventually subtracts them, the counter stays too low even after
> the area is gone.
> 
> Charge the pages after the mapping succeeds and before publishing the
> vm_struct. This leaves the failure paths with no charge to undo.
> 
> Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  kernel/liveupdate/kho_core.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index f185cf24f7d98..282821eab7291 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -27,9 +27,11 @@
>  #include <linux/list.h>
>  #include <linux/memblock.h>
>  #include <linux/page-isolation.h>
> +#include <linux/sched.h>
>  #include <linux/sort.h>
>  #include <linux/unaligned.h>
>  #include <linux/vmalloc.h>
> +#include <linux/vmstat.h>
>  
>  #include <asm/early_ioremap.h>
>  
> @@ -1561,6 +1563,12 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
>  	if (err)
>  		goto err_free_vm_area;
>  
> +	/* Balance vm_area_free_pages() when the restored mapping is freed. */
> +	for (unsigned long i = 0; i < total_pages; i++) {
> +		mod_lruvec_page_state(pages[i], NR_VMALLOC, 1);
> +		cond_resched();
> +	}

If we charge only the first page in contiguous chunks like vmalloc does,
this loop will be faster and we might drop cond_resched() here too.

-- 
Sincerely yours,
Mike.



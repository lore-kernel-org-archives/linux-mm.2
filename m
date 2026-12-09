Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8134A606A325
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJqwcpYm
Received: by kanga.kvack.org (Postfix)
	id 7D9C86B05B3; Wed,  9 Dec 2026 14:10:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B0D46B05B4; Wed,  9 Dec 2026 14:10:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69FD86B05B5; Wed,  9 Dec 2026 14:10:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3A9256B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:10:37 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3FA90A807C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:10:36 +0000 (UTC)
X-FDA: 85525386072.18.B5E4E35
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 6A7B114000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:10:34 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OJqwcpYm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796843434;
	b=wF2JWX48qQ6GisHFLNOvY76ka+FfvOjgMRKBCbk8oeftn2jvVuzBeJXCghPk8Hvz2ilbUq
	2Yy0IrdT02k42ffpJ+U4179ExuygfQpp1MDOfoBq+0LA+TK4FxZRpo2xCJL++jO44XVXYi
	b6aLEYHxQE8GMckjG0Jwzlv3atBk3fo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796843434;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UC9cHh+ZiW1z+tpk7njYnvfq2PbPazuKFtZ5GX9l6yI=;
	b=VMLVEkhqga+OnlbYg08OUgq/SAGj8DUPgeOaZlbzD1R1wj6kvTACHeBXt6anXThcwmCT+Q
	V0mCSQVNMZS+rCPHVUyJHhMmyf0lm/RDG+NvvB0jA0GiXKFodn8mMW0wJBKLZKNhTFSqYN
	+nD4ZPr2Nx2HF70NsS955qQSue9MEsQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OJqwcpYm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01C0562361;
	Wed,  9 Dec 2026 19:10:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E9F1F00A07;
	Wed,  9 Dec 2026 19:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843433;
	bh=UC9cHh+ZiW1z+tpk7njYnvfq2PbPazuKFtZ5GX9l6yI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OJqwcpYmCSqDKE63Vey5k8UYTDsLCN+1+NTFFKpuWeuuNQTjiYrk0gBQHcSRS9AQy
	 3BH2wDEyUIo4myjH4AaHAqFESKWQh7IQvxan32jkVukqffbqeabUeKg5BbDyqTqsbZ
	 QbiDLg94Cv9/KnXBA2uoZRWC2ng4U9mkj+54YDilgi1CZN9Vbgjcrl0q81y+22B+i5
	 DCqO4+OjGE8kCfXfbqxBDT8DF50LWVdPtd6z2/ME9zCA2yZpGEKfg5KI1E/z2XKREf
	 EeW0D8mRMnjsNsRniAodCEFFMvJwSwtOtuYAL+iCR3NrFquPNxujw3CMtiriQ3MfqA
	 52Q+RgEbUfFNQ==
Message-ID: <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
Date: Wed, 9 Dec 2026 20:10:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
Content-Language: en-US
To: Aveline Noir <jm5905938@gmail.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>,
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, linux-mm@kvack.org,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-kernel@vger.kernel.org,
 Omar Sandoval <osandov@osandov.com>, ye.liu@linux.dev,
 linux-debuggers@vger.kernel.org, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: spnearan96fbphxu4yhu9x5fp1dgw9qt
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6A7B114000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1796843434-352371
X-HE-Meta: U2FsdGVkX1/iJyUSQPmgRNWHx3FJcgWVV4uSdxYIKThumn3h5SnDyXThMDq9CBpNJpw6Rd9oHelfDp1W5ufNyY8FUAPxk2YTk5bE6SmclBfsBp7laT1DED+SGx7tHaXC4Yih4y08/EetzOw4fbEgbnbabtA91rLz0ovwfjy8mjY+HsUcsHzd1bdjeJu7db3/aVMfNjGepYs2lCa7whxx/cRb/7+z4xw01hZIvG3vo84Rajf9tUGlhobFFNOqhITw1fDPbXkWsvaS4Bt56Crl9/LI0BrQB2NyVeCrrdMQ4eCkWzV+IEeMEd0xhSEIvAv+fCh9qErTIgcR53AIMF0OuMHlV387GnoSS9EWGDlTKZ/quTwE9m6QeGBi6gbyQIR4w5pWiWzZbEYKzqJRyl/UNDzKnG8WHxZIJubnSmQoIagyRcwxDLYpAp2l7A+3zNfUrSmyF3gAp2EMekhEkzQwX7T6RLH3ZDT4gK4oN6qmrOLNKYSVGYXEo+PC8qiBenYgQWUzXPOVmWBezPJJfPBumwAyT/tqeF0A1lzqW6EyfMcOC2WfxTvZFlkUSHsVa0THa+gkWLJz480Nka3v4XzvmhhwyjdCbIJFkvzAb0+Rq4HNXKzxFSxE+nAiRwzBlC5wLvB38OZ6o+w4vesiO0Ls4hnlcu0Bnpo+PWycXC5kMGmGg5ry0xe19OkOdc1/mJF/LaL9yKGMwoNI38yrRvlS/UwcfZFm+tBFmGBRiC7J1kIPuLYCdzK8RmShbSVh3+g/LPwLQ+bZd/u7RlGETiObtz16vv3M5AXGqB5RZ7oBQcGr9DBlQ0Ld1G4KC46MH/aV4MQd1uSCrzt4TpY795jp+Kbzh50qF6ukCw8YJn4yTnbDUXEHAAstBaWq5wz6jqOGvFAWtiK5QGQKpdlKQXoFbOomHnBljucBiLzRUJ76v3wgEMuWkzLvAlo2oO9M0xMcuJBSBVqWGxIcSb9UmLI
 xLRdAohi
 Q7gYIGKeYe4+CjTvQ6+r59jIBOAolPBo78sb3MuK1QttJ+LsdXQy6GqyMCXcWDOQcvOHRXiUduhz4/w8cbrPDr1tJOGSqwQHs6To9vQuNA8hBdsclbwKGxh5KkTaUCTy6LU7r8HOh8iJtdaJyDqFKoOBk6UHRVjn/sGrN8TG1iFSxYOiajGRVn8tZBrJqRWJryXFNo1WYvdxuODtFCk4fNjGmTZBXoSwbtNfpIyqzOz83wTY703jkg1J7SEwBTcAhhEvkhuP7RnCKJRVZYmU6i4pCltTFJVV+PzDBWVUZ6mi3xJkb5j/XyBZEDVWuJCNxk8MAqYWcgT/eSaZnF1NHIZx2wGqhRQJeo3GKZMUmz+cNduoM9lwZYJFrSMG/Emg2Rr9gjmzKKshYu/+GBgtU2ax0UcONmBgIypNyKmymHESHCXogD7IuZ22vj4lpXSSiMjis6tdHuq8Ilo5AZII8MefB4DilEVXlILmYBivzILmKqJwRxOZpJizOLTdddUUh5btEh26Q9aCkOddlwQeg1RSrCCDkgk8tRY4Hmq3gUYEtTVQtsHhQwANngM006CIVuF7I7ChV9zvpcbGrbyWUGq3PWJ4duXHOCQxx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 18:46, Aveline Noir wrote:
> Add a drgn script, show_hugetlb_resv.py, to show where HugeTLB
> reservations are held in a live kernel or vmcore.
> 
> HugePages_Rsvd in /proc/meminfo only reports the global reservation
> count for the default huge page size. It cannot show which files,
> private mappings or hugetlbfs mounts hold those reservations, or whether
> a subpool is below its minimum.

The "below its minimum" part was a kernel bug, not a normal state, right?

> The script walks those objects per huge page size, compares their
> reservations with resv_huge_pages, and checks subpool minima separately.
> It reads internal hugetlb and hugetlbfs structures, so keeping it in
> tools/mm/ lets it be updated alongside them.
> 
> Find private mappings through the hugetlbfs inode's i_mmap tree so the
> scan skips unrelated VMAs. Probe the target kernel layout for dentry
> aliases, VMA flag bits, reservation maps and subpool pointers so the
> same script can read older vmcores.
> 
> Usage:
> 
>   drgn -c vmcore -s vmlinux tools/mm/show_hugetlb_resv.py [--json]
>   drgn -k tools/mm/show_hugetlb_resv.py [--json]
> 
> Output from a vmcore taken before commit e4949a80f3b0 ("mm/hugetlb: fix
> subpool minimum reservation rollback"). All three reserved pages are
> attributed, but the mount is one page below its four-page minimum:
> 
>   source=dump status=mismatch (counts in huge pages)
> 
>   2048 KiB: nr_huge_pages=4 free_huge_pages=4 resv_huge_pages=3
>     inode_resv=3 private_resv=0 mounted_resv=0
>     attributed=3 unattributed=+0 resv_floor=4 floor_shortfall=1
>     sb=0xff11000004000000 path='/huge' min_hpages=4 rsv_hpages=0
>       min_shortfall=1 used_hpages=3
>       ino=191 name='a' resv_map_pages=3 instantiated=0 outstanding=3
> 
> With the fix applied, the same test leaves rsv_hpages=1 and no
> min_shortfall.

Will it be still useful in practice now that the bug has been fixed?

> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---

From v2:

> v2 follows Vlastimil's suggestion and detects the target kernel layout
> from the available struct fields and constants. On older kernels, it
> falls back to the legacy VMA flag masks, reads the reservation map from
> the inode mapping, and reads the subpool pointer from the tail page.
Which I'd say makes it a better fit for drng contrib directory, as we
discussed on v1?

> As suggested by Sashiko, v3 finds private reservation owners by walking
> each hugetlbfs inode's i_mmap tree and reads file names through
> d_u.d_alias on older kernels.
> 
> Tested with drgn 0.3.0 on x86-64 QEMU vmcores from 5.14 through
> 7.4-rc1+ and live (-k) on a 7.4-rc1+ guest. GPT-6.2 Astra assisted
> with the testing.
> 
> Looking forward to your comments.
> 
> Previous version
> https://lore.kernel.org/r/20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com
> ---
>  MAINTAINERS                   |   5 +
>  tools/mm/show_hugetlb_resv.py | 513 ++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 518 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 5c06967640fd..ca997da3210c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12353,6 +12353,11 @@ F:	drivers/power/supply/huawei-gaokun-battery.c
>  F:	drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
>  F:	include/linux/platform_data/huawei-gaokun-ec.h
>  
> +HUGETLB RESERVATION DEBUG SCRIPT
> +M:	Aveline Noir <jm5905938@gmail.com>
> +S:	Maintained
> +F:	tools/mm/show_hugetlb_resv.py

Yeah I don't think we add maintainers for single tool/ entries, sorry.

> +
>  HUGETLB SUBSYSTEM
>  M:	Muchun Song <muchun.song@linux.dev>
>  M:	Oscar Salvador <osalvador@suse.de>


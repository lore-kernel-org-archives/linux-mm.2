Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABAB0606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ptv9lLAu
Received: by kanga.kvack.org (Postfix)
	id 782336B05B7; Thu,  3 Dec 2026 10:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 733196B05BA; Thu,  3 Dec 2026 10:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 621BF6B05C4; Thu,  3 Dec 2026 10:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3741A6B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:27:12 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B7AAF4074A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:27:11 +0000 (UTC)
X-FDA: 85503050262.29.65D2FD2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id ECEF7140003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:27:09 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ptv9lLAu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311630;
	b=LWUpuNXCBLHh/fGNjB4k59xifxVLq5REec1NBy+XyI8h83jk4mgnJkr4bS0D6zyaPTWgW9
	4P0nQ3te8I1rVDASkyjIZU3H3k/EOAkg2K6lVCuNHztOHNHDga1Jue1fKPhrOq0GVkJHHe
	Gsughjsx4jWvoHQigegPZR8mXqecZus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hHdRwfaMvA7SivKxIC+4MhfYhVS7FEdHdMD9NhMxkR8=;
	b=MnMaJ1BdkWp5m3gKTUjHfs0no3eu2AchXBMhXRpBj/HWhl4g0TDISH14N8p9hMN+dzmRJ1
	yAJE4YjyTV+VO72gc7ZlCQDTM+wSBQDonlERv+ikjawSG+40z7A8Gx1o4DZQ3IXbZAMEaM
	o5nfpp1ibH8/2o3TdI0p/wCuOO/nuYc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ptv9lLAu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7BA0E628AA;
	Thu,  3 Dec 2026 15:27:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866D91F00899;
	Thu,  3 Dec 2026 15:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311628;
	bh=hHdRwfaMvA7SivKxIC+4MhfYhVS7FEdHdMD9NhMxkR8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ptv9lLAuhMMvk/RcjWgXlDu1n2ZUl76od90xt6Zqwk3sxz+niCPCajHTdncvSrHok
	 GFlPHSfQGrllGrG5KVyy733fg6XOyW25E4h1DQAYmexkmVCYOFnfHDG1TdVGCPK497
	 tzA6gGfXSgVugajqf12vCqpHhEUjf32WttEE66R2ofI9IuY8iSblhbG/qp955atHV4
	 SGygPJ8PeEhIXRd38QFzbTC5ePe/5/wFAuzdaoMazL4bp37uN31wt2lNVBA06kXZ4z
	 rq51uPRMnzDiZQAv7CKFCdhMxQuSpl78zuA5aJr8mKjxcTDXV1tpjUc9V7fnW4FuW7
	 AXBJ3ND5jVcJA==
Message-ID: <6d5eafe9-2abb-4473-b487-0b0a2ce2f619@kernel.org>
Date: Thu, 3 Dec 2026 16:27:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] userfaultfd: mark THPs moved by UFFDIO_MOVE
 soft-dirty
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
 <20261202-fixes-uffd-sashiko-v1-3-a6f5a874334a@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-3-a6f5a874334a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: ECEF7140003
X-Rspam-User:
X-Stat-Signature: bcgss717pzmg7sqoisj46bu9b4mdiycs
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796311629-959344
X-HE-Meta: U2FsdGVkX1/WkY5wJHKs1R6JPGJT6GqMQgO1bqbOzPHBaAXSaXqo26YkbW9tMpjvCDFRdqr/e7pXceyKZ8vIcHyMJv5ZE7mGHZywjDhotkAxwuhFIQU7sgNrIsgf9nYHvreiOueW9HGOjZv8peR0vhCdloA5lSUKApm4U2NckmiCJijAHnsX3gjHzdPpajXteO+Q427JC+zo/P7TqG9QCKfo8EeweRbpqDW7J7ZiChtsFrhvMev/DliQNOuGv+aSbffBcot4e9Cd2KT3px5NiuSpAbBZznWuPHr2RFK0YnoX0NGRvAeZkWoKcsygp+d/AhqvhWI86ftLGNe7wp1stIg5mpIXOhZxAJ5TiH0PeAU/1EIdOsOVyzfdsfW8ObNNzR+fAGJSGsmKMIXXxsLQfrxu4g6fRI7uvJ43hqWyuXc+GT++tYRz6bpBKgEzsdpwef1HbOp3/+jJgA191LJ8dV2mDfEClP/xikYf+a5vn/gP8Vy+kfKSlPCely2qCY5vIn4tFsm4JLEGHXqThmub4qIV6x3HXhcBy1+wJvb3ZI0dv0mshMHlitvS03/6c9NLbOC/vN1OABGtFTf0VGR+UBrjIJzYVkTVavK7a4QawfyjyKQ4tL0NzgPB+Q2lzrxD+H3Qrz4tCsJej5iCT6lmvXiJy4hee1CgUMTuboVSH07+m0UixMoY0gl8Agz43xWr7EfRmeL7na67K+ZZH/LfRPXbO26rO2sJ7D/bPk6VND3m3eNrZiJo1SzMmkSZ2Y1PjtP+qIpYIv3TLrwnp3VA0ha5tpR2zqn0TbUAJc+/wF8bMSkswamjZ8d0yKlMORACs838l0m4qgQlU1jikpp75RabDx7QhCcTTIiJ910N5CttWta6harrDheqMTh0z5LaA2L/ZKwqpnaTyfLE16c55YOUeXHcOrkvK4gInRqVyayNsVxfmUsMB3fFiJ99reKJKzOdWU1bYXU144AKmO9
 IUgnhTyu
 SSjPzbxI+7De+VT56oFeXDPREw8tHcs6qMBjUhd4/ufYD/ySm5JKfRy0izivuItI1thyNNVuWEW/LrBN1xsjqIv3H7YAem5kz8xcYblDDWebpbWNwZFhlxh6GeXD8Xg019fwZHk5HW+YhNqWdP2D0wxrvQR8qRZf7Uri40+nVW2JBQzeWDoOvG+IPvgqJF8lmlOE9+gTJvaeQySw5xfnWmUhUsPHnCmQxGc1Yf4pEsHUTNuFfMNyzv6VAkipyjQo89kXVycDP6pAxW1BxjYNuTJ33lWXdfUtfh0uNAz+2PanuxjpwP/3zhVY5ZT59uiTuWyOnBvo78b2LZsbAcSqy1IjLU7zQAQE3vrUo3bASlZX8bk7ZK6L3VdugbhEjWRaXRPhO7j5ls5w/yduxNMG1CfrlrdSRQ2YWNaG6z50EN3/FcUlOHf9/s+cM1tTcx1tE4slnxntkCLJ+c/xdJr1UpOY5fPzgs1xUP6lgQ46K8QfhJO7zNPsIh4S1avlZa4XThxdMxfmPAOnkUNT94rjmAncfFC6Y82cb1tF4T0Lyg/8Wbms=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 19:20, Mike Rapoport (Microsoft) wrote:
> UFFDIO_MOVE marks moved PTEs and a moved huge zero page soft-dirty, like
> mremap() does.
> 
> A THP is the exception. move_pages_huge_pmd() creates the destination PMD
> from scratch and does not mark it soft-dirty, so soft-dirty trackers such
> as CRIU miss the move.
> 
> Mark the moved THP PMD soft-dirty with move_soft_dirty_pmd(), like
> mremap() does for PMDs.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  mm/huge_memory.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index d065b26a94dfa..f0cb8b0e469f4 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3014,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
>  		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
>  		/* Follow mremap() behavior and treat the entry dirty after the move */
>  		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
> +		_dst_pmd = move_soft_dirty_pmd(_dst_pmd);

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David


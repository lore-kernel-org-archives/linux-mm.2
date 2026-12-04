Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B0F7606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sdfH7VhR
Received: by kanga.kvack.org (Postfix)
	id 6ED5F6B05B7; Fri,  4 Dec 2026 03:21:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69E1E6B05B8; Fri,  4 Dec 2026 03:21:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58D1D6B05B9; Fri,  4 Dec 2026 03:21:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 32FEE6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:21:35 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2E2D6802C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:21:33 +0000 (UTC)
X-FDA: 85505606466.14.43383C7
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id 22EEC140004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:21:31 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=sdfH7VhR;
	spf=pass (imf26.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796372491;
	b=hFI+DC/jb3kP/d3HTvCtUEG4ObXDTcCfwxpoDhTqFSb8Y7Ok8f8U6PtAwuiThq+5HjQwYZ
	Po6+2D4uL5RiCHcSwjPrQM+xsHoVUKTyfUEkBZrrPFVBhT9h9iAbWLalT22SJXYMxTUAQ9
	qWPJw+K0A5lnU1gT+4LWcYhhVv6Sumw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796372491;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6XdZu+1A1LMArduiIPvW0Pjl38u0BKTrrc9YtqezbAo=;
	b=6Sx9aO0tGNFdvCgayK+tXB2oA6RAtC2Xa3ya0lz+gA0+lgchSESfUIUC3XTR6fMd2pqt5/
	PzaNT6qmcrk6ed1cUrOw3MwoRVQGXIpDCKvAWluH+vLVKbN1AIMAS5DXItd7aUxx16+XTE
	tjC7KjYjJ2Pryq2n2m9PLyo0HTvab6s=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=sdfH7VhR;
	spf=pass (imf26.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 394D8497;
	Fri,  4 Dec 2026 00:21:27 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 95BAB3F86F;
	Fri,  4 Dec 2026 00:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796372490; bh=MFEkDnhLoAkikDcfavMqBXtJt8Z4DX6qySpMzeLphFM=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=sdfH7VhROpJveGvF8Ee401ihVFumDNEIFblgnH2E7Zzkk2P2ZM6iNvALt3jb5v1WJ
	 B/Z3GgyWYEONTtUUlyqX0AoQi26gDUVFZ1dp0wfzSMUW491pMY74xa/KM1IiM64ghp
	 /+AsFVuutY+Qwij97CHp8xn9k5U/YgHlxDOkWP4w=
Message-ID: <03a8646d-eaea-4569-b0ca-ac87d2ffc35a@arm.com>
Date: Fri, 4 Dec 2026 13:51:22 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/swap: Don't warn if swap_cluster_alloc_table()
 failed
To: Wang Wensheng <wsw9603@163.com>, vbabka@kernel.org, hannes@cmpxchg.org,
 surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev,
 ziy@nvidia.com, akpm@linux-foundation.org, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 david@kernel.org, linux-mm@kvack.org
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-2-wsw9603@163.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261203142306.468748-2-wsw9603@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 22EEC140004
X-Rspam-User:
X-Stat-Signature: qisd34nxhsc4t86gtpookdhrx5ratk7p
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796372491-390707
X-HE-Meta: U2FsdGVkX18ad4rWFGF1Pz7IUQRQKp6nwycnGa0f5DuiSRIOwgJ54lBOyvNcOhu6v/vRkNiYTqYOFcXbmqTFFHXnfXNH3k6FrAVxsxA6qetxAiRPZ9CkrEIPv/VwsTIePfUWHfLh/7DvafNBjbMVoGIG5v0M64D2bFQQnWKQLP4mYrnbdwa8a0UeAFhkORSxlXYEDtkh2+RcDPzpWZrbLTIIcD7xzyfx6koktD7JoNoyej5xcroP5UWj/SLZhQvBexz722oOe/cKXJpnRghRZLkf5A1hjWPKIlN00by9kTAXCVnY1ia73zN+xqiJj/d0YBeno1NhUiSesA0Sa8wjCcw2ztS8KavYTkYjy4LYM1mde5n9ebZmP9BpYTKW7zshQ82FANT9CfTQXdbtL2BEfiG13dKRSBoaVDRCeTmZjRs/PhHP+wMGGQ2kdFiE/m1XvPv8FqZv00UxfHIsbinKpqCUqdfg8zfaEn27Vf2CmhOuCY2N2ay8gql+RVkzc+perwTMN3kvYfQ5wQAxyfzj2K3ow5LBqycE49NVyS6457qMZNGv3hTo3o3rF5LaUBXmYO83dMw82Aim0d/AegjXp167ZC6OHKpk9Edv03EIUmAarwrcY6eXJxst/ROAYFXTOlmbT30SMHMMzUM9X5JrX+od2ShEcgg3rgWdM+tALgO2OerfJrcrSesNDH29FwAAh+8ltAGk6ULmOylykVO1lcbjcDnbgZCWlDEg3g/HmIgNFBsQrfvVmXI1JNhrwRnuJl5ZZMY10kai93tIKi3H9iumPmePAffz6vexR52kDBLIdsmk9Wriq9aKaaV8gu0XWkg77wgaPj/2K0a7MkxjWylXUhtZgTMpPXMPnWD0cgIBwaZ9/wTN2/CLx3wGaTfpjGLFB/fZfYHx5DhYHSAPYocRmBMyBmBm5Q2VMcRDoonwSYVrJh5sIQJ0B03zdt44mRK+Bz/YZvQ34ksF68G
 +Zr8nPbG
 rTqNBGpzlbjZLmJr9fhTMTtKrZjkaLz34ZvA/wF+HppGG1J6ctDL25ImITUz940Xn6J2zxO92rH259sUmVnw3MP0x0vj88gP8bG1A4TqQNQq5vsKFLJQPOURzjiVY7AdmbiZGRAjGk+4f4om0okdtuvYLqaV1eZ+Yi6FptzHd9YNWCvLxSNLvJKZFkFv2X7L3QKdCPpEn2/DzIGajhYQMzQ9IauoeIMSoXmvbwo64X0LraQhrlPJEnNS9YF9KWrcsaFqzpbI1ACSr1w5WJ50ECq3cfoFiVZZ+fp4fsDzDRce9PeIsZ2wI4VtD1zxlvHHRSe739KnqSNdrj7O9L3x4ftped98wutH96mQnQjRBBsGQ9BWWMVnP5CK3ab8tmTrt18DdYMFwqvnLLCYNXE45R3mn8/CNmWRIYY6NeQKJ0heoMKqhjCL+6og/paAzgU1GryXFawHMP+GszA5xAai/ePDusePOsKfoXU4A6/uUlTozTNwiNLo9ZuB6nLwjWx6pE/2H/4xIDSF/72roBP9aTKTC+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 03/12/26 7:53 pm, Wang Wensheng wrote:
> swap_cluster_alloc_table() is mostly used in the memory reclaim path
> and should not warn when memory allocation fails. The actual user may
> reclaim pagecache or slab to free up memory. Even if the user ultimately

What if a process is doing madvise(MADV_PAGEOUT)? Then you may not be able
to obtain memory by freeing pagecache/slab etc I think?


> cannot obtain memory, it is more useful to issue the warning at the last
> possible point.
> 
> Signed-off-by: Wang Wensheng <wsw9603@163.com>
> ---
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..b8fc4e25f1f3 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -602,7 +602,7 @@ swap_cluster_populate(struct swap_info_struct *si,
>  	local_unlock(&percpu_swap_cluster.lock);
>  
>  	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
> -					     GFP_KERNEL, false);
> +					     __GFP_NOWARN | GFP_KERNEL, false);
>  
>  	/*
>  	 * Back to atomic context. We might have migrated to a new CPU with a



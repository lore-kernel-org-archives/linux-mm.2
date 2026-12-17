Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7C47606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcRraVQD
Received: by kanga.kvack.org (Postfix)
	id D74896B05BB; Thu, 17 Dec 2026 09:13:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D261F6B05BC; Thu, 17 Dec 2026 09:13:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEFEF6B05BE; Thu, 17 Dec 2026 09:13:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9D6C46B05BB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:13:47 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A06C780278
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:13:45 +0000 (UTC)
X-FDA: 85553668410.10.68CA5DE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id D997116000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:13:43 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YcRraVQD;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797516824;
	b=RLLf5ZDsTRMBAmrqwZqn6u6lATS5QaIUaH3kkbKlG5PuLgJ0Cv0RUB/pr0ZgbcgDxN6et2
	SsjTWu47VONAIcMAaw04GfKDb7gpo+kDaXbu73vRicX/qMkbWTBPC+8OJ+2kRc2rpx/ILs
	dKpwzmjpEoZjztVHYB8o29WC785MB/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797516824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OhYtA35qiHri/s0WwG/0evKWN8nxxTMSESt0eDMrYdg=;
	b=MQ7PIb1NC1Bx6QfDH0woriO6DnbHhVQ0UCIX1IttWHt0iY+LBAUqEjwmVxRHxKSTNB+iXQ
	8BGQByMmawdtU0mYN1YANUURTe1xpk+At6ZP+aG2tmkZvBtjKre7/w9nK968gttbqXGRRy
	0Nfm/xjXdM5aZeipc4bxD8PkTjl3Ip0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YcRraVQD;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6872B61D6A;
	Thu, 17 Dec 2026 14:13:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2BD41F00936;
	Thu, 17 Dec 2026 14:13:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516823;
	bh=OhYtA35qiHri/s0WwG/0evKWN8nxxTMSESt0eDMrYdg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YcRraVQDuIvPAQzhjmWROg6sbzDdVl4eJ7/XtNV26ZBTTa/YcP51rR2CT1RdtTtf9
	 uDM9h5afSV2cSHo5bHsamuJDihTW8oA+ipRzld5GH8xagrZ8fc8OSHiyWvq9YyahpZ
	 kKN1oyMjnhgfyFW4dh/XkSD8BWFuSMAh2lERLJQ1dmBdyAUokZ7ge87dafw70CnQtj
	 yKlmltUmXAGYxOVIMKDcb5H63YmXdA69JRglFzqnkPYe6Dv3EjbOBvAfOI/aB2JeIe
	 55BG0t4bhbUE8HF3AmvqCXFTXgvAvNzZl6mTTD+3YYhu+ieIF8uEB4NzyhIG7a9qLi
	 pVhIXGIMhbYDg==
Message-ID: <6cda8107-7a65-4cbf-83a4-7fb837e9e1b7@kernel.org>
Date: Thu, 17 Dec 2026 15:13:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/cma: fix wrong reserved CMA size in log message
To: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>, Jiri Bohac <jbohac@suse.cz>,
 kexec@lists.infradead.org, "Liam R. Howlett" <liam@infradead.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Michal Hocko <mhocko@suse.com>, Vlastimil Babka <vbabka@kernel.org>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-2-ekffu200098@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214174009.95841-2-ekffu200098@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: D997116000F
X-Rspamd-Server: rspam03
X-Stat-Signature: ts6bsjehqrwh4rtrrrd761gmxt8fhykj
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797516823-954992
X-HE-Meta: U2FsdGVkX1/BjH8gc78YdFA8T87uzJ9egBpUuu/zSfi2nlEbgrr79xWmz1QpA93vOEtQb5yNGCMKT7KdVE28o47J1C/m0k18QguAPdspwgW6XXK2J4lGnIDumzhVpT4kqkb6hS3CYlRTo7FvLrMd9w3TQqwXRR7P6SyPh70vwXQMoF/K4E7psziLfUSgf/aJF3vujhFCDEms53pMoZ5GCZj2mRVRt5igp8FPT8stSou0CLwL1njl84+Iw5/jc8QubZp0AN86HHcaTwIjTiNkPtflisz6nD3ESWvp4AOwY5XSU43EK6MGu5T38w9IHGbOH1sJX+psaZLpeG5HADcof6JOKs2AP3ge3objDURqdk2YyxQJW/1jrI4M72jU6bVxRsl4gV1xdqDQxDWXSi70sMa/PQurFVV/aS2jkTsm8+DI1/CGcEB8s3hXWaxcNLDj9VNYSw5jIPWMKCTQiMdwZ9zN17nNvb4xoquWwK24Z+yNWE0udaqvHxo+wwnupfpVR0ZOs0URZVJxDU6Xhc0Qoh9smYez037srKIHdSvYXE/B+/mIZ+DeGGjwNy2yyMefVJq7FHP5jV7vSXcksQtzWxfxHFOUqF1PdxVl3SZ/7yJ9h8PAIXM5E08d48RfkJJQPrDL1y7NehA7cClqqAcAAeb7Y5Nck+FdF+VBBAsYey/gBLnkt3P7knimGf3kwG1gjHyRZFndXn17pgAuVkBCr3H6k5x1tFeyVWry4sAS7N5mzB0vlGJO30KHkpLFbLdAyQYeDdqm/CJAk/FHN2Umly6vvpJybKU1dasr5ZXQSgucTMzUIuGLRMuewIhQ/LzUaiDujZLod+Q2Qpo2t3DvxNCJQbHvvUUz+oPRzssUUugG6ov/rAKKeWu69mXg3zM8UwVHgOiqQyuJlCzPYJwAfWryVu3bavlcTC1lCyW77rI/QHhV5ZfG9eg2f4Qz3r6FtQZnx/l51U5z+pEnIpn
 u/4gRfzF
 eFx8K9FoBKDz8IZbRiGVVyUv5Nd9uGA+y1uzTxmGYBy0kEOVFTuWzt2CmzJPe0lWzfyd7gaRmZk0WI7Vt6g3MAKrUiNVgqR2MV9J4cFfVgA3MRW3hm/xsDbjt3QFZti6kKmzXW241DQSJD1BJKwSz+GMkyP81QVMFbZvSFY//DUkJ1Lx+kYcNM7KIOFw8Pkl81Y7Jb+hL7zskA2n0d3l24N6fayuPNHPML5zJQ3rxxRNEFIAq15qNmdFaAg0RvhmwDDDyHKemnYCsuAtlNFU4ULErvhqjbuGREs+uZMx6A9SgEYHEr/pldqOarB2R9Ers+X73Hqjjjw/xoNz+3cELj1C6JtGnW7wFHwXeziNr/CFGVkWzegxMGRm+wlifqZ3hQSbm8jWG/cNtpJNMG+4abAgfBE+Kj3AGo3rG+zHpm4In3uCCcrgyVq9KbE15xKMwZEGcufpa/fJx15b29HSga+60kzKZaTDdT3CE8lAlT+iePrmmvFS/3WbvhTubaUX8eW94l4g7azGA3P5UM/ruVCh1mw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 18:39, Sang-Heon Jeon wrote:
> cma_declare_contiguous_nid() prints the requested size, but the
> reserved area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
> 
> For example, cma=128M on arm64 with 64K pages prints "Reserved 128 MiB"
> but reserves 512 MiB.
> 
> So print the size of the reserved area instead of the requested size.
> 
> Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> ---
>  mm/cma.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/cma.c b/mm/cma.c
> index de35cfc02340..a380df91417b 100644
> --- a/mm/cma.c
> +++ b/mm/cma.c
> @@ -678,8 +678,8 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
>  		pr_err("Failed to reserve %ld MiB\n",
>  				(unsigned long)size / SZ_1M);
>  	else
> -		pr_info("Reserved %ld MiB at %pa\n",
> -				(unsigned long)size / SZ_1M, &base);
> +		pr_info("Reserved %lu MiB at %pa\n",
> +			cma_get_size(*res_cma) / SZ_1M, &base);
>  
>  	return ret;
>  }

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David


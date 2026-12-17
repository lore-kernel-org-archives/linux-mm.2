Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D5C2606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlqkwQhZ
Received: by kanga.kvack.org (Postfix)
	id 62E186B05B3; Thu, 17 Dec 2026 08:58:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D6006B05BC; Thu, 17 Dec 2026 08:58:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 514FE6B05CC; Thu, 17 Dec 2026 08:58:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DCB116B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:58:30 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 74DCAA02CA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:58:30 +0000 (UTC)
X-FDA: 85553629980.11.520D7A9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id DE646100004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:58:28 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UlqkwQhZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515909;
	b=Fi8LgrRspUdPqWBMAOAZF8k4eDWa/ndwffmUfIweWsJmcjiGol1bnCW0lE7RjAZVm38lqS
	Yki8ZMCgzlmETaEJnA8CWflMy8xfSTkc+ZN+NKBqakI/ZxiE9VLZRek+2WafJ3RiX56a4V
	5s7k6wUlCJxEuGa6d9X9PoSFO8ALztA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515909;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qmMe+K4yEH6CfXxUclq7CDwIWtZiGNPZgkSBUHgjlvY=;
	b=46r+Hf3ubbYJYL6Pi2uNGgUcBXi654SqbIAiZ2Jkt5bfGaVpllND/0YQcmmLPozq/JYo6d
	cztTBimvE8jxKImjEzybeV6jHUmY7lw0/VsFZYBqVyukBZVD5D6fyRNrBowDkReJj5LabN
	0m/HgY+Q5zQXked8UJrr4h+JHeSapkA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UlqkwQhZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BD4343A2B;
	Thu, 17 Dec 2026 13:58:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD631F01566;
	Thu, 17 Dec 2026 13:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515908;
	bh=qmMe+K4yEH6CfXxUclq7CDwIWtZiGNPZgkSBUHgjlvY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UlqkwQhZ7eY1ZQLyMxC3zPY72qFlSNdLtdqsCZdVHzzMdYvqedhwLKTdlTbx0i64X
	 UZiL5+NH0eZAUU4NrIMYezMVvbn8LZL2ieYylv7v0yg8x9SOKlB1a8guR3FY9l1iW6
	 cgsGj3/qzL6XTGkvf9ErtmWwlwVTzv3wC/OrSv+HoQ4E5Unp+Oe0ROwid3NTIJT/61
	 /5hUMIIPzaXdxM+qG4eVR+hJ/gCcPgoqRh3P9KSbTwwNMCOC1bln8dx26B0i8NWUIp
	 2GwWIYKZOK2rPGJmu7UDM2gFiL8JGX5a4bzklGlOKE+EsDM/VEh2Cid9hdELiNXUxw
	 xEA23B8CaL0DQ==
Date: Thu, 17 Dec 2026 15:58:21 +0200
From: Mike Rapoport <rppt@kernel.org>
To: UYeol Jo <jouyeol8739@gmail.com>
Cc: hi@tychen.cc, karolinadrobnik@gmail.com, linux-mm@kvack.org
Subject: Re: [PATCH] memblock tests: fix reserved region capacity check
Message-ID: <ayPqfT6g-d82ep1q@kernel.org>
References: <20261212140459.119096-1-jouyeol8739@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212140459.119096-1-jouyeol8739@gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xz1igfhrf3km1f8aaknbyd7mrnphsdj5
X-Rspamd-Queue-Id: DE646100004
X-HE-Tag: 1797515908-8819
X-HE-Meta: U2FsdGVkX1+pVawRgdGmU3IU17RiYDP4LNBCPZLcbzuJGR11Mmz9Wqpl8n5miyWOc5hm/V71OmlFeEiLdUTfljSY/Zxl0UJwbL26uM59p1JrUg51hQhPrc0HvWHqKc76zpPBHs6CsWLIk0xOEYzAxa3WQPlfz0/jwcMUpJx9Ojadm4UhRyn4RlLQQaRB8CnLiWZ1iY7ItaK8cpw7pf5BKiTHPo63pwPZip2cJx8sc386Zm+B5Pps/OQ/ftmlMom2yXrTm5bDfAJLMRfDVu630dfrjjqegKmijXBb0gYVHZ2ZQsqFCxRzeQADQMyjQ2NXsTBsxFA69GQ0yiB/S8I5zCFamQor1XvpS8CtySFh+sAZC/sq+hf7Zoh7FtFXp9xATg22jlO1xwye9+yKR0FDH1cY6rd8paSebveDAkrpPIdNZ39+LyLehmmCG/HVx3eEJgr7Rnx28F1tf4jr7kWjSLyv1y6FLy02E1hhG/YXPeZz40J2zpMs+XDcL9dTaj9qlGedJbq69a2bNIzJzMfgNZRPv6JXM2K+HwBptGywuW6LmnbhU3sKgcgVQDG2+a7rL1T924skwfhjmb0z00G8rDXLHm8Eo0VsQLPNfwx7bS60T8U2DQg5KXQZugfl7jtQCqQwmX0GgVJI+NhJSHeoDwPZhD6Z0ukaCVvfEBfCNZhWx7/vYscJIBg2mozVGDRYFDtJVGEQ/lYDIVcL+cYjq1ipM/KVVApDrUXHvFPvoUF4zHsGAasc7LpcswXGhIC/kJySVXR6cRtGfwlnQPCisOpp4NOTEaDZB/SU16O8AtOFg069fBG0I3Lf+/vRpRkfZLw3LXFnW8JTfxukhSFiy3j26GGXvlrhjp2XMtlU1DpANrtdOFh4uhoQmaGdsbgQwKCYK0DTY+W17Vzg+Rq1h09gO+aFU1XsZVGAPem3BVoCG9Hz+VPRa6eso2m8XQvI6FBxoBGygCZsi9SyxJ+
 w96C8Mxd
 0w28OW/qrLLDagd3C1qDnU0uqMcA6+Lvc/2SiZD8yWCxj8fhesIzxyDxypal5FvlWXKDHxtL6WR8fJ0Ut1/b0MsRXyj0Q8lx9GdfR3CfKYcHbSYYO7rhw3C8Rb3nQFfbpRVAx2gkasw+ki8Hnh2puo5VLkkDLf2AvymCsML3SEm7CTX4JPCjt+BV8Hj2SDinmDeiTC+vKHqpOkOY0wobxxS86f70RZjq1oSb/gKpxLisHasboWwHSz5WoExkTuLo12ignr33nTt3cRs7WAuxdqq4OOUysC3JFYHTwgDAePNpKJzQnDX67v3Igun6Lca5ADsqrdamy52N5oUfXT5B7wqH6XI/JEgNQH7lioD/b/8bfp9DZrfj2h4Q/uxmg1K99XAMMtBrtLI7R5D9RaIIoKEv+XZCdGBuU8aa+iK/ZsbZZyfLJiEiqNV3MvcVOkZRNvWFZsFbg53mZfh8acyXmnQASawSvUqafG9YQOTowgopKO7SbmtylsSblZI6KR3RULSpX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Dec 12, 2026 at 11:04:59PM +0900, UYeol Jo wrote:
> memblock_initialization_check() checks memblock.memory.max twice
> instead of checking the initial capacity of the reserved region
> array.
> 
> Fix the incorrect assertion to check memblock.reserved.max.
> 
> Temporarily setting memblock.reserved.max to 64 causes the corrected
> assertion to fail as expected:
> 
>   not ok 1 : memblock_initialization_check: failed
>   Assertion `(memblock.reserved.max) == (128)' failed.
> 
> After removing the temporary modification, the memblock test suite
> completes successfully with exit status 0.
> 
> ChatGPT assisted in identifying the issue, suggesting the fix.
> 
> Fixes: f3252a22d1f5 ("memblock tests: Add memblock reset function")
> Signed-off-by: UYeol Jo <jouyeol8739@gmail.com>
> ---
>  tools/testing/memblock/tests/basic_api.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

I queued this for the next cycle.
After the merge window the patch will appear in for-next branch of the
memblock tree.
 
> diff --git a/tools/testing/memblock/tests/basic_api.c b/tools/testing/memblock/tests/basic_api.c
> index 47bcdcc115a5..26eb2a82249c 100644
> --- a/tools/testing/memblock/tests/basic_api.c
> +++ b/tools/testing/memblock/tests/basic_api.c
> @@ -21,7 +21,7 @@ static int memblock_initialization_check(void)
>  
>  	ASSERT_NE(memblock.reserved.regions, NULL);
>  	ASSERT_EQ(memblock.reserved.cnt, 0);
> -	ASSERT_EQ(memblock.memory.max, EXPECTED_MEMBLOCK_REGIONS);
> +	ASSERT_EQ(memblock.reserved.max, EXPECTED_MEMBLOCK_REGIONS);
>  	ASSERT_EQ(strcmp(memblock.reserved.name, "reserved"), 0);
>  
>  	ASSERT_EQ(memblock.bottom_up, false);
> -- 
> 2.55.0
> 
> 

-- 
Sincerely yours,
Mike.


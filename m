Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E647606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2G2+7p5
Received: by kanga.kvack.org (Postfix)
	id 122C56B05B1; Wed,  9 Dec 2026 12:43:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D4346B05B5; Wed,  9 Dec 2026 12:43:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2B3B6B05B6; Wed,  9 Dec 2026 12:43:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C209A6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:43:36 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5A0CBA0486
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:43:36 +0000 (UTC)
X-FDA: 85525166832.02.CC8E638
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 99290140010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:43:34 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g2G2+7p5;
	spf=pass (imf09.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796838214;
	b=fBUASJoBcsthTtxVsXVX9ARENoEftlN0MH1IkFx3O4MZR04wvrRKgPhhn2O3qe8e8UM4Ma
	AAOKzPgZXnOzw5gF4esFwoOCzbw/3ua9tHNf159Qfd81qZsoCmpgqyfhjQ4aqH1gqNmztH
	h2+zeQCKoBZdjuHjRGq1sBAlapqkuJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796838214;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6qAsWim50/6HtiTw0M3bycgmUAQ/WqkDKKFlKLCcNxE=;
	b=l+3V+r5o4HBekGGgL0UIXRHJyJaQCJ0AXJpaPmdtMaWVJRg6kLTPKYgSz/jprMepUTdDC5
	vCKYYEj/4PPWJ900t9zed8a8ocCv1hV/oHzzquH0yaqIYB7apyNt+7I8ytDQssiVMDAGQe
	iW8bFjuUUgH+krzKCrbuEZnnGskAkhk=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g2G2+7p5;
	spf=pass (imf09.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7500540562;
	Wed,  9 Dec 2026 17:43:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAD0E1F0092B;
	Wed,  9 Dec 2026 17:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838213;
	bh=6qAsWim50/6HtiTw0M3bycgmUAQ/WqkDKKFlKLCcNxE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g2G2+7p5J/IHiKGWeZLWM1E6TQq+4fbVtcIOzmw89LS6tCPdPpSte8Kb9Byl9Y3S8
	 kEcbr/21gR+28w4uv6fbsWx5Lwe7oS9LxQXS9HzjHi0TsfnS1o+6yJDOOsWX/N3WnG
	 NoqFmNJ1nBcUasIFOWOXpHz0YO+Gos4wY75oOzUfvNkeLtu7ragHxBFpsOHS++Rk8x
	 apV1LpXgkb2JM57i6WeqvNcNqD30IDsMswQ3861docQNsmnlWVHlYXyUx1SgNYm79P
	 bfKyqz7bPtx6hgguQDKabusqmyX9QUXxAnc3OE9Pocqv5RWQilUUWGYLA8cDvd7ZZs
	 Aw6/LwYfAXHxA==
Date: Wed, 9 Dec 2026 17:43:26 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org, 
	nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Message-ID: <axmNiIUpdt0W8bao@gremlin>
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
X-Stat-Signature: dt9zpemyy4r364kimp4g7y4nsu83m6q6
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 99290140010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796838214-555140
X-HE-Meta: U2FsdGVkX1+QpqGdxh/j42UA+wa1TCVqnCK1sG2fTfxHJ0lRreKF6VNRtk52DZuXQ2olQDqQ6xr4YPfQv4445YS9LNcyj7+FcyWP1B1YlNPPMOPj2uMNqiHdszyD87bvVYKV81BbRDjN61+mX7TbRIsOjNSoW6YLLNgyZb1Yx7IGVaPt/jBDCQRvWFl62m/flgo23FGF9gPj1EbQ7F4BLEbAEVwByP02GxJnO3AzM63xyYvD1p6fyiE7ZK/NqDGAPS6fpzaewtTW9sMFO2KMrbtpteoBnuw8FkBR6AlhCgawB+LNHLI8EfK7vHVuaP8ix8oBLhfEZRmCgJ16L7N62k3Fae1lUyDRbVIKtXDC2zeXFHck2mG3mfnAWWXeu/LBDs4uSSa6H1ZlB3o9SRB3J6a1XFjGK3PmdS0rOtAMYaemThPDUBKRvK7uPRd/rJvj6QLz52VIT7FJhazxP0fU8hTur6sbMyhgS9sSjCe+0tFH/UtVErMBDl0dNS/C/g20dLfqqeU6JG/btLFaftzC3tIxqyKn7XRcOyDMsqWJOHMo2O8waHUQXhUK/+eDA2gtUqe7j1JIJaFECJ12Dn3oOZyK+vpLRPTIEFX7nihNsTh/jLZyn9ojlfufwPRxa1m4k27BktHZ4f8AcrrT6++bbFhCC8E9+3rX3eAMpg8RPrYJn/rYfjNcEaXmtPiKPVCfecjExpze6u3rQWb05gdlEMTW5l+YVe8eK7fWhY2hAzEe4ca+v1Ah7t3Rh9KacvAPbTndW9DaUzGVUDaTQ0+x9s2DsCRHIP6CIkm+tPbYA8nZkSNQe1F9OlUIBELQr0u3skCF6+yjDmxVmYoPxWmAQx5kv2rCph4d7Ie/twswOgbY/NAASh7ZVLrtN+/mv+T+WkOpppkcV2yRsgUxtgbZoD1chSo7fc8qRtiF1cSnPnR50kKE++K8ndXlJz+Hov6AD6yP0sUjKMUqYubYTD6
 1yfwWFlN
 T66Anx6SCyNDXSjnZboD4XzLyTocfPiasM/N/QL/2tXhOcfhxN5veM/xyuuSN6vIMpg5jSEwky+uLhM6TkUcUe4XITh9DxiQvssHzsjL8o1tf80KUybhpnxmc8+WM0MavHhbSXlLlcXfDmfWG9OjvkPg0mcsmAFeC76mp0HGDQEMnYd1YkDH6JOvI/sMRxGuMmjtPAQ32H4t2ExLT8G5upXBJQq0zTBBFKEjWXdd7nPqSGXFYJEQYiKQ56xVMLw/rcqXFk5qyVlmf9h8vE/6E+KtcaFQjHWoAEERa1iFLCo8f4kVs6KsYJwHIfKGmK6+RnI5jR2uSyCD5mvNrufcHY1Zdvwfon3XAVJYXME84EErac8xJwO1nUNUa4bkSRqHGoz3Lj9bBJ14nwZlnwQLQ6whezGmUWyQiPQ2oCCB/IjNi5sfNGC5LrMd8edelD31tOqZA8/vEiyUdvZdu6lUju7HYkiWxozoz4h6XE+nyTZgVY8x7c0O1RBlZ9nQS6PHYWyiaqXaVnVHz3CXbilpysElQQQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:42:41PM +0800, Baolin Wang wrote:
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line. Instead, they can only be configured through
> the top-level 'shmem_enabled' interface now.
>
> So drop these debug options from the shmem kernel command line and update
> the documentation to make this clear.
>
> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Thanks :)

The clanker points out that this was already all totally broken anyway. So if
somebody sets transparent_hugepage_shmem=deny that's parsed in:

start_kernel()
  -> parse_args()
    -> __setup()

Which happens before:

vfs_caches_init()
  -> mnt_init()
    -> shmem_init()

Which does:

	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
	else
		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */

So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)

For force shmem_parse_huge() does:

	if (huge == SHMEM_HUGE_FORCE &&
		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
		return -EINVAL;

And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
somewhere previously.

I think probably worth mentioning that this was already totally broken here?

But now we have an issue in that transparent_hugepage_shmem=deny previously
would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.

I wonder in general whether it's worth having a shmem_parse_huge() failure
fallback to 'never' rather than to the default?

> ---
> Note that this patch was split from a previous patchset [1], and renames
> the parameter per Barry's suggestion.
>
> [1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.alibaba.com/
> ---
>  Documentation/admin-guide/mm/transhuge.rst |  4 ++--
>  mm/shmem.c                                 | 12 ++++++------
>  2 files changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
> index b187d618452f..0a8265d1cb55 100644
> --- a/Documentation/admin-guide/mm/transhuge.rst
> +++ b/Documentation/admin-guide/mm/transhuge.rst
> @@ -389,8 +389,8 @@ is not defined within a valid ``thp_anon``, its policy will default to
>  Similarly to ``transparent_hugepage``, you can control the hugepage
>  allocation policy for the internal shmem mount by using the kernel parameter
>  ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
> -``never``, ``deny``, and ``force``).
> +four valid policies for shmem (``always``, ``within_size``, ``advise``,
> +``never``).
>
>  Similarly to ``transparent_hugepage_shmem``, you can control the default
>  hugepage allocation policy for the tmpfs mount by using the kernel parameter
> diff --git a/mm/shmem.c b/mm/shmem.c
> index b40ab9dd3671..a233b18ab38d 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -675,7 +675,7 @@ static unsigned int shmem_huge_global_enabled(struct inode *inode, pgoff_t index
>  	}
>  }
>
> -static int shmem_parse_huge(const char *str)
> +static int shmem_parse_huge(const char *str, bool allow_deny_force)
>  {
>  	int huge;
>
> @@ -690,9 +690,9 @@ static int shmem_parse_huge(const char *str)
>  		huge = SHMEM_HUGE_WITHIN_SIZE;
>  	else if (!strcmp(str, "advise"))
>  		huge = SHMEM_HUGE_ADVISE;
> -	else if (!strcmp(str, "deny"))
> +	else if (!strcmp(str, "deny") && allow_deny_force)
>  		huge = SHMEM_HUGE_DENY;
> -	else if (!strcmp(str, "force"))
> +	else if (!strcmp(str, "force") && allow_deny_force)
>  		huge = SHMEM_HUGE_FORCE;
>  	else
>  		return -EINVAL;
> @@ -5920,7 +5920,7 @@ static ssize_t shmem_enabled_store(struct kobject *kobj,
>  	if (count && tmp[count - 1] == '\n')
>  		tmp[count - 1] = '\0';
>
> -	huge = shmem_parse_huge(tmp);
> +	huge = shmem_parse_huge(tmp, /*allow_deny_force=*/true);
>  	if (huge == -EINVAL)
>  		return huge;
>
> @@ -6047,7 +6047,7 @@ static int __init setup_transparent_hugepage_shmem(char *str)
>  {
>  	int huge;
>
> -	huge = shmem_parse_huge(str);
> +	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
>  	if (huge == -EINVAL) {
>  		pr_warn("transparent_hugepage_shmem= cannot parse, ignored\n");
>  		return huge;
> @@ -6062,7 +6062,7 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
>  {
>  	int huge;
>
> -	huge = shmem_parse_huge(str);
> +	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
>  	if (huge < 0) {
>  		pr_warn("transparent_hugepage_tmpfs= cannot parse, ignored\n");
>  		return huge;
> --
> 2.47.3
>

--
Cheers, Lorenzo


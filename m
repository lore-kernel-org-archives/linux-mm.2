Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 319D6606A324
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OplU1G3G
Received: by kanga.kvack.org (Postfix)
	id AAAE76B05B8; Mon, 14 Dec 2026 17:34:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A830C6B05B9; Mon, 14 Dec 2026 17:34:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BEC66B05BA; Mon, 14 Dec 2026 17:34:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1CCD36B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:34:57 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 856A3C01E0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:34:56 +0000 (UTC)
X-FDA: 85544044992.26.3D520F4
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf12.hostedemail.com (Postfix) with ESMTP id 75C8340003
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:34:54 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=OplU1G3G;
	spf=pass (imf12.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797287695;
	b=4Lu2ir6GvPj0+QXngCfo8HbKzA89VOyawDAUwWvKOZvzC470yiw4+w2dVOFBilKKhwxpAJ
	tyPvbFjx00/68zmdNanfMd8i/BLJE5MfTdZY0EsBPO5BOnR9PCPKjzFgKUt6s3op7vNY7A
	WFh5aV0KzTs6KrqVZlmnWp97Fx8KPhc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797287695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/VdQA5ZCPzM2VAHaov0tHzb61O//bJB/7cS8PQNdxhU=;
	b=GxEYRv/xsV1gJodHlva5gR/S6ZIaxMigkWBfxg046d6joUtU9CQxRqu5YRK0ZT/rX3w9k0
	LqYhMQN4UCcvoSGGjXp+bsmB3cN5lXx9v65hrbPWyJRxNZI46PTNl5Nf60W+wezcp2p81U
	MiIcs23KZXg+FAgtCYe25ftRXeECTBw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=OplU1G3G;
	spf=pass (imf12.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=/VdQA5ZCPzM2VAHaov0tHzb61O//bJB/7cS8PQNdxhU=; b=OplU1G3GhsxD3XLV5/vSPJe2Cb
	vvgzCZ+BQCI9XgKig1qXNuvByIKxqCglF89S/vS5gBUE+elDz6zyqOFMs7t9Zl9UU2FiZaJZ9jN2z
	FxJoL/WQosGa2z7fZ/ZQepB1UyZVj36KJvh+Pl+jeAzFVTBh85KUcNIX4cZOvihezC+TbblKZgaUl
	f2DLthW2iuAYoOvyJDfzFKMiEPP9A3jWfJcEeCy4H7uokZDYI0O+4qGvbWSYfSZbur/JB609vli7m
	xd6yWIQYiw//WDsrz40fqAVM8vTA0uURnK8gkiNwbfJ4BXSFaxBZfWVT1F4r9ppdXNK3svJPOui4B
	Gh/woFmA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEdA-000000094LI-0Xsc;
	Mon, 14 Dec 2026 22:34:52 +0000
Date: Mon, 14 Dec 2026 17:34:48 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Baoquan He <baoquan.he@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Frank van der Linden <fvdl@google.com>, 
	Jiri Bohac <jbohac@suse.cz>, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Vlastimil Babka <vbabka@kernel.org>
Subject: Re: [PATCH 1/2] mm/cma: fix wrong reserved CMA size in log message
Message-ID: <nfaw35qd6zjnk7defy664ecr5avjpyznoxy6vccacmjvb2vb7r@l6jc32bpdg32>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-2-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214174009.95841-2-ekffu200098@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 75C8340003
X-Rspam-User:
X-Stat-Signature: 31ygqkiati6os3dii1appdqsqo8yunoz
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797287694-855952
X-HE-Meta: U2FsdGVkX19ELLn80rPbETb0PntJiCEOlJCtrho41i6fvRfxk18DxnHzmzTXk6TfnfWT33LtZj3kdLnE172gZ8BdSHxBMOjxZerRYwKvffvAX3kzIPnS6oMYDwIABZuloN2WvPVkpUYyuIN/0oHLCWXcQF3EhQGUF3EqVs+UTxMkN+Lrj9PNgEqjEcP0SNi0kq1RmujPeIdJjlil6CYahwRnnqsraVn9L3UJOohsKIm3WOv8N89Dsl+ixfEzLxGVq96aEiN0hQFgIvuhfJYz6pDQDv7wJHe93b9rLgz47o6YIAKxNxKeilq2ohQPC+P2knU4GOXptnX61gN6Cs5FSf0vBnD+rba7JKxU5ODQ4cVrARpyXmockoF5F5ffV2qxhhMddPauFQFwFG7gf1Fgd9BV5I8F9uvAcWd7JwiXoEkGcJtMLCeKmz0Kuy+sidxDQcosBfOFZlCsuobtpYXKypNrL7wsjO1N6OpBjHclnoDhrd2Zr8xZKfEJgr+afIGPP15MF5fVlEXlsDOIBuVxZ0LvACzvuT8PsK529LrMd1b30/fRmYc2FjPmROFTgGfrB0uQIKVcpn37hgKqVGznKzOblj0wf2Vws7VldfOsDaq+CheX0IgokvtSSe/RTmV4+KGIF457M6TEasLZYlibho02gjhwXANWdq0kijXuS3VPY3AuTkg6HM0OFEqDcLPyptwkTww60hSYj2YF+607W5oKagXbUUJIFCKyxaaYiz1J7oD93XvRiyDKd/g1lgDWyCud70J23sdpej0QJJ5EgcY5x0KfzkLjuKvztZsYw6ws1O2o4402QURhOr+2rcQm8E1sk9lR7vpo+kIPnM1vYmnxgDaXiAOrcPwsNym2qAl3PRK3bloKmGQhOw6cn3lOS5AZ7I8ph8NDy6RyLk5OmTKaibvAvnA1+mxeSt3GwCkK3CTcMkQTTNXSBaz2rhRrdZBPr0zwRJlXUdQSqi4
 NkbZyxis
 IPwbISlY6ocVh2tLMqvk72/QWWFPiV6tm7bOC6zHE3DTWUNdq+ng6/2l5sCN0L1mZxbrR7nY4pvbeJslH+4NUYQSGlu99t4c4fMlOYHMzTk3HQhQdq3qTGoV7tkWkxabYU8pNOdxjcBNPmZ7x0edDmDrTPQJz0+lu1ZtWaM0vhIFTaC8NKdo23nS5fA8uvPa6bh4Efi0TFuWdtwxCzSd6DaXDQzPOVbCd7m4Rbn8Pivpj7oW4PGz8cw37Yel73sJel4luX+WgHs3O8V3Y1BOEUAlwcXWD+c+uN46GBsUGJK8tci4OYNEmEsjfs3kbsNYWm5cGe+iFSAm4bPVQRIjtyCMySvSHNDY6dd/tsC7YHMJvBPXXVImwK+edkn1dto04paMCVrHh5UXk0gCm3JGUS3J4adw3Ax7qhagOslh6o1TTxaGLjwXZ1I1Dwo6DkBZpqPxiuG14rIg8A/5TZQ8rygr5loytzZqY6Y95PGQYMdUJ+OQVDDcbzF2wor0O2Pgt2UQJy8OZzQrRCJ8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/15 02:39AM, Sang-Heon Jeon wrote:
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

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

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
> -- 
> 2.53.0
> 


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7648D606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq+FN4kQ
Received: by kanga.kvack.org (Postfix)
	id 8F4266B05C3; Fri, 11 Dec 2026 10:47:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A4F56B05C5; Fri, 11 Dec 2026 10:47:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E2556B05C6; Fri, 11 Dec 2026 10:47:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5F4036B05C3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:47:08 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D1B20C0A95
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:47:07 +0000 (UTC)
X-FDA: 85532130894.17.A3CE325
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3025780007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:47:06 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nq+FN4kQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004026;
	b=fyjCQIcNEZlBTV0pYJjVYabx1mA7FbT4upZECPMD06ph6YyguYYWhoy4LqsNWSJ8V95aFO
	i/xBTxhF0ij8g6+l5Aa45N6YXM7EKy2w6M3M8SRc1rLlVzSQb2sXmOOxP1wE/XIBDsZxpI
	fOhoII8me5jtdfv/ZBbK0pRcfS2D5H4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004026;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VZvWAvois8CBUgIVcamX2ZHNA+v2R02waCBAlFNS8Mg=;
	b=JHVHa6B1+p+uaTvuT75XqRB3AyiR7RoGR/pfmcBHUsBzoMYHAJ7WACqJr5nkfviQpBDVIB
	FhMFOWNUuyNqNX4l6tC6pJUhs7uvGZog2qSJUiJuJsen3kmxX2swtyQjr9fD5ocmjOtURI
	mX+nzov766yNhWUOKYuQl4fXLl8FWE0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nq+FN4kQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 44B5944DB7;
	Fri, 11 Dec 2026 15:47:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D864E1F01569;
	Fri, 11 Dec 2026 15:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004025;
	bh=VZvWAvois8CBUgIVcamX2ZHNA+v2R02waCBAlFNS8Mg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nq+FN4kQrKeIiyZZaQ+rwlEZ8lS5i3wZRhmw2NFlz4+AgzNSb7LNfPaZciTbumo7h
	 l5zwmAdcP73J/g1Q1OpWLuRI+8Vt463rBVnNDpnbAx/i8MLz9aiq6vxS30qQvdDMcu
	 etumsi1XqhymLhkj5GR0Pnt29KsX6Ly6dSdQTiLCIa6uGGHpKCun1CQh7xADFKVfp/
	 PfrFLW0kAYJH1UK8X8DujK50i/dql/QbuI9Dh0HjLlAXL5+qwsA9+gORmoOrsdBT1a
	 s7sLvvqq5sWu3qa/RNtuRix43WRXI3Y0cNbcHVlII9Uit68/H/UIzvvE7mrcvE3HPt
	 yRIlkqeHb3yTQ==
Date: Fri, 11 Dec 2026 15:46:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, "Liam R. Howlett (Google)" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Jani Nikula <jani.nikula@linux.intel.com>, Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org, 
	Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>, kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
Message-ID: <axwa6R82B4-xK9wZ@gremlin>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rumemqduoz9qxzch6xap5cgnbtfhye14
X-Rspamd-Queue-Id: 3025780007
X-HE-Tag: 1797004026-135514
X-HE-Meta: U2FsdGVkX1/tV5oQkxJ5hxzVzGtRcf531wSk5nCaWXbs6good3iGDvhJfR76OolrCpYjKIDPagms/baoWP358toxzzTUAdDPSkqQX6j1F6+kF1NmFsu60G8NGfHRsAWhIx7qZYloWTP/E/2svYyLhulDJWYA1u36dSW4ws72gx4vBmei2u5koGRSSXMl2fgYZ5PMX3ucw/tBIVABMIWkW6Mee7NiTd1dY3jDVke9Al+paY1N5HX9eEZ+j5wNEa6bMwmXoSyRCikVuJO4268wO/I87SK2Hsr68iHLd1/m5bY1Di7ZoxXc678NfbDAUi2t9/CIxksYZfrogZ99Vkc/bzcLg3kWOKDvtmEWzJQIge1rnrusVFjiuu7LJHT4s/yDHnQWni9S1MRZrw3wHvJeHxCJReOsZoAYJAw0DcZ9xTdfnjJ0/Qc28ICgdUvGYYOVf1F/OTYazB3p09q8y56XSdoQrjnnWDdQAI7vvPB44W8gFjBr7z47Kl9WyZAAUwZRvhAo3J+mvO8sN5rlYz9rczthfDueHleQng8ZRApu4qviXz6KdnQ4l+oIPjGgWtCs5tt5GFQJa2iQiikMO8wkubwPDdieUo4RWs5sXCa0Z4QJj5pDXRS17jm5EPQ1+/peRxDse/mAUEZ6gywKNQy91aGS+bCT8PrfyhvKIdiVTGOtBRmGoZy5+2I9F9xCjc+k5lyp+ym7XvAFvDuFvQWFmIRM0KEDK9ofDZ49Xm0hOJ3AYCnIU/RkAa6v1LwhKWuKscighNAmMDXVpdEgirP7rElAPU99H95qtMujrTUievLZIUPFBQJ+0RxcPYrXtonYCnUVh51xKrNTPL9BKKwWpMbrq/0956bIXmWoz8PyPrzE+ghkn095lBmepoz60ATyQu+bjYwzk1zvvjm/csEnu0mkS5h3vVGqpcbICZwpCQWoA1yLHxZ3R0DN6iqEZvu9db4y5SXea1H4e36ZCQa
 yBgFiLV8
 S0T2EAUC4+T1biz0OrycxmXlgBR8N5qZ+vJM3jCGJ3FfbK67bHohR/FdYOUv8s+oLC1amgo52j/N+wtgTG9v/LCzcqVIFNY6I5qxo6BZWfOn9PiAslZiEcM5Su/zZXhynuZ+5dqcYsuwGBnOwBCyhwV2BBOFAr0C4eRVi7bbR8A9vFmrEH41vA/5csfR1IGyk8TgnQTbigAB/b9YmfsHAusaCSggaRqE24mmYXUbP4FJGLGfi4YHE2EOexOf6lGobyWn1lKNqyNwsZlWL4XckDlk7IJv9eN1XZI4ExjWMe8QGFG8zW27RQX08+0MJoCFxJxhRQImmjIepwR+37QPv/nMG96tMRhRcsiXfwW54vj8cj4G2zcuM5oI9TKPAenrwFmow7enKj0+ZsGhz7JL5yVBVXdb4m/vOqCgOvz29DazPgvQC82zgZriEAjQx8LP4V+FB6qqm3C13iSgaDrd5balN6JsdrEaZRkTJzBgpgOsmTTH0o16xRwyDLP9KIvPfmNJZZB21zwMUdv3xNckac4wQQk7FZ3X4+4oE9PsAbYy+UGE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:38:10PM -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
>
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Nice, thanks!

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/memory.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/memory.c b/mm/memory.c
> index 7a0ed3a9ed2d..9abcc4e3a06a 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
>  {
>  	return __apply_to_page_range(mm, addr, size, fn, data, true);
>  }
> -EXPORT_SYMBOL_GPL(apply_to_page_range);
> +EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");
>
>  /*
>   * Scan a region of virtual memory, calling a provided function on
>
> base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
> --
> 2.56.1
>

--
Cheers, Lorenzo


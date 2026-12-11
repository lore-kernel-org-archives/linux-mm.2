Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D0CE606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gqb0oUud
Received: by kanga.kvack.org (Postfix)
	id 507526B05B4; Fri, 11 Dec 2026 12:17:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DEB46B05B5; Fri, 11 Dec 2026 12:17:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F5646B05B6; Fri, 11 Dec 2026 12:17:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F12C46B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:17:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7ED0A120AFD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:17:56 +0000 (UTC)
X-FDA: 85532359752.06.9EF206F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9B0B3140014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:17:54 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gqb0oUud;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797009474;
	b=fnqlH+NCK5Ynd3g3m/Wq5UZ7wShAOdOOveu2CrufZf8UVXnuBnc/4GsUrUy5dAmv66J3gl
	uhnsz59W3IAej6acRJvmzUguOnaULQrPYVZgKFHsSY5uDQrA2FmYRAHRox2vMZFqbKfPAm
	Ucxaf15Ob2xxLHOakkbXLGzqtjv4/TM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797009474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sw5w9Gb6cAf0mNfab98x0YguHS+vgS6vIHbWzEtE/bU=;
	b=irEaxUhth+15u5Jz45eAenEk+4ws4KAqkYaQ7gYXt9UPhRMWPniwsNvlDf3RcPikCmx9JD
	ttR8Yi5WoEcoeleBobntzDkgc48jMcg+lv4brkvDt30mgtG/cxlTWmByvwb5BTWJICagzA
	QTrtLpmQg9NQJyQtGEl556A0/FyNulU=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gqb0oUud;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A21D442D2;
	Fri, 11 Dec 2026 17:17:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85411F01562;
	Fri, 11 Dec 2026 17:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009473;
	bh=Sw5w9Gb6cAf0mNfab98x0YguHS+vgS6vIHbWzEtE/bU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Gqb0oUudPJ5hrU+Ru23aOJtVvFu3sqhYRyu1fRza+6MImwh47oOMlUn/MA4Y43GZ6
	 ONXhv6qi6+A80khNvXFuEclHGs1Efa+lUIqGKsIm10W+yxlBSa5FGLjtmYmkY1sxH2
	 lGUVHHByUkwzakNnosG2CtrXo94791XuNLYL75DJOh9h3TZczPpGSfa6WqnHouBG7B
	 cJP1K3pwRT/+ff/c05cBlusGSIknZXC+B0HhFX/VcKbdODV3a4JuQ6imoB0xd6OjE3
	 C/yTDWqawgkTZicNXIZ5EuKikBvuPZD2OV9ppsSP/dzwUpOC3ngMCU466LLV6X+Nv1
	 yoYDsPUiWX9+w==
Message-ID: <324a1d5d-728b-463d-b60c-0ef5a30ef52e@kernel.org>
Date: Fri, 11 Dec 2026 18:17:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>,
 kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1wmgx1ug6e1ffb1m54wat5brio4pg489
X-Rspam-User:
X-Rspamd-Queue-Id: 9B0B3140014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797009474-762943
X-HE-Meta: U2FsdGVkX18X9Z/OLbTAxxynpFVVsA+7SOo/31V8gsX77TyqpnFksU8/XXTKlpY7MpN6I80rLKfUpcEwT2RLFbkI12ziIFnzyZqUpz/dde2X139FzWhl0C5s9mBGzV2XwFBR2FoDScbx3Bm6uzxctAzK36U+0QpUjMWdUxzAIrGk4CqJRYCMX0cDbUleK9sXH6+Oi+vZKZm8KrxY9P/YiMrGGOqsWsniIDjj6TfEIx921KS1zddnodgGfs0IDLF069Uu84mW1C0+PgyxWTkcvsgHJQpcGb/5+JTX0beAchrwRO9bWOFXFIxT0SlNpIhbLA9hm49eO2rqQ0stsMC7d8oaSbqHuPHnZ/O0jFJhEU9fZcUVA1s9/p+J/69li5qKnQt5nmS1npnydRzx47m4wTaR13Lv7N6Mq4DSz1MnBPUO1Ue0mAcvv+syjQ2wLkZTfvr+kGuKbuJG8iu5Z56d/s2FN+Ztyp+Yuu0nTz3qHnNLuGQZn6YiGxcw0kjDchxbH2t/ITlUHbbRo9wqN/5ndW7wfntJh1A/270cfWdmEhSxD6IOMqeu98J3yqopvtyt9pdWA0us5VKz0uodwgwRI5AVMqAOVxGypqQDBgJ6sBwKzer4C3ds06A2Zz1WQ5BaNPjOl2fqLzJEhjQzzv5BMW1ej5XtEwKTZUX0/kv/+RyB39270uPT8M8NERCgOEoLvsF4kV50+pqqmyc6smkgU85J5Zs1qrODpivms9BOdzUUbXex3oqFD6/GiwGReU3/9yfpGJlIWcX7fv2p64fDDDOhhsvOUe6CZMvGd5Osmuzy58ShiPZfDAnVAY6jFmDCdKl5BYndDC8/6pKhmIXu4FVXGtdADooRGMUgVhEtinTWxIswurgYupjOvhyUNjmCLRNFmTKMvxbCE1NB5ezXEoxaRZOHxZGUopoexNPMKfrEdgn+v7siNKeEaviXsEaPSQwzosPiQtiCXIdodI3
 ILp/wUzw
 XqynfjIUR72cSbqKkkc5Cd/bouqFXmtmMgg4eWOcpCC34SvBkXTWEyVehJ0PMiqssSr+5XFB+j5Xy2z8r7mMjST3EBmRRcvB/yNQz4/ntCF3A0SKxjGRwhFK8i89lglrR+nZcgA+08zfX+d3DPRx2B6a1daBoTqXMXCe67bjvvEAAxvRlXBHsIDPVlC2JDz/1LzzQ03AmnfYriEPmD4rkDFaYz8qOgD8bIJHCHd8xbydfKjTMmKdb0kkSaczpE+5bd40XC+bsIl/ANFGJRevixNOLqiBdVLeDi+b4XY+2vNTFl2kMW/ZDlLefpK7Ng5zDjVnnsN4QZn0JLQsxSY+m7E9kLFkG0vVssAOEcpDtBEZi5hhoFyQXoPwhvGMehAlmwG0Rm2g/dkrn3ndtaadsXTSAYfySWGoNu5vuUXqwDYzWt5DoBn3HjLWmaNuN8ulm1QdZMiyF0dcZ1yS8T7z9XUiO+xMU11ybwT3rVFVsl6Q89wQwRBis86iCseyEpSUSS3YUzX805X1N6A+Za2MHHsvnHfRIu1TeSOKEPC9H9RIYgNITAHlnwxkH8w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 05:38, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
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

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David


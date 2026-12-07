Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83315606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NsecGSam
Received: by kanga.kvack.org (Postfix)
	id 7EDB66B05EB; Mon,  7 Dec 2026 11:07:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7777D6B05F1; Mon,  7 Dec 2026 11:07:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 665D66B05F2; Mon,  7 Dec 2026 11:07:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EB8416B05EB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:07:13 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 54798C0A3C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:07:13 +0000 (UTC)
X-FDA: 85517666346.13.2341247
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2E05CC001F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:07:11 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=NsecGSam;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796659631;
	b=Z+Pmt7a/Moe6rXWb57JLPR9ciwD8j33g/tRBeaq0BiCnd86pUOiTwVJ05UoNhrRLUUGANB
	+4jsmQsaAD2kPZ9ZJdpvVwijoz/AoeJ6SY6uun7AzOvelK1FZiKu4J3F2ZehqwbHjwDYZl
	KOi7WFGvUtB8CFBVTlk6X08HRD01iyY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796659631;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0T8BJFiRXDloEn/EKETAL9O2kfTXmFN1W+rotcIGKQg=;
	b=2QQTqymZDNCH6T1Ovk8k8KIlC7TbCtgNpxWTupcucZ5sLpNaegR9UWFqK8Dklohi+amivC
	u1kPmhk+XbwUC5QjBE0+RmpMVlVEj18WIcX+rh1JVsxJAcBL3MH69tzsxNon4p+gNS/icE
	JB29q3z9N5+O73U0L5+GjqXcxBa3vr0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=NsecGSam;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 421B51476;
	Mon,  7 Dec 2026 08:07:07 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E1FBB3F632;
	Mon,  7 Dec 2026 08:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796659630; bh=SGBphTOEld+iWC06KSqPmeuqG7XLxYL0mahFKx9xZCo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NsecGSamb0MjbMwl+65IvQw3iU6iwueFtAxVpFXsyVZ8U5n6w25HrHJftGYNndqP0
	 6wzihRP/zMfmIkyz3U0Nc/CJILppGBxnLPBKp6+2FxK8PpiJN4SmNIXsFIDKtM/zuS
	 FcL7zPkccLbUk9WqN+tU8rqTrbBqbK3IkiilTuN4=
Date: Mon, 7 Dec 2026 16:07:04 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Harry Yoo <harry@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>,
	Kees Cook <kees@kernel.org>, Chris Down <chris@chrisdown.name>,
	Koichiro Den <koichiro.den@gmail.com>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mm, slab: guarantee kmalloc alignment for
 kmem_buckets_alloc()
Message-ID: <axbZqJ_pP4fHxe11@arm.com>
References: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
 <axbHZVUUgnBVoCGu@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axbHZVUUgnBVoCGu@thinkstation>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2E05CC001F
X-Stat-Signature: chnkhexs419xqcgd3nq7i69w1euywf9r
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796659631-511577
X-HE-Meta: U2FsdGVkX191UDgIYLS+iVC8vUfhLGC/3F3J+D51vhAb+7Ufwg+AoiPwHh13oKIe5xHD5LC6oYmw8R+zcPCaYnRDn8tDy81T+cBOrzqElMZr9GbLdWsBq9L4yPp+qckWp2Q+fELxRrKvW5JbRZyKUH2qlwtRnDVxg3nBnqnlb75wlWyXUIFmpxfLKiuOMc6jr6qrSOCqYqaF/jbJe3fSV9xThHQ8Xa85FTpJQauvdKYxZHKPAbHf7PIFVviQl4RbZnljDCoUUyP4LwuOrG1pD9ndHil/LqnkagYCQzUpKhejWZHssnyB0L/vblMEJtGB10cmZUv/Q5mcaFHL5tl+vsQAY3f7lv2zrIX+OI3gEK8ZK2fWyIZUejloyQTzjlhNmdzGwlZ0LEOonR16AA5p6cjMXy35rbADkUTxTyJDmTsOLXo9iIbJlPB7ZJrPIpKDO4ysOvYFg2NsjTVlyZBUi5b8lA6zbm9otbZWs+xNWWaQEC6EnBrypXTndeOsn+TAdERWg9+Fr9flznL775OD1uMP73RHRMVbDUw4PQJG7o9qCsgc9J3l5FgbZpgd+Hj/QUL+1Tx/o1WwQAat19XsxQS9StKdp6MX2shVg6bYkwjkqOMCm7Qn72OJG+kwfF4qt7DqssWCg4Yq8fMvul7l0GkwAGIRMDfRSWRRtIJUiVLT7uL52a6aoQkwq84TweLlduNLTII519EqnxaJOAtOOOhNWkfVJOHvkx7noypzP+DvzW9obUhk/P5dcEpUdoMGcvNyTPt53IsnMEyE0apUdWIk1YmjvuPk7qQNKyb5lws3GcZXLAQwobIYfRToGI8NHuucBC9fgBvdqj1lm86tGSoJ3xLW/dDoki3G/7X10/QhnOo6ISbPuXBbttAQlHfc5aYJPRnRaloT+JW+aCAHS3kMk5Pdjv0w3gWyacF4CgTBGR+FvV5NhwBQYL67Bs7bUqPO0lqL3jBIpLsFAEU
 Tp3IOnEo
 ikHtKy4eDxnAD9BwYydjXr5ChAgBf/hgxHZ2sQ2s+xAHfuApO1NNjZgAhZdwvbCXx3rz8RpubF8bFKukTtClsmeOxZ2sOWGJ2oNLtdQfKTUw39qVpjrwkenhS8BayrpRUteRRenrYyQoMOEEKIdTqNw4VQkOh61Gdgtr5LdVszqLbOue/kV7CZF7d5fI1JqeaRvGOjPpE8ok021SXd3sLuRPDaAJwccvicXu6HQyqMQUWTrIqnWalptj837M2D2K7G0Drmlx0I1LuM+HBOlLHp1fcjbPZhWZoJam69E//cJrvXEoLdLS486ER1wJT91OiyloaD+CO1qycvUtY5xKBnfEhKt6xlhi6uYJVQuhHxRSL0wVvgozxScGGOry58XC83O5s4SE68XRZ7V+iYX7gpi1uS3End/WWoDEFxCZoJu6kK3RSCRM0UfIh8OvJ0B70MVs8MpMCxRtxtILQ/j1J/2wc9lkChTWQKoDznF0N0GQonLAyJ6XkwQwvgIBh+9pP5mXeSBDysOaVaVa159YId0nkyWuT6x1cyb1ot8s0Z8CQAAACQ2sNIp4MQtB5ws3Gb/GUSwNFTHylT7hTqymshM+DFYbjw/9hjw6LjLjeIKQcSDBlk5pdW1Lcfu03J+mxhO/g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 03:34:48PM +0000, Harry Yoo wrote:
> On Fri, Dec 04, 2026 at 06:17:19PM +0100, Vlastimil Babka (SUSE) wrote:
> > Sashiko report for my patch suggested that it broke
> > __assume_kmalloc_alignment for kmem_buckets_alloc_node_track_caller().
> > However it seems to me that's already the case for kmem_buckets_alloc()
> > which does have this annotation but indeed the buckets are created with
> > no special alignment.
> 
> Uh, I thought buckets will naturally have the same size & alignment
> but overlooked that buckets could have separate alignment e.g.)
> due to debug metadata or KFENCE doesn't know that it has the same
> alignment as kmalloc caches.
> 
> > Since kmem_buckets work like a private kmalloc() array of caches, it
> > makes sense that they provide the same alignment guarantees, which
> > actually goes beyond ARCH_KMALLOC_MINALIGN guaranteed by
> > __assume_kmalloc_alignment.

[...]

> I hope we don't need to guarantee kmalloc alignment for buckets in
> the first place but that's what we have now and this fixes the problem.

Yeah, we do for the DMA bounce checks. Some search shows memdup_user()
buffers called from i2cdev_ioctl_rdwr() can end up in the DMA API.
dma_kmalloc_needs_bounce() makes assumptions about the buffers alignment
based on size. The patch looks fine to me,

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>


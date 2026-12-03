Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7BC6606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GySA0bjL
Received: by kanga.kvack.org (Postfix)
	id 0EA106B05BD; Thu,  3 Dec 2026 06:57:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C2856B05C8; Thu,  3 Dec 2026 06:57:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F413C6B05C9; Thu,  3 Dec 2026 06:57:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D8CB56B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:57:14 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6274A1A062D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:57:14 +0000 (UTC)
X-FDA: 85502521188.24.C58ACB8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id BA06CC0010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:57:12 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GySA0bjL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796299032;
	b=IxDlJjOcT8JNKmzM3LLKuLrAB+UBuAhKoYYiLQyFktjjEkBEVjOyuOLvtKcRlTgLIdIMjE
	XngqNSBRZP6MDFamj9zpfkSTnbWAOr/OWzrsBxMvyPd4fRKUdfgEcVeouBhWJ7z09bsMv9
	X9j4neYMuMue69FixDK8VB1iRx43yFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796299032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WYeKrjK28/E/GfsD0CQu6pm7FaEOC/CtDV6OTZ+zuqA=;
	b=VsxbnX6pdtjyUOHCSw0pPSsDgGVNbKwU9zpT/B8ne8dquljRKRvr6imJiHVEBttXSgOup8
	a4bacPzW4Vl2aOmEKTeZmYzSsV0kyK6jzTL0d7MdidazDqEbKKboY5plcdiRXfIxNkg11W
	QfqOZFqtWx94BnrLqiZhcz2tisrBk0c=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GySA0bjL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 98E4861E99;
	Thu,  3 Dec 2026 11:57:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956F81F00893;
	Thu,  3 Dec 2026 11:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299031;
	bh=WYeKrjK28/E/GfsD0CQu6pm7FaEOC/CtDV6OTZ+zuqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GySA0bjL2qnkYHFwfnWrP03czmQhIOZXvjP5OWlL5xsAc7mOLRFjyKkOk3C3+Hmjl
	 CnJP53PW3GRAOYhB3j8YfH3DVu6Bu6+Pkn5kkxTk4JHJubb86BZx/tsMFF/Ei7ckRv
	 LaigMwr0I4oLt2PEbvgwwdadEV2PBio9xTdaFWwcRiDs5CVTeIfsbtcdrMlSGlMp4L
	 YS2Rz+FGk6HB2a7UvhGa2k/XhqMtsld+s61j4rUD+aw/CadsyPHpKGc/f8+iOSpuur
	 J615zNdvY2XB85+fKMvLo19pcWEQZFROHd4TPyOlcAry94FXb45Y/xrqRa5bywuYbm
	 xgfWrlWeVdQpQ==
Date: Thu, 3 Dec 2026 13:57:04 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: pasha.tatashin@soleen.com, pratyush@kernel.org, graf@amazon.com,
	kexec@lists.infradead.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] kho: drop the handover if preserved memory can't
 be reserved
Message-ID: <axFZEDbsV_v64dze@kernel.org>
References: <cover.1796126791.git.chris@chrisdown.name>
 <58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: BA06CC0010
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: spp8haiz97ft8ox9oxwi8fxk1hwm9ftb
X-Rspam-User:
X-HE-Tag: 1796299032-554760
X-HE-Meta: U2FsdGVkX194r24ePN9PsWjBaK+A1LUJ43+uEOm2enzsU4rjm00bnlI/R7B9Gkf/Mln4Zf0t/Gh8sDhMIHeKTWr7RTXHrzc6Z3qRvjKyd+N7wAGCuvNHPzO/xo2c+8lb6GNjQWIGUUmztq3n+R/5ykrgak+M2HtjRKRkPjE1OcGz41a88z34jrpkbSreDQE2sdibjcTEMbqW8P/U+EpvwwCMrbwoadk4itjXt1bdcwcyJ6s46nb4o6l/fN7ceLjta+R2I7R4oZe4qLpD63lrcroTlLBEdFWcI4ksai0m1eg07bI4qr5ueV5N28Ljq5XQ73mpXwvsDm03JKRGWBqWQaFN5BEPqPFvHmBOPXbLpZfyC3AhRnD8Zm+zkyj111io+YbHSh8bHFFHff4yqq1JUBN31sKIkOIC3oBY0ovRpwoqjIDrigLhxp3JaTUIhNbk7TJ66VmJAcVi20uK1vJFtwqEX1cyudWKdKGktO4GLJYfY2+81mWFgnVHYoS1M+JTc/pZMp5jhFTzU/H2Aj71FPHOgYvybycVG4vA0HRi4gecQ0gc2LGs8AXsowQQUo49bNSnVjMjvGsZbfO/1Q10fSeZAyrPCJuHQhtH1zyvQKBWxRTTZMdBjOsiMeU80D2+uXKXBmQ5ggKU77kUnNIvUNmyoLGvcmsiOPj9QZ7NVr0t5QzbLTcr1vqjTFT3pgX0BY71O0r8IAQJs7H8F1llqVsVV7eMBjnhV9+GZsh6q/za/IjOAOE6Gc3MW4RQ66m3yHUkqUjDfd5qSYQmOWg67RVZcfIy/hoJ+u4i1Dw5LWTHvHiVZWJuKFUjNiK/p6f1sTdgrqVcjhFjF7UerL2JFki1nuiZIQxISdSA3N2b8wskYrrMzG6QhIiKA8eM0oNuJRt9YZbXGoAB8kqnMTI0Lqw01+/EfeMY8pQRU4jxfDGolpImwtHBtNkIrdzzGpdjEZbi+SrdiRA52HUNNku
 8IOY/ztW
 BGQNtgbwLpq3QQhhhlrSQUymyNlQbVV740X0B5RQQD9tyGsBZ7HwkBBIyuiLgLm7/LHauqqFlh34v/3RyKgFJ2L3iyF9FWU4rtrydXObeVfnsgf5kKoqbfuFoXzthVXU2WHG2a6yDoEDFWojNSIcKFL0YjGzjfLxhFn5zfT4kDIfRxAG6rBoczjkroY02oreNaWvZidtCr5vhrQs2uuPsbP+Yhz+AxB/vnl5xAh3QMMkJeX7vvJY5YDAOB8IoM6H/EOKZBQzXZBlj2XchwUIx2n+Iil4MNubg0wKqyePSb3lYMj8FOnEJbY6+JNGxUoleG6sRQ3y/ssKakTjWtlTZcWoW+vDPkygxITCqVFYpmdbZdKldntVVD5xIPvsbXTI0nZW3N2Q6w/VMISW1l71k0BIFCPsToEtw+sy/0P+Z3TA+VssSKWgu+lzMeKNjvAupuXGxzUrJ+fpwWOEJqeLli4jPju+ur7c5u0CX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Tue, Dec 01, 2026 at 10:32:11PM -0800, Chris Down wrote:
> kho_preserved_memory_reserve() reserves each range of preserved memory
> in memblock and marks it noinit, but ignores both return values. Either
> can fail when memblock has to grow its reserved array and can't find
> room for the new one, which is unlikely but possible. The boot then
> goes on as if the range were reserved, and two things can follow:

Do you mind adding a few words about how unlikely it is? :)
 
> - If the reservation failed, memblock_free_all() hands the range to the
>   page allocator with the previous kernel's data still in it, while its
>   KHO user still expects to restore it. A memfd preserved through LUO
>   can then get back pages that belong to someone else. Oh dear!
> - If only the noinit marking failed, the struct pages can be
>   initialised later, wiping the KHO magic, so restoring the range fails.
> 
> Let's return the error instead. The walk then stops, and
> kho_mem_retrieve() logs the failure and drops the handover. The boot
> carries on without it. Ranges that the walk had already reserved stay
> reserved, since freeing them would need the same array growth that
> just failed. The rest of the preserved memory is released like any
> other free memory.
> 
> reserve_mem= revives its regions from the handover before
> mm_core_init(), and relies on the walk to reserve them. They have to
> stay reserved when the handover is dropped, so make
> reserve_mem_kho_revive() reserve its region itself.
> 
> Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kho_core.c | 18 +++++++++++++++---
>  mm/memblock.c                |  8 ++++++++
>  2 files changed, 23 insertions(+), 3 deletions(-)

-- 
Sincerely yours,
Mike.


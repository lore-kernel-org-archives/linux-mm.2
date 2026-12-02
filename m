Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01E21606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZeQZLFR
Received: by kanga.kvack.org (Postfix)
	id 2C1576B05BE; Wed,  2 Dec 2026 06:24:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 272346B062C; Wed,  2 Dec 2026 06:24:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B0466B062E; Wed,  2 Dec 2026 06:24:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E9B236B05BE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:24:34 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8641DC012D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:24:34 +0000 (UTC)
X-FDA: 85498810068.22.0029120
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id D93EDC0005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:24:32 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HZeQZLFR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796210673;
	b=LBvkWC2bC+M1F7Aco4elns0oGzRCveUDKFtdE2Z1yyEnWGOxnMcC7IBolzHyXn19pJI3lE
	BHmh68wDq5/o8rz+eGq2LTNLJpykwSlA90yeYcLVq0ASGGsPjc7kZ8jKVGdykfHESSe/Xm
	8CuR9hQ8OtZkWkr7uiNV8C0qb0gZBhk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796210673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bXOTpFFusO1Xh2Jk5IEd/YFuWyhGMXSS5ROKTzIpeXA=;
	b=tV4V741/rlriu8H4bZ5Y+vPOsL9V0XZbvHpSoc2fVP33Z3Ttlnb+gwmzfv+p3p9RvfHXl/
	kyIMU+AQ4Kh9SFlhj/1NZvwWoAwXfJzfT4HTPPBqETljdZfWnQQzc7OS9VH49CZGipdUeo
	1JniV+tsW1zfTe9nZXP4nusui9d5Mhk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HZeQZLFR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CE1345220;
	Wed,  2 Dec 2026 11:24:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3261F00896;
	Wed,  2 Dec 2026 11:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210672;
	bh=bXOTpFFusO1Xh2Jk5IEd/YFuWyhGMXSS5ROKTzIpeXA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HZeQZLFRMllbBQQBBZ5DpGat6GqIFDF8ATjC2FhqPHORJWt+lytHSLmWZoOaElSRd
	 oHPLftN7cQPfK/KtTurxsWLKq99tQGBtKpD3owsHs1gkA8aQeNx73YPEaBP7TpS3Am
	 /L4VUDDyL+BVgq+NCi70sKLyiV3INTtLSigh8izp485UzqLjOQ7b4ayf/nFStyVlrJ
	 PF9n9a8+1r+scxNnfpZrm996XQFebO+E+FhdmoghK6jpXtJIE8RKcUWUE2RY6PmgKh
	 cPESiJS4npYNM5O0xiBytkVlcFgZuZsz4d75FrqEfQ8jSA19w/lU9KXpyn8fG4XMzB
	 uzLjmSV/VRjOw==
Date: Wed, 2 Dec 2026 13:24:25 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: pasha.tatashin@soleen.com, pratyush@kernel.org, graf@amazon.com,
	kexec@lists.infradead.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/2] kho: handle failures to reserve preserved memory
Message-ID: <aw__6WRiKa_bS8j2@kernel.org>
References: <cover.1796126791.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796126791.git.chris@chrisdown.name>
X-Rspamd-Queue-Id: D93EDC0005
X-Stat-Signature: w6p4wk45pcchzh6qsgg1hr5x66pdhm9z
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796210672-929954
X-HE-Meta: U2FsdGVkX18Y18vdiaOK5EZXAf/kaKxDkrxvJSEAUgc4DYFZFPukD3LVk/8B+cDWV2YdHiP/88JZ7lBhxYgOiOkNDPijBmfduzZwypMhfmnMDLPo3l+WXTe1B8xMBGNyq3cn/bw9T5MaGI3HsOY+W77YUvbOmfmmo/pZr4Iy9CxYoV/t7z2Pvbt/nLxfwPC98rqIQTexWPFHffkEtTDWsrAokmtnZHx7wWGEz7Y7zrP7UkOe0dGx7W1HGvHoVrXU3Ffr4oswOZkS72v4C19Q5XS7hTs4csSMr6JgxZNr3cCWHDpYFK60hd1dZXLrv9CyGeeamAgKCfjYym8VRf+mzfWb+Yz55Ie92uVaw1rOtigTp2850olu9Ha7tihVCT9TIXXQbuv41IlmMY9914U/V9zbrnIHOAnMu775+1K0OnNloTwAO2QDjn5ikeSZyiNisegNlKhs7qf5wnEdRdO04vazG23aPzTW72wIk/HHh32+qzVSAw3xnScFE08BDKSSmmwzVPzBl3lMdZxq9w/nRJaUwGJYo3wOK/Fuy2CbO/kIHVdM86HxJS8ivpACaXTufVJ5GfQzFtZScjXITrbStszf2Cw2lx6eZc9ZBwYw+wgOVO3YVeFxIapPamvSVs42SyAbyV/Temu1EkJxFZB49wWvF84EN1iqI5J30BP3ezms3FNVDHpMWMsYWIrSpTaSdJFuHdVzcN088aA5YBXnbFpn3k8ncgHeOF5yK3kgUAtKSHssT87vWAHmi53+tFHbjipLEYI0fRgJFfrb/kUse2C5cFylugMilm/GQrEN4XXf9lkd0xkzXL30GfKMELrOWFdoNXGNNhh9xninPYUKm+W4C+i8PGUDd9SDJeQU4UoqGzSIZA9rOsqKdT9gekICR0uwHehDAdyvme20zh88lu6XGOWlvCIuEM5hEVXCrsb+NEHteJocchzjUteuGHUFZNB2SW9sJctPeusxspX
 K++cPwjE
 GoilNv8SVYt9BLVpdkz6XbfuO2UgZoA6cnOinqqW3vEZRB/tv6X9Dey92tamQr/sIoSbPWwGSQo2ogouHyD/CYRpXeNbgufwGKDmNa/jy37/t31jnujcPXkf9l3u8KK9T1UUef0k6jKdvA+BsswZCgVuV50ml9Wbr82m5yH4kOaCyOOQgw1rmbrM1kkZY/KqYtOn5M87FL3DZMfccol+d+xtiomlCEsWuBe7zaBzVE3YzwYEbZvzsPNCVCLX7P9Ky9+OVDQv0osO6J+PY4GtReVYv4uHpvFasXJ8hMINDFKyAYjgo/aKe5l4+kgBkfrY7vx0gcVBOyzLEEaW5tsS0VsoWPFH9BKeyis8u1vTdIyjKsKADBNFXYqXiTvaRh4T/w6rjGeJbZn0erP20uDodFXk7DaKmML9W9zilLH/1NtVXwhf4AgOhyGA3WEKn+lAPx8SHyKHbOebR6i1y2bbYns3TNkIx66WczSuo2lM7YeljfbyCzEgH2O5p+iKJTCEKAeLa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:32:07PM -0800, Chris Down wrote:
> When a kernel boots with a handover, kho_preserved_memory_reserve()
> reserves each range of preserved memory in memblock, but it ignores
> failures. If one happens, memory that a KHO user still expects to
> restore can be released to the page allocator. This needs memblock to
> fail to grow its reserved array, so it's unlikely. But if it does
> happen, the result is bad enough to be worth handling.

If memblock_reserve() fails we are in a very unhappy place.
Do you think we really should worry about KHO state when we won't pass
through mm_core_init() anyway?
 
> Patch 2 makes the walk stop on such a failure, so that
> kho_mem_retrieve() drops the handover and the boot carries on without
> it. For that to be safe, reserve_mem_kho_revive() now reserves its own
> region, and patch 1 stops kho_init() from releasing inherited bootmem
> areas after a failed retrieval.
> 
> From a quick check I did with one of the reservations forced to fail,
> the kernel logs the failure and boots without the handover. The
> reserve_mem region stays reserved, and a later KHO kexec out of that
> kernel works.
> 
> v2:
> 
> - Drop the handover and carry on instead of panicking, with
>   reserve_mem_kho_revive() reserving its own region (Mike)
> - Stop kho_init() from releasing inherited bootmem areas after a failed
>   retrieval, as a separate patch (Mike)
> 
> v1: https://lore.kernel.org/r/avQUquBK6cO6tUUI@chrisdown.name
> 
> Chris Down (2):
>   kho: skip bootmem setup in kho_init() if bootmem was inherited
>   kho: drop the handover if preserved memory can't be reserved
> 
>  kernel/liveupdate/kho_core.c | 28 +++++++++++++++++++++++-----
>  mm/memblock.c                |  8 ++++++++
>  2 files changed, 31 insertions(+), 5 deletions(-)
> 
> 
> base-commit: ec459d99ed222228b3d601818fd1e24822a450d6
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.


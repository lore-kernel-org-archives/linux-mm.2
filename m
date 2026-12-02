Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A656C606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2l07Cjx
Received: by kanga.kvack.org (Postfix)
	id D17DD6B05EF; Wed,  2 Dec 2026 10:06:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEF776B05F2; Wed,  2 Dec 2026 10:06:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C04A06B05F3; Wed,  2 Dec 2026 10:06:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9D42E6B05EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:06:24 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2B8A0120393
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:06:20 +0000 (UTC)
X-FDA: 85499368920.17.6E11EA8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 922CF1C0003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:06:18 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m2l07Cjx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796223978;
	b=PjehrHvq9I6owfnJJUAnXlqXnVxR1hpJn0npA+SrH36n+vbrutHRXq4P8IwdL2XGb9lpK3
	5bmv8Bnomjh7x4MUYKoWOQi2rTag9jGODP4369+IKawG3rbOJfubEIhKTSLYuBn6iPA/Fb
	5DQdYaYWBJH9ewqj5/Wo93gDBhmdRLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796223978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KPKtJtzD+0q8055hHZ0fKraGgOWGYbI6BSpkFP0lm3g=;
	b=lvta2wTE4AiIruMxwuYYdl2+RE1srZ5zHQ1mvXbez68tsK9KIuYrCcTuYRmJIFUaXv5dGZ
	WG44fbnrHlDpAMvulpqzciCLj8MSFhL9midzYyxTPVF53pFWaA4Csdkf1ocZoyP2p7gt8p
	2U/UsmKCeWh/+VN+K24Wp1LjZAu0xR0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m2l07Cjx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1491261EE8;
	Wed,  2 Dec 2026 15:06:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD1E1F00897;
	Wed,  2 Dec 2026 15:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223977;
	bh=KPKtJtzD+0q8055hHZ0fKraGgOWGYbI6BSpkFP0lm3g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m2l07CjxQsdx83nYMzEDZmWKMsUx+1vGOaimZlGAVOCQr/4/jvHfIg7n8F9XxDJXN
	 d26HSM4+Pg2yDlOHi+sGb7obW7Vt4zWWvl+px7PFTU68i7+GwrW7foFE8/lR1mg+5N
	 ZIBBqvUcEeUQh/2Cv2W1sGnxpi2UzNHRh958AqwoMixefPjmuf/tBPX8kN02aYICGU
	 c4bcmSmyZGkRZmb2ooZSZisIM+QEatpoZDYUYxb90yQmCJYuTrdPl85xN7S0ZCuDLK
	 KILS+5H5Nmn6uT/ko+CQMmx/xQemf3yRUM8+A4BR2BqxkVA4xOze1NVgLut10g5FVT
	 XkTpq/t8qhU+A==
Date: Wed, 2 Dec 2026 15:06:15 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] mm/slab: handle __GFP_NOFAIL better with
 prefilled sheaves
Message-ID: <axAzFC7EFPJZY3ZB@thinkstation>
References: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
 <20261201-slab-ai-fixes-v2-2-7419dfbd3bac@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-slab-ai-fixes-v2-2-7419dfbd3bac@kernel.org>
X-Stat-Signature: 8xfo6wswzb4pbwn7zrgnoq9nd9u7o9p1
X-Rspam-User:
X-Rspamd-Queue-Id: 922CF1C0003
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796223978-764074
X-HE-Meta: U2FsdGVkX1/+UESfTpn+MZQsNwswCHr67pRp5y3MbSYLjgZMfn94g+B10W8AAoMOKI5sVVlIGT5miil96ll+D4D5IVS7bO1IOKpPcF7GASNCOmwoFvUdfG0J3+BuhZGj48FFE3G44K60DT//+xIThGQfezFHQgF9YgyaffJtrYZmMoL9ZsL3ABl9MMyg/bBMAEXbhvYhE+/rGWBHVk/ebdalq8qTLaSPq1hRfBWY8qgjng7ND5/tnpdLAk/0Q9jN8TeTC0gDo9qu1wu4U/dBF3AvYgPG1HLyDnUjqHYa+Wrv8cQ/fqhXTaQR8sYB0cJFy0osVGRK+cDMviR0Kff1zvuLx1x5femrDmt4vb+cmbSXnY7F7XACmLxYuRYfbrvuPuwEy74LQTkgm/a/3aGnnk1KHjASJhpFCpp/XUY/5wVuA0cwaX+J14zVqTCKsspYWsmK1CloiO0QqArUppsVndxL3mu9A//8adOXzudVLy92Dtil+zT4+X5hwzj/SJ0EWfI8uNgWt1YCJOlbYywSpb2WpEzlrG6hlDEOul4kgeSfBLODpFHzoY++AgixvHRFUwFTmTVyJwkTWwFH5RMgmx4LGHOGWuA0aWnp6nu7AMtrkc0JaaqM31tDjmdmUe93KbpWiMtXRDpc+0VZXU3TAJeDEL7Zj6kbm9T1q3QoWo0GIroCpCowhaw8igyLlpwpQ5Rs3SkopHXhjY/vvRY3bTv4plLIoY2xLjINSXN8jrRKSWx0seYewj8QYbfDXzCaY40vTpogsRUh+s7EE8hpYqhKbOJ9bRVa3itHnY/7mVdPUhwCx/3BsxhKSlFi1ZiwQZ3GO+TxiWAm83I8GyG0Yu/D2y5TWNMdtwBMEAR2CvmlrufNZQvaNGqc3nYdZvLbQfqf4gjz6r6P41dp/jvJkH15WV1JdTMEOfe+kxHGKzUHdTtfoxRXF3/XGeKafOeC1hnu6egZHuWqVZZRuWs
 LiOXObOh
 Nf0tHQlriACG2q6RNUa7t61DGIjCuSHokZYcZ/zJ7+SBMqy1k/HG3ZRC++40E+L2eN4IIG4qz2L0AWfFDeVBb+sKFU9ZUPZm6UK5J4XXK7BesEEDK1wmMJmyTjHIjtrxwPmgHuJljVxiD3AckL3dCWK/q6UKU9+Z/9ORhD6BfIRmFj+MwW1ZeNkPNjHC1A8/MqHNGQ+IOQqLOjw4tJvilVWkXb+D2d+YYLFN9yKZ23m7AD1x28Kh51ra/J6wjH23CiivovrefkkBgs+bAS5A3+4OTY8Z/g8S6yV18o2drmXyTdCI5muXPqi2o/n97bZNkxHWf/1MTT7vBiqxy8dJNHVMhXiPErwJRyavcxvWK/t/aRTWWNs9rq6xtliROWOCnxMwWuWci9ZfpKK8ICI+yhb3SXwqwrinfftMp1B/9ZXUXlFrWoc0DyLh2pCmcNqFR4BS1nl/m0YEx6SDRU0+YbgZKFV7I0aj3tD1B9q1rfzA91btH1SNBaQ2+7lgHjySHzmXsH1vugfDk6btTHJlEIk13nOwlffTnxFtCPCoDqG1b5h+XnSNeMz0ggPSfMDlym4mZpC8R97AVIVc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 07:16:03PM +0100, Vlastimil Babka (SUSE) wrote:
> If a prefilled sheaf is requested with __GFP_NOFAIL in a
> gfp_pfmemalloc_allowed() context, the following can happen in the
> initial __GFP_NOMEMALOC attempt.
> 
>     refill_objects()              __GFP_NOFAIL | __GFP_NOMEMALLOC
>       new_slab()
>         __alloc_pages_may_oom()
>           if (gfp_mask & __GFP_NOFAIL)
>             ALLOC_NO_WATERMARKS   the slab is pfmemalloc
>       alloc_from_new_slab()       its objects go into the sheaf
> 
> So the sheaf should be marked pfmemalloc, but isn't. Fix this by
> precisely determining in the refill path, whether a pfmemalloc slab was
> used to refill the sheaf, whether it was on the partial list or newly
> allocated.
> 
> Additionally, remove the __GFP_NOFAIL from the initial nomemalloc
> attempt so it really cannot end up with a pfmemalloc slab, as intended.
> 
> For consistency, also adjust kmem_cache_return_sheaf() in case somebody
> would hypothetically call it with __GFP_NOFAIL. Just drop it
> unconditionally and also add __GFP_NORETRY there to make returns
> cheaper - in a low memory situation, keeping the sheaf from being
> flushed isn't a priority.
> 
> Reported-by: Chris Mason <mason@kernel.org>
> Fixes: 1ce20c28eafd ("slab: handle pfmemalloc slabs properly with sheaves")
> Cc: <stable@vger.kernel.orG>

s/orG/org/

I'll fix it when applying it :)

> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon


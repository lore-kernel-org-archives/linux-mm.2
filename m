Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0FE3606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ARJtzwG4
Received: by kanga.kvack.org (Postfix)
	id AC98D6B05BF; Wed, 16 Dec 2026 10:17:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A7A1D6B05C0; Wed, 16 Dec 2026 10:17:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 941F66B05C1; Wed, 16 Dec 2026 10:17:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D7B06B05BF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:17:55 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A4F4240A78
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:17:54 +0000 (UTC)
X-FDA: 85550201268.18.24DE31B
Received: from mta1.migadu.com (out-3.mta1.migadu.com [95.215.58.3])
	by imf19.hostedemail.com (Postfix) with ESMTP id 98C731A0007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:17:52 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ARJtzwG4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.3 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797434272;
	b=wFOYfNZsWH0l3ftuTJOkWvFBAURDhbKC6Wy+6PhoNILbwq7nFR1FeXQOuakPAieOxCXrtJ
	QCJUv6e/4Qn1VwBPpjDk/YJ8WXbv/FDMaDzYeyIe9Qu2KyHi/CMX0Rje/+BICygM07zn+v
	YrTfT0g+KLLJHVbKz4d9GoSAD3MZfYU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797434272;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EvWuvb+5VWP4JZu9XIDDEj04W8EmBGlAvaAuRBvr64Y=;
	b=xaEG4+By2K5uqRgNM7b6tXFoQ4TIx7fczncj6LyyPCXbrCzR40fAKRQHI+M4omIg1EHM2d
	u7RFTDa/aL8LVoqNbgmXJpo47wLlKQMH/krZaRBDtGz9YpkjenN6NPsvw1UwuHWYWjJ3eH
	+QTPg7EF9t8MtxzPY+pDz+fs52t0nq4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ARJtzwG4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.3 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Es70iPrqOvCItVtUt2ik6LNXP18/BROfjOU4rg20ZX0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797434271; v=1; x=1798039071;
 b=ARJtzwG4JQDZtaC5F4kZF44k8V1eumHH+KpGQM3XRKuQaTh3avLie7jyC8se51mCwP52XSDk
 JwiXe/TccQmFt7A5Lk2+wrRHtxSm8j/86foh0NtH3kYBKk5njKlIj2ZnPBGgB3B4H5JY2B6mFaC
 TEe5vgiXz6Qvxy2jKlilunR4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1336a8bbfbfb1fb4;
	Wed, 16 Dec 2026 15:17:50 +0000
X-Mizu-Trace-ID: 1336a8bbfbfb1fb4
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 07:17:49 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Kairui Song <kasong@tencent.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] mm/swap: don't retry swap table allocation from
 reclaim context
Message-ID: <ayKrkgy2ZQQy98t1@linux.dev>
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
 <20261216133440.3663947-3-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216133440.3663947-3-joshua.hahnjy@gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: d71pznjk5aa84bnzh81ujkxjbuhhwhes
X-Rspamd-Queue-Id: 98C731A0007
X-HE-Tag: 1797434272-117646
X-HE-Meta: U2FsdGVkX1+nfCd8bgyMhPvTqAMQs5IYmZzm/BLf6aXF1kjcV6UuV3xJ759+AuDMdqon7R2n0PVtxjkjK1H8EYT7dA5tv2yWH5/GSITp1OTZG6Hh1v6ejjxBHsYFWVCSjvh9rnpo7eksznfTkNA66iUTCIwKUg3PrLdwQgsT7iuqBKLzTgv0edRuq6SJCqLsyj7OM7pKuLas6zUtb1OfIbG28zw1XEhZywK5G7+XDeJc2jNI9Z2clysHA4jelVyEa5ASQBL9tcU5A9M6tC8QMhDkoLRS+2cCh5ix9D/N5EUt9kPmJfgDJMb0NY3IP3u4ZWs3vZ9O5XxH07PYhmosaMCDqt/QE0n044OdFrx31el3ucSl3homFgeQUkWybeJ9187fhzTFItK95OssiLQQ5xHOcAM4f4KUU7evxm9+EBpI0t+l90JLvvwtmGJdL1X4wPTlQoWAcS9gVVY43S87c/vS4EckKDIN5vgDEIENRPO0Zz+F4NRCQYIpeyonWd2ZQijw0bv1Foydb6figIeXkN0Tak97QZOku7bjXRCTzPMPO+OZWNyUTtD0NP0UO691xZf5Cbu6eJvJRiqGzo9htEGAOQDP+CnIU79LSGsd8+D+1dhwKmseWTQmWjjiziwdcnWvjatH0eSFHepZD08PFxzU93RFUWBwObc5ryiy3QJDwWB2XdUrcJXYtcMiTWBRmeeoUElR853Tj3mRFnOZlZO9J/dFmHj5D4LI0oFvGG8KhulF0XkZawmpGC7WNEIjmtq3C0HSkjD1SiXSqa6UD3bSuiwJXogzri7RV561AI+gu1sdwSB68N9ZckQgeH1I5uU75JxVSJfYDI1MDLejds801ILFJ5pjQfPAH9bKJW2YnAf/SoSbMFfQLEp6STJuJqafesVCxGiE8DGzB587qXal8WfQ4c1ImRhAJWyTIPCuPUdRr0vBaGc1+Tipi9l/x5OGF4UwNQ/smUY28eE
 xwcR+wRH
 3QFVxGmsO6e+UwWoyGUdnESYRZf5TvBd23uNlYTSjPRNL/TatNq2TD+dek/aSFRgRVh5AO7mYQVIZo4y4zmitNwqLJnzEAUZdhy/hMHA/FhlF77ousOm38NZybNhWnHNaqdig+svP4Wub/ataNA7zY4NHrzghnm8y1i4tSUlncfxZ79oFlllZYeUIvmfFL+0BN5Emq242qQ26qdLVfGMdhKk2zIrevQ7nLyAEXlnJbjm13Pdf/fWsoe8ZsemeMqkHeLgdnSLbNoWRuzLt8eXqdqrYfFFqAEA2qCnVSrmb0wUs9/hsxvQZ1M/K7xGce42UvAPl9BOSohV5DZpeYPMsO8n7D8SQBz9O0AkIG3tYWPU1KW9p8TbjzHRKf4BQqfVJssdSPRC1PAWgsMl5MtTofHOBy0CkkHuANMiR4DR0vl/Cors5oCghWoO3brZlgVS93NxxufJ4bbZ9ie2lbxLrF+vt16ac8zzvalr9aTFC71gpGcgz3Q4GKZz1x6LA4IY8L7lZaSNfhTKvDHGX6oTe2WtghUBntZ7C3a30KpZSuk5jVHZH9BURKq9oddJDhTMja0p9G6QwHKMCO5c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:34:39AM -0800, Joshua Hahn wrote:
> When swap_cluster_populate() can't allocate a swap table atomically, it
> drops the cluster locks and retries with GFP_KERNEL. Every caller of
> shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> the retry is unlikely to do better than the atomic attempt:
> - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
>   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> - __alloc_pages_slowpath() gives up before direct reclaim and compaction
>   when PF_MEMALLOC is set, to avoid reclaim recursion.
> 
> The retry also doesn't pass __GFP_NOWARN, so failures trigger page
> allocation warnings. Even with warn_alloc()'s limit of one warning every
> 10 seconds, these show up O(100k) times per day across the Meta fleet.
> 
> Skip the retry under PF_MEMALLOC and put the cluster back on the
> free list, as the existing failure path does. Callers outside of reclaim
> are left unchanged and keep the fallback.
> 
> In the worst case, shrink_folio_list() activates the folio instead of
> reclaiming it, the same as when the retry fails today.
> 
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>


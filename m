Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6948606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCbR86So
Received: by kanga.kvack.org (Postfix)
	id 055D16B05CF; Thu,  3 Dec 2026 17:05:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02C6A6B05D0; Thu,  3 Dec 2026 17:05:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAB816B05D1; Thu,  3 Dec 2026 17:05:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 18F7B6B05CF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:05:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 143041C268F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:05:40 +0000 (UTC)
X-FDA: 85504054440.27.C379DBF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1AD614000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:05:37 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CCbR86So;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335538;
	b=kSlePbzGeN+o1un+icQUYNFfmUdw9TThqO8guzgBsdKeez+VYan0E/0Gt+8fFqTwhfStFs
	IBuo92CTJoWnLTyUuIAYDrC62U+/gQ8Yu/UewOtX3uxzB6N9r7J1FqIOhx/0KFW7XmvZBt
	CPRS8xUiE8evOuV4zUmkpoit2wjmrkk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CYJosfxzXS/bTPACOb0C7yTpfogRtFIVlC/1sGE/t4Y=;
	b=jcoK5MpOdaYEYZC4WOyLQeYNWgpCUPpxWAN9qu6tVS6k0UuhMGHZrKgECbdijCYJTKVxEK
	//JiVII1hXQmHliLz7XdiVOtt2J+fmgh4M6c9KztK8vaSD51ibdw+1bwD5nLlKH6Q0nvS7
	JRbHnbHXLfMeZKUmUhrTOnEFei01VPY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CCbR86So;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8413C62041;
	Thu,  3 Dec 2026 22:05:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0AE21F000C2;
	Thu,  3 Dec 2026 22:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335537;
	bh=CYJosfxzXS/bTPACOb0C7yTpfogRtFIVlC/1sGE/t4Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CCbR86So/mj0orBn7vnEMCPUZy3D4VkDLmiKOXEjjMJrCAoo0Jz/WLNmNFnX9idlA
	 mgWBtfMvjf9BNyj6K4gvk5WU+XeYBFHBXOXyLxF1YORuvJxxzS+uc6p2aTtFifGLCE
	 yhrB4cZQLDZBd8xXY4GBwmMgVLosDMYe40hgnlffmWLvXYAg9LQiznm+E/xamlHs3E
	 g1UFlcli3AhQXCPXbTaxShftYy7hrbortKpe/m9HX0IdV92pFqBCUXMH/AxHr7T4g9
	 YhdUWxCGBWRaR5asaWW7Ic4IZBXbP8jxCmTcMIBVKzSbokHK8Hjxns31hw57t5zXJv
	 oHwSsEE7bWOGA==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 77441198003A;
	Thu,  3 Dec 2026 17:05:28 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 17:05:33 -0500
X-ME-Sender: <xms:p-cRa76DK51MAWKqUG9N_qHJz8uPMcKx3EE0VUtY7EP7YDNKcgL8_A>
    <xme:p-cRa2HODxfkI4T_rrMbhD5MaDCkiP0_kh9UJYjf1Vs2PyEVM_Vw7HLKNpyKW6kA_
    7HVnXUc6kmRwiB0xPqaGjJFN1ZYSutGfL2OXJMrfa6wEF7rbaePYPzogA>
X-ME-Received: <xmr:p-cRay2QWadDJlFZ2H7rmcoMjNGlfY3MU9McU73HdrLSu4ovmRZG0qK3qjI>
X-ME-Proxy-Cause: dmFkZTEE6/L/FrJvnTQI+lqdmizkAo2UYmsbMOPa9Cd5DeGohrQbjq//md289iGoU4lc8b
    eHuJtnbwee5oztI3eTvnpJpOvYxUf79+8y/23BQQOY6X6R40jopygnK3Lyol3NDUVXVTXU
    Z+Td9wtipZgO8VnxFU1FrblnZyzQy/5Nwrp5WjYnkDTBmDBk/4freRPKtaCJz+f0K8QEcp
    t4TAcLd+SxxGTCzzbIh5/7J/DoQcYJk/GQRQJJnxLMOPZ9jFGCwKfRr7pcIWzNt+k6V7Jt
    PPf3G9neV89cr0HaiyfP5Guf3fUnKTDXkJwv4xOlMDKMpgqd7kicwJzquO0738Y8e+pGSA
    n/s4WecRcYMBbqGuGV6VvxRwYpljkqQnzxIFQCwQd5rfjV1Cwi4xOd1v/sHKan9wHgAio3
    2Pc+IY2vNC7RMJ+iH6nfXd2tfM+XGB6gi1GEVHs/WzS8EVFsAbZqUEtjAOCV/WiO+d11hL
    O2uHb73K1hbx9Pomc88c8b4gxPnbfk138F0fRLxSz86lwbDSidH4wIMUJfGVsWSJpBgUZn
    xCUxZYQiLgfvxHAIXQKGjJCBhdnqXqxp8G3axtuCUVWCiiN5ZIGOR1FJ3mXpNxBPArwvMS
    +95E5LMMViSA9YetQ8Qyo2Wkgx9+kv1J3j3ikBJvXqp945uP9iCfdI5RZDrA
X-ME-Proxy: <xmx:p-cRa1MgSQsTaEce062aiaK5Y2PMCdh5MfMRrosyVNypUt8i5wH9oQ>
    <xmx:p-cRa_AhQ8lTB6_X89YyBFIK8TAsEYGvPoMZ1PVg78JA1jdpf_H_-g>
    <xmx:p-cRa8RbiLrwu8Kz-kBxSctmvgKW8Sw1Rkspk7Gm5xXUFbWo7Jp-Zg>
    <xmx:p-cRazY3kf8p3GDEI5cPvJMjbyR7Io3NKesGtRoCcV32VAcfxKQN2Q>
    <xmx:qOcRa2czuGXUccBQoov2lkbt7eSXHOnh_C9L43WiV-VP1qwQ3WQ4Ye3l>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 17:05:25 -0500 (EST)
Date: Thu, 3 Dec 2026 14:05:24 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Salvatore Dipietro <dipiets@amazon.it>, linux-kernel@vger.kernel.org, 
	hch@infradead.org, abuehaze@amazon.com, akpm@linux-foundation.org, 
	alisaidi@amazon.com, blakgeof@amazon.com, brauner@kernel.org, dgc@kernel.org, 
	dipietro.salvatore@gmail.com, djwong@kernel.org, hannes@cmpxchg.org, jackmanb@google.com, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-xfs@vger.kernel.org, mhocko@suse.com, 
	ritesh.list@gmail.com, rvvandan@amazon.com, stable@vger.kernel.org, surenb@google.com, 
	vbabka@kernel.org, willy@infradead.org, ziy@nvidia.com, 
	David Hildenbrand <david@redhat.com>, Christoph Hellwig <hch@lst.de>, Dmitry Ilvokhin <d@ilvokhin.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, usama.arif@linux.dev
Subject: Re: [PATCH v6] mm/page_alloc: avoid direct reclaim and compaction
 for costly __GFP_NORETRY allocations
Message-ID: <axHjfsDZpq0Oj3-W@shutemov.name>
References: <20261001082152.2879289-1-dipiets@amazon.it>
 <aw12ZA6QugnWNSnX@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw12ZA6QugnWNSnX@thinkstation>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: mnuuf4wim6ubowcc1uztg3rsqns9esub
X-Rspamd-Queue-Id: 1AD614000F
X-HE-Tag: 1796335537-685905
X-HE-Meta: U2FsdGVkX1+FidFolN9lyNm1lVgOJkOQlh/Pey1w7FYJYgM8+7RfSc9E3LjkDwL0zdC+eE18P7pOnLx82BCuu5Vy4ZmMAtjxxlvAPDHSXEtMB9Oj45eRP0fTdUagvokdjngFzYXU2Qh3NLI21WJfv0X6eYd9UY25Rgiazc3uDyK6kd2b5daNHOYPBJ0L5ECyY/8wJ3zFAchOSIhbWOy3i5LBJVN9x+fpv/K9wHAe8aJTgdnflxhYxWR6IY5ZRrDEJIR/VsnVM3zEIrTVAsqxYZp/1hPz6zXn+uo0Qe12j22UwGfGd3APXGv1UWlllMHGlbzaFufeva0b+WeWNwkvtCdwQwyrWXY5FgYANKmXBpDT1nkSgDIW5RxeYU07l126VBxB7KPFcxABer2+lE4Xv0w+mQ6DqEdIjYtOR3xa+wiSMZTYARWX4zzwDyfDs0fBxrKFhfcwtQzzYCbiYM3r+e7bOIJ+bf4wH9clxrWMJ+JrjVtoyxeDrEccM/zlfpxLBmrYQaQTNb1TUIjIsEw8rI6zSLIaiGi36hRf2nEzyv0CrfE0V8pNclt4B6q5Yjx/m0nhpU5qrOvDztDOsUEhipv9dY21dBMhmXu4Sx/q7z9k+lhfBFslay2qvRkpRgnjc/TpgimqyKJC/gKgOl/svEnk5/CLhGkeL3eswl2qxmhlq/gYS2k1UC/BLy1Irqz9frRMHbNP0fS8m2ZC1JVY95wNA/B1cJ99PtOJQ1tdnUN1dKtVCP4DQuSqUlI0uiY9FRwh1oLEBsIit8S/O/+WKbKwBd8w+JrKEEwo+kbMLbVRvr/zt7aDbJx5YrFK1APQ98DJ7Rn4twZIj1Ufv4ezfOOpiE6Tzf6JZrSwkeNf6w8ce1dtRZldN19e2kUGcrmiy+3ToxDR4T7JmZ3QE00No+0tf0vMXHvE3GhVK5t3naS6x8Pp9urI9E6+3dLpcRhwp3qhhX1J2Jm/bO0hJPF
 89fNudX+
 6Bp01yW/WyZqFukIHpiUVieLzDhBET+oNfeD+zv6G/2RS+znu8P+/RUDiikvOBOMpUNpf59k2wHlCTW79ItEZ+HFx4u88gPVo2z8RqZz9sVv3eABOOMNKF/FieqsoIEJqJ+GHd7ddGh88BOLEzZE/pbkLO2T7nMSjq8woDQzreDluEJhBxbFAS7UAftNRYrjdF+Ji7yBa6vr8z1YLxcJJ3fCD1eUd8qfvJR+mBTvoEJSVuTHC0zN24koJaj33PTL6EbHX+Dn+kKPf3ahHfkRzg5iEvr+WPxyzHfuKOmVO7rVv6rXCdKNfkYdGvW8O/o57OdjDQb9gSwke1CZeJJg9phKGk2UkMpsd14oPTMWi7ZUwue8VsymwcLwJTJzEOHZMrzKiguhlPjZ1UCoVg19rP8ELEiihWU9/NDHDZwsUox3Np9echl8d4MUMeOay5AuDZLwNewp22jBV7I0+TREXewQHNP9dP5YsJQTmuvM/id32fl+LXI/279UvH2d+M0gi+eWEOjgW4wA5+M3q42AMyye2lvaXMjUxi+KZIiewYcM+QOhA8ZrTGts/C6S5rOkNanPOlBI6HXRAk3lgHiGM6nXowujeLn0FXJPpT1dl7dvQgmI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:27:02PM +0000, Harry Yoo wrote:
> > @@ -4802,6 +4802,18 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
> >  	bool can_retry_reserves = true;
> >  	unsigned long alloc_start_time = jiffies;
> >  
> > +	/*
> > +	 * Costly __GFP_NORETRY callers have a cheap fallback, so don't stall
> > +	 * them in reclaim or compaction. __GFP_THISNODE callers are exempt.
> > +	 */
> > +	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
> > +	    !(gfp_mask & __GFP_THISNODE))
> > +		gfp_mask &= ~__GFP_DIRECT_RECLAIM;
> 
> Does this apply when the order is not costly but reclaim_compact_order
> is promoted to a costly order by defrag_mode?

No, the check uses the request order and the promotion happens later.

I think the question is whether, under defrag_mode, a __GFP_NORETRY
request whose reclaim and compaction get promoted to pageblock_order
should skip direct reclaim like a costly one does.

Such a request of order 1-3 currently compacts at pageblock_order,
reclaims at pageblock_order and compacts again, then fails without
dropping ALLOC_NOFRAGMENT.

Buffered writes to a block device look like they hit this: the bdev
mapping is GFP_USER, so its large folios are unmovable, and
__filemap_get_folio_mpol() steps down through orders 3, 2 and 1 with
__GFP_NORETRY. With this patch the costly orders fail fast, but each of
the three small ones still pays for a pageblock_order pass.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov


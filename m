Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E977C606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzuoDG4G
Received: by kanga.kvack.org (Postfix)
	id 17E146B05B1; Mon, 30 Nov 2026 09:10:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12F706B05B2; Mon, 30 Nov 2026 09:10:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 045786B05B3; Mon, 30 Nov 2026 09:10:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D97DE6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:09:59 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 70A95160A96
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:09:59 +0000 (UTC)
X-FDA: 85491969318.13.38EE121
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id EB44B120003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:09:57 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UzuoDG4G;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796047798;
	b=vH7SjNmx77Bg+g4c1ysn6kmjQ/DuwtcS7ceoMPcVtlH9/lBb0b7axwFRjymb6P9K+Sux/h
	fvC3PFuf7dAd0mozLXreq4jywJcxGlfRo8iWk1ybmfkMMALXGy4rUDvkUUCORTkIzTRkW3
	ArjOpp2pqdFt0cW+PD5Os6BSpchob3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796047798;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RLFSJBOduv3ilwZvmdbEJZCX88+K2nag+XMkIoaoSyQ=;
	b=JWG0npClBeKUJnBprf5Ynk2Fw01hl5CWAZxF6CnNQJwhIDCHQxpdV9vpIPw0bL1l46EA9R
	LY3n/Z7/Z+tT0GwumV1R2DtIKKwjEyKGgeX8mOkZCIsI1zA+QUAjlr4ov4/b51kGGHGDij
	AK2VHwsijQAvmIyRK+VkpmiskvegiVo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UzuoDG4G;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69DFE60D22;
	Mon, 30 Nov 2026 14:09:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9321F00897;
	Mon, 30 Nov 2026 14:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047797;
	bh=RLFSJBOduv3ilwZvmdbEJZCX88+K2nag+XMkIoaoSyQ=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=UzuoDG4GXjuRe7A2tKFtsc5g1KVFf1qWos9hpwxaCDeBz3HbKyW+ulmr5dsU3P3GL
	 yqh77dlKTKIT2j4ZFusrIBUuTM3dRZByf9iAcYl26+JotaVCCZvninjSbF1LYMhsiZ
	 RD1sTNu+ePe1n0XlxONwkXu6AQcG+BBMS5qBE2pKKgsE+zVNryVexL17ba+PAT6zLq
	 t/P9cdgp1jV7hgzui4L6efo91Q0mALpBi5TEoGoUXaZNiJ9U7NgYPU9b2/xptz+SAS
	 NYe8PnnWHbF37dKrmdBCyy5iITH9ILM40IdBciLSll2iY7lsDAzccqDXuhyECTlBr6
	 nNrESJPeGN/Xw==
Date: Mon, 30 Nov 2026 14:09:47 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
	David Rheinsberg <david@readahead.eu>, Hugh Dickins <hughd@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Pedro Falcato <pfalcato@suse.de>, 
	David Rientjes <rientjes@google.com>, Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org, 
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] coda: never point a file's f_mapping at a
 container's mapping
Message-ID: <aw2C8WBSm1gD9u5z@gremlin>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
 <20261127124428.f1f66c6244d3e5c2811f56de@linux-foundation.org>
 <20261128010821.irhzl7qcqahz6onx@cs.cmu.edu>
 <20261127222308.a372076fef9e470ea264cbb5@linux-foundation.org>
 <20261128194020.lc5sblsbe6pvv5mm@cs.cmu.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128194020.lc5sblsbe6pvv5mm@cs.cmu.edu>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: EB44B120003
X-Rspam-User:
X-Stat-Signature: nf13s1wbg7t6ouhkcztjgts8wekaxs96
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796047797-366530
X-HE-Meta: U2FsdGVkX18DkYeRu6HeWCMVWcvVChV8wR00LIvyoNJVO3mHr+S79EE09EOoMMTUXNekiJbkT5oIc0ue8IkSdAfzelMWPncs82WA04mqVMCZQZ1S6/KO9VDAW/6QT7ST895+bvEuupz+kXl5MmIvUEUKpfm3b4f3xT3q+8nDgpGHd0keMRaMTxNc357tY8HxD0zKz9lmBSFcNiY1d/OvIbpjCoQt6bmCvdQD9TwBYhRX1bH0jedZClWg8yajDcZAaDCwPlwJiJpEW08qQFg+8iaewqjFE7hghntMwpxj74KOxh48lSUafrl4cfyRtQ/KJxGIvzTfZcKsou0wjUfu0cu59lU5eNm416fcXDYxWKA6qIXRb22kLRn8gSYkjVyq0R6yg4oywFxG8Zn/oLM4ewWoVMQnv3mW/KchAJYw2VdA+Bn/A9aJE0I1dcy26L9aTEKibxnHiMFgBSzh/syhtpEYfdTkEGTWU4iN5CZ96d5qXRbXKHIceAtCnP1FEKlSUC/YCyHnVM2XNF+oC7FWrH/6mIY8iGHWpnyq5R0esxn/n+tDSCFOPhTj+HjCO8whras8kPUEbKmD/Q6mzgXJczuvk6Sp++OEMq+9xBzmOo7mR8ykWO7d5etuoyw7NA2GHejAVnRWvKj92BzM7a3XC1+USzFRrfGPfUvPmq8v0cF7jurF8rZRq0SoyF+f8AP1+WkVxY7FDxbmrrNDxCyRgH8x2U2nfqt4a/WV9VWxvU6xEFqU2fcbEj+Ftx4kxJbPU+HKFeGwcRJBpA3YhlTSTNBqSjhuLuOCPgl999oBr2lwJp+ccvR/+voaaQZeAKJO7XFyCGTPHE4xlTBEcZYSdrkEN/wrRy6KBVr9cIgm6pPdbCqFEKv9Plx4/2lFInOMylEVc1e/AH84JDziiAzTe9lwOfAvpT1XJymJXbS+6PI87sWJ3KjZAI/8hlOsW7Cn64by6PMumd0Q3a7UmUN
 fQwgyhlU
 3vbOtV1kd9dFbJvpIEtGKuF+nbGWs4Tw1Jo+26ckD8F9bMEOIG4Q6PSdM+ST1L6wEtGVVzY2VsswPzPByr/Im9ox2FzVHs9OKxIX1g/ia56BG9Ua08G0dcbEJXyrP+grmrN8BVV6R8e/Ls/b4rzK3Rhei3MlrLH0fdmJEaMDx/P6YKUvEOQzLPWTGPm7igZ7Z+qd9HJ7LSFSSns99DEmaTWWo+X50v1C1D6nilakVYGPqj5JQOQdMwGFKPBV3DgYZ7MpTKIILyh0Reviu5tOJqqzfLrCeeoCa9W2P2IO8W7EFgdCaSvm67NsRzh6ECyjlvKFbo17JVj4bWrrwIMKiCrGdG128avgD0Zcdup7ljoDlGKHo6FrW0GdbRXUJqinnSk2XK3wIWFOU8hOrVEQhFOMXk43WF+ss1Hcr7UcIiWYUySNYL2/IyKnfnTKHPTmy79Y/Tncs/KPvriYI3kVZvit4ch9LYy6y5YswAQby7zxb64w8i7037Ku4bV1pQKOiuc9WLKDEDI0lcc84AIwjyuq4wA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 02:40:20PM -0500, Jan Harkes wrote:
> Now I am really confused as to what the use of file->f_mapping actually
> is. I thought I understood how this mmap stuff worked, but clearly I do not.

In general, you shouldn't touch this at all :)) This class of bug is really
'mmap() is getting pointers to stuff it shouldn't get, and mmap hook changing
internal state that should not be changed'.

The other stacked file systems use a fundamentally different approach, but it's
all very forgivable because coda did it first, and before any of that machinery
was in place.

I am gradually modernising mmap() into mmap_prepare(), and as part of that I'll
have to fix up all the machinery. I guess I'll make suggestions then as to how
to bring coda into the fold, though it may need a carve-out for backwards
compatibility.

One for the future though! :)

--
Cheers, Lorenzo


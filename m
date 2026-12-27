Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEA07606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 12:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpwYrPE0
Received: by kanga.kvack.org (Postfix)
	id 9920F6B05E3; Sun, 27 Dec 2026 07:34:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 969AB6B05E5; Sun, 27 Dec 2026 07:34:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A70D6B05E6; Sun, 27 Dec 2026 07:34:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6B0756B05E3
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 07:34:03 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E201E1C3C42
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:34:02 +0000 (UTC)
X-FDA: 85589705124.29.1A6DA44
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 4B36C1A000E
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:34:01 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BpwYrPE0;
	spf=pass (imf19.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798374841;
	b=AkK7J24u+7DuXH6Ba7c9g3hfKUkHDqSggYJP0xzcnC5FGWrtHQuJykBenAeLLOt1+zPgUG
	LVh0lYB0VHOefUzu0a4xF8opQyrHa3D2SWwDC4RS3r+W0/Lyl6lP8fl3uGJP2R7OjXd92e
	IUS2Fjevr6uaK7k3EYCSw/p/bI3UC/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798374841;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2oylHm0Ip7+a6j4a1nrHJPoqs+h1C9LBcVXB3vcCs1w=;
	b=XN7wkWnbTHHLeGBQqHPyg0hTXpuPV9FwxO8kJ4IrJ9bhqBVjPD9BHNxWe4llu9quSwTeov
	Z9FX+jEKPpR39Q3s3+ZF+zZqwmE5276HuQSEa28qonQ9UvPhCMGbvh/ZmkQPCO6ZU2jU3f
	VYUhTMh0MTdY0F2isLN63b/oO84bEfk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BpwYrPE0;
	spf=pass (imf19.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 834C160CC8;
	Sun, 27 Dec 2026 12:34:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E941F000D9;
	Sun, 27 Dec 2026 12:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374840;
	bh=2oylHm0Ip7+a6j4a1nrHJPoqs+h1C9LBcVXB3vcCs1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BpwYrPE0e+aAAE58ETSDTLaybR3s1UAMI7mIgxoCS52KKMoFeanZfVBd61czydEh/
	 VCOPhwqaxBVPsciztGvvZK+u+AqkKYNf4W30KgukUTh0UM0ITGeIVw7REr5lKqzu7Y
	 A+4yPs9EWtldAaV+wNFizYdZbF/hpn4ef7wsUfbOjTLuTrvibLZdJ9E0BbEWazNmWc
	 yrR6gZD34RKHRHtYPe0wlr3T8MW8M2vHdv1bCCSJatHcWilMFbNfDoElYe/ZBdQnzW
	 xksi0Jyxazf51y8Fbr29VaE9hJy44Gr1omsMc2Gj3uknsQpbiD0cfZZaJL8O6krZMx
	 VTitQgKnTGJaA==
Date: Sun, 27 Dec 2026 14:33:55 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, pratyush@kernel.org, chris@chrisdown.name,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH v2] mm/memfd_luo: snapshot the file position only at
 freeze time
Message-ID: <azEFs_ZOozdmnwsH@kernel.org>
References: <20261224132044.879188-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224132044.879188-1-tatashin@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4B36C1A000E
X-Rspam-User:
X-Stat-Signature: q1depzs3c8md4eyg1wdeaag4jq86y9p5
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798374841-221185
X-HE-Meta: U2FsdGVkX1/k3BjdOtBqaSoSdaiZH7UlsBXKtZr9ZZgF/HgrSfXeN3tt0gX6iqG8wrdV6t+/5yWyQBdyz9zWN+eo8bjD7vR3UdcVxKprKCiPvjBWjSY7ARUZbABlnYiJ8kIEAtOs2ZRiv0/diP8tas8+OPA9ihhrVU7F8WtjkFJ7ZVyIdJm0lnWXJ2k421Jg0HcqtIdAPR5JNx21lbRTXFiJoxnu6SSriOhtjoidRJzpvXifuF3siFNmw1QHwo0gh4Z5XI67ajdpTjyZNyDnLUxrkQJw2griPW7/XsYC/ryBfeyVlapLji1YyuuUh41zM+81rFqWCZkmwGQjQB3pOZ6GSCK2qXFlT1jQWDtv46h9/9HlADuZg3bWHPYoMtv1uzm2q2NMTEf7RA3YVmXgfFyesoh/RKigQZV1tN13Dux5JcUSEFDgbcZ7fODoeoiSJQdwcmfjoQDlQJg8w4ZSyzDJFMjGpmm4ILRN52wc2UJu0Op8tGTAmnqH9ZoZZOZyvYVqSNFEGEGM1ELDALZO1OD6SWJ9p5y1ZyETKekmUt5e/nn2t99SbJvHh/fuKfTPKYfrpBSIFdz5TYU43Q8KZtYJ8jv7k4QaWaVJ8gNE3wJnaDOyWR+EVy48m+wNYxDm+8JSOWgCuxfovq9t/CPYHWqAFA1xpbbyO4n3sbuWE3Tnd/nGzeVOCKBwIUAXey8la/vwjIbWOX8IiKg3jVr0e4JxAVrE2YZkJobrX23flBntHsqtyz3gvYRnWPNIQRLk0gLmE0RFzz1yWCC+WEFqmDZSso3WANeecr/ZPnN4KXANtFMokZwfjvF+M2qdYQa0f6vtBh+PK242ZxuEnnHik65MWlQc3dW1ZFnKgfTrc4UwZA9yy/92lupoNBzQUmlyeSP77a+NSVdX6rk5TyepDpdG/FsjIwkFpGfTG8nIzX+js6p8PGtNiydxO1RTwOzDlAJ8B1BZqBjcu/XYgPR
 dsenhj18
 63COaNbr8MYejnCOVtsswmLTgW3lmZ5/au2SJsSZNUusOSlFHYfgOZH7FVIBeslrv83fofxrzwzCtwFW0j5ldMr1GO+r76hXsaikj8K2LhG5mKz9OvUsXvkgGc8UriAVs5ZtPJZ77/ya/GIAH8EKf+gjVRuOwdm3FxB8F571o6tX4+WX/29hahlHsU9vmMI12GtC1iFz7MkSaxvnwV9V7BpcHCO22+L4RtRUaHV/WuqcdhJ3tSifw54JItgMppRdaKLNv5m6ASfeh6wAGCZ/ppuTe+J040oqu7KY6V9ND4ITwrMLwrKZMMVSsok7vE0ttNWfUIplpbU91Lq4DIds3S1KPCoXolFtkma8K/hPfhM6AtVeOBiHdPMzrcmKejU/D8IQRsK/ZjOWi5d0riI6WfNhLdrlWBBbMR8byAhAQyZchSMwBrvdVGACWsKy//smDUkMcz3RslkrSwroxquxelN/f9BEo1wpdLLT6h7CXklpezxe970sZ5utvxJ0Zx/tAfFkCYQhgTlM6LumZ6h2HVoBVE/HCRWGZQLJhdl3TqlYVIOA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 08:20:44AM -0500, Pasha Tatashin wrote:
> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
> KCSAN confirmed races with concurrent lseek() in both
> memfd_luo_preserve() and memfd_luo_freeze().
> 
> Drop the redundant snapshot in memfd_luo_preserve(), since
> memfd_luo_freeze() always saves the position before handover.
> 
> Userspace can still access the memfd during freeze. Taking f_pos_lock
> would not exclude all position updates, as sendfile(), splice() and
> copy_file_range() can update f_pos without taking that lock. Waiting
> for the lock could also stall kexec behind an ongoing I/O operation.
> 
> Use data_race(READ_ONCE()) to take a best-effort snapshot without
> blocking or failing the update. Userspace must quiesce operations
> that change the file position before freeze if it needs an exact
> offset.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

I queued it for the next cycle.

-- 
Sincerely yours,
Mike.


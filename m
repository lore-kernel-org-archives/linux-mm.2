Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C247606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqUk46mQ
Received: by kanga.kvack.org (Postfix)
	id 712616B05B3; Mon, 30 Nov 2026 06:08:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E99D6B05B6; Mon, 30 Nov 2026 06:08:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 627066B05B9; Mon, 30 Nov 2026 06:08:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 063406B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:08:40 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8B4F2A0A21
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:08:40 +0000 (UTC)
X-FDA: 85491512400.21.674C598
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id DE6D4100008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:08:38 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aqUk46mQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796036919;
	b=W3cODqwEh6cv77G65tJWvX2jh4c1kVtSmb4hXY7vrxvNjVdnLsapnAe0uuQWNgM+TnVKBF
	A7IbBTnNFqKi4zReGdLPi86id5Q76f6H69cfTcom0rACWHbbVDs+2gEB1fr2GWWB4ni5Ln
	tVMcfsoHVXVyBeiHZXgn6884sc/WQJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796036919;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RZxwGrRBaZm8gwVnc+My2Vkqr8e8I0gqIwUX9ohcRkw=;
	b=FMZ1DkpLEn0Z4WEOU/QMGktuNd8hp2eHQDy4XzYkynTJ3T6GynrcQYxQQAE75uOkeJiA51
	7eKb+9lnCdoN1rcS9iKJ0IAUZUtNmK42tWi28YRnptBN0YSfgUXPngA6TMCy3xAE4D9VIy
	lBgwgI2XaTuOSWeS2BdA0b/4W1uXK0U=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aqUk46mQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 21F9540EA8;
	Mon, 30 Nov 2026 11:08:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B7381F00896;
	Mon, 30 Nov 2026 11:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036917;
	bh=RZxwGrRBaZm8gwVnc+My2Vkqr8e8I0gqIwUX9ohcRkw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aqUk46mQqICGfP/mSsYaYUY0Z4fMmRtl3XCilcmBVPie/OS6FEA7eJQNqHu9XpqRU
	 IzxTwPaz07G4cxFAh8hwDR2iHTSiwLC8IbcaWjjkgt6H8hWOamEuZQNaaByj5/JTTf
	 7p4S95DOVUhiVWTef3ew2PNqQgB5Me8hMVPjyCnwYzJ0lKfuMEPnoijtg43b7XwLec
	 4+QSgTa+dlgYEwy4t7NXmmM3dWAlIahK2lqNYO/vBCG7LGvzpIlyxBEzdHpn1E7APF
	 bumG5h4DLF9uC2lAwogY2xee3FP3Ss9oEYLBwnd92ij/NrOGvYf9+e5a4B+YAvMumi
	 Zc7kYZqkda3lw==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261129014129.57392-1-ndokutovich@gmail.com>
References: <20261129014129.57392-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] mm: document the vma parameter of
 clear_young_dirty_ptes
Message-Id: <179603691481.5426.15383066049636783770.b4-ty@b4>
Date: Mon, 30 Nov 2026 12:08:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: DE6D4100008
X-Stat-Signature: wniogby3u9atk6d9x3sm7ybdgustioqq
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796036918-861363
X-HE-Meta: U2FsdGVkX1+xLgJpHviTLw3xK/CgSjLUfVbbHCMT2YFWYvVa+S+6PHreV7N721qagxYwZKV3N3KxEJjAx0smrx+AbGgyo1HF95ie0SopnV22NE2CJrxteCEzKJlEYAqeStxIWEa9cxKSBlkV//1B/6BiBAvknI2VqEIM229njPeeYBz8TzkGb2dL0o+9GJDQ1JjVOWa9TzGtXDIerUnUXeh5m+Dhve66Cmz7+OsgMyrYtbO+Zly5jj5YBojoT/liWpm20AXOxrodpPBIbPs52NpzbTXXZrxFroWt1c1qumvGWlOk2PcoxzsuUej1WDHAkoJ4YHoOJ5kCPuPooGM0/npByAwBM7CBtk8Fws19Lx+rckeY4MnJU5aIOGDMskCaqjoOCt0W9zcf1Wk9qa5UdmCugojpgbYKAzeEDVmlFOfZzV/IzuCY7GmBj77AcASCaRogEXKAo9Pq+3B/LU/xJJyAeTI155lhN9VmL5QkUfSSkeRz9SQFWL+cPCZ0LG5962EsL04JDhbciuRVaUsYsI8td0lf5h99uY7xJRjROMS/iAqLTfjUXrBmrBufBv8pdJ3Pa7z47capF9suDbxjZFHzJ9B8+ZYP2cY975LgnC1n4rlWs4XxuA7r6EFuCPREdqpvAy2+UmbBh45XM9wYqociUa1Tz7wTIxtMigyI6q/jeM8ZcxpKkU0H4KL4odJhvOHt+HqERQ+/Tg22ZfQnyTv34HorYBngcWHQZry3XoSr7ZeAOmWusGT6iVBoauJVrTKIXCMrYogv+rVn/U3qoDVb/i37bFcJtS/Uin+WLcT3LDtLBchN6evyqIL0+i1jCGzDNKpq1kpnZTG7iutJQE8aU6nsawTQOLb3mvm42fcnae5iKHdWXWbb9VPoSYlXZWEvnGDNuYy7dJ80xSuZhkGB8sRjJlW4MFaJQdi/bbtCbzlNCA8vLtvdThmVrWdcIAGfX36pqJ6dpfRH9wO
 1YScey4H
 KVJDjU6UbVEIT4vtDpf5Pkk/WbRGwDBKLV326KGL20lsacbxvWuOujXmZ5DP9wmFEHxK9eGglqlRMaHuwreM662HQdk3OYBJqly9MEbgvo8cvjIgAZFIeoINTVkVUQXgkkeTd3cNlRY8csfUNHb47EGvde1vOZqSkk5urX4l6wzdQh26p3jbbqw+WmIi8ZXoDpgDLM5UUtnaQowyMURjSaN9XCmfHuviViNl+TKTKsL3/yEe6BxRZMwXeo9wkCo8UxtP//Wn4mzKdDxjsGwaXXMJvTc2ck+NTn2D7ejQmGvNstaSKt2BrHVAZhznQtH4cpK9Acu5ItWuf4m7zgbqjphaMNEumcJ0E8zp6l1gL7GU7qVpAQ/Jok1l0mAh3ljRdTaWjLwXOmzBAKGckc47z0orzSwUmMRXNsPlkZY3EUdRlm3YfnZ8AT+TRFmowPF0wXYGlCgTifQCw6rc1WyQmbqk2PPBFQPPEOfFBmmpx5eVxXOXT5DtjGRNYftz+SiKyHD65AEDP5Rji6JE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 04:41:29 +0300, Nikolai Dokutovich wrote:
> The function takes a vma and obtains the mm from it.  The kernel-doc
> still documents an @mm parameter that the function does not have.

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm: document the vma parameter of clear_young_dirty_ptes
      https://git.kernel.org/mm/core/c/321287d5

-- 
Cheers,

David



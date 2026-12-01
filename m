Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99035606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wM278dhz
Received: by kanga.kvack.org (Postfix)
	id 8BFC26B00EF; Mon, 30 Nov 2026 21:52:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 870496B05B4; Mon, 30 Nov 2026 21:52:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 786606B05B5; Mon, 30 Nov 2026 21:52:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 468896B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:52:07 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id ABB9780CF8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:52:06 +0000 (UTC)
X-FDA: 85493889852.18.0885095
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	by imf13.hostedemail.com (Postfix) with ESMTP id 810B120004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:52:04 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wM278dhz;
	spf=pass (imf13.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.182 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796093525;
	b=Aj6/04/FyXCqCD/sWYQ121YGl5bcwkBZSQIb7RF0iLWhD8oZTw9a4Suh/lteuHPdXGKUiD
	OpmZRGx+vRyf6Nh05wrmQ3qcAOyxhxQLQxhaigmGSlCamTTIukSUJwd48ypS3hvpfvqQkA
	M2PxVxEFdTZ9a4k+WfGVn4doJRb7Lqg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796093525;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=deNAuA3oHZN/4z2bnmDPMhc24OHFMhs/IlOlqIQojVg=;
	b=qb4FUKlHMZ8WvB7WZrRR8Ak5HnWCWmuj0ULegBXf9tFYYRJGNiOzn6mGm3eUDMDy4lHKvF
	I+LgBNiSVmQYUW5SEEsnIlVejmE1N2Lol6kl1x1Fb/+yGcAk3zj2xnVNpDFWinwtvZc7mb
	xb+LIYk38ky3fDNGe7oddxjB9BxCcIQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wM278dhz;
	spf=pass (imf13.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.182 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=deNAuA3oHZN/4z2bnmDPMhc24OHFMhs/IlOlqIQojVg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796093522; v=1; x=1796698322;
 b=wM278dhz3OTAmvjGlBDIsdb0wfFuFNIsMI0O2vwek5r8hdQrfpAbMfcbyvvCnjCuipXkFFqo
 L0xtKL6REqzWG3/albWLdAVcc29XsRi+v9jju4Vm7N0mb3qi80zta6T+uJrKoi9VPmDyqFVbUdh
 momLp06MLvVdGr/QScNCDXIE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 75231c481dad3b90;
	Tue, 01 Dec 2026 02:52:02 +0000
X-Mizu-Trace-ID: 75231c481dad3b90
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: osalvador@suse.de,
	rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/6] mm/hugetlb_vmemmap: fold vmemmap_should_optimize() into its callers
Date: Tue,  1 Dec 2026 10:51:53 +0800
Message-ID: <20261201025153.90343-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261124110530.3004071-3-songmuchun@bytedance.com>
References: <20261124110530.3004071-3-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 810B120004
X-Rspam-User:
X-Stat-Signature: ezpcqzx37ptqm8kjgoz4stbrmxiknzmu
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796093524-421169
X-HE-Meta: U2FsdGVkX1/7BaZjDh1okMxplHaTAPgZO2miiOSxxlXffPRiqLD5gLm5414/s+fEge+cBIOerbU4iZxnzZhqzbc8A9KX9HcVuY2UPUcTvAh+FzDtVg4AnJjouGF8MTA1yv53c7bwBbfaHR3xoW+yB+z1IEZpFgVMqQS15VVw1mLfXOcjhwN5SIlWzQ0rfV/2wHsrIFddLZ2czBg7odjQBx7OJRAuVSjN9lhk6e18wM0eiD/rsSskUvUHFoo3MBR4HSwXOSgypFKc+zwS1a/BXZ/kbEfb1Iqk2Ol5yh3dYRVDxQ2nudsi+MnagDVS45cG3z/V7FZpBQ7nkyrVfvw53NC9ou5hfmoQyUofj1VdH+WQ4nfE0RiYRzaqbtrJXCQkPiYA7Y25qsfSyQlG+/4okRAEW5AmHOrGaQ77lMp3doy9Yh8oEI5SOLLZVA6D3F7qXZKfU7Q6w+z/5p+nbZagUARf8ZKx7PmG/HQMNgAaDixu9RiK3N5L8+oO7SQPB5lQz78yq6qpbXspn9zHTaF4Hwva+P4/VET760CjyThVWpIVMu1OldXpEfqXGISg+qHTHmoFHb3eUYmK0iwskMHbgzO3alZT0iHY6QaX2cUHNf3zLRbvwWyLLEtZ2p2GIZvGhjnEYdTQojupYBMcbyt3g12VW9NTzQ+ZT/ICKV9fMbzS1ODWtLkEYvJ/fANsUEXAXiN3xHsv5vYdaAJpX3RSmjLDtEIIdTBlmvBgociwmn9F5JcM+3lyTKfIZk5TDdIA9f3QASu90Fc9/coGS41qg2cz7sSSIVZqe9eiK3oQXd5wJItUMSK4mtqMfJl+vcUajXcVimAlAxTrSONCUlXJXo7vxI+0VO8vd6ezv2yQ2mZ7mezCbvXxyyrBt5J1+8j8Xd2lfCRJVN1UebWlJwuOuk4ggPKWK0j5ULIkXKrqBB3KipGSMM6QrHQrbAQWvqXO8pWnRj+q94agXKmXohp
 eqbr0LQX
 tV7PXJ35OAzUa+192qmFEfIB58jIQGTaWi5jhUQ9xq2q6LoaOAl3XaCUnmZivsPwnzE9DmSPjXkPJHI7Iive4Dvgt/+2izPopSMBoZoC2anfmLEBNDE9QqFxq7/xmPi2dc4fExJfYgc7I3qvXYQZ9yyz5kU3jtmixB3hoFySSJaxHwoVdP3VKX0qLGb0wBmgVbrfR8IBHlvGkN5GCLNhPBKy8PM2+XU19WzCgXibgOEuPjwjPQ1KYAn0fcbnQH4pPlD/WvLi7LOm+TO6/Nk6avooS1uvdVnTGVHu4bALv9F6uueQd1UqHi7cyAwR7+ma0LqsvzQBvi0OeeMPI+iF4rjKGnN3hm3exVsUDa7A7MUaIP//sPU07ZrYFZhKofkRFdwfWMLf5DPX4oELi6OoAMvYET7TmAzpbr1Qa1pMeB5aRyZDpD0Dy/poHabCPlHHZ8nRrAMPFlwLeEBuMbuhU3+ZUxHb6LUH4ySaw+Uf2748EZplw3uu+cp08+6f/oOyNt6U0UGwJVmnTPYI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Nov 24, 2026 at 07:05:26PM +0800, Muchun Song wrote:
>vmemmap_should_optimize_folio() combines the global HVO policy,
>per-hstate eligibility, and the already-optimized state. The latter two
>do not need to gate the normal flow: generic folio and section helpers
>check order eligibility, while optimization entry points only receive
>freshly initialized folios. Thus, only the global enable policy must be
>checked at every entry point.
>
>Fold the global enable check into each caller. Retain the per-hstate
>check in hugetlb_vmemmap_optimize_folios() only as an optimization, so
>an ineligible hstate is rejected before iterating the entire folio
>list.

Nit: could you mention that the batch now reads the sysctl only once,
at entry? It used to check it for each folio in both passes :)

>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

LGTM, feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>


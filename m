Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B1FF606A32C
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 05:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iHkRPjuY
Received: by kanga.kvack.org (Postfix)
	id B770C6B05B2; Sun, 13 Dec 2026 00:17:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB68F6B05B4; Sun, 13 Dec 2026 00:17:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92BC46B05B2; Sun, 13 Dec 2026 00:17:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2A1296B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:17:17 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id ACCBD80546
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:17:16 +0000 (UTC)
X-FDA: 85537801272.30.0EFCE96
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2CC86100010
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:17:12 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iHkRPjuY;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.172 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797139033;
	b=Ohdy+1mJM7rH3nuw3RAepUOJob33KQZxUDPiDHwNtaOa/lrLggh/kvfyX8dZ3lC6WUHHRW
	roUjO0+Imla2z88MV6Yxm0KTYp7Qtn8EXRV3LCQyXliucDQU0A4F2dLCzbgDM9IiA9+cvY
	m7x2kFS5iz10WcqBmToRLxqPgyUuuF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797139033;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/QZAixaQ13zsQBvAXiQ1aO+ZUwZcJngxCBCQhhf3VbU=;
	b=LkRaavOx442r5UOKzugqJF2esxjegMO9OiWpy4pFpC/Jdv3MWZdqDdy5iNxHAV19lqbzo8
	/Tu7VRefq3Pyn22I+RJNjg9JvUT9L+2ZeoFVIdyyr6lXqgecoVwL2I5Dyp7u/zRcmGyUxR
	w6pO805qoyNkRwat1+QzocWrfwd6rL8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iHkRPjuY;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.172 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Nioj5sV1WynR4ljb7kD0U+yzmy7lVPFg2kO9bX9Fj1k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797139029; v=1; x=1797743829;
 b=iHkRPjuYQdH+7zefmY0VurLO6tSIWbA1xRuSWQaFOj4dc8OH1x2tCaC8M5zrPozv0pA8ZxOU
 JCWIXHUHnQDidd78IcZdP4mUsMaAxsmg6Sg6jNjZyyOAzMAlC9VpwhbxWPUNwEfLwgFlRFEjxUt
 4G1+ih4U+/fC9j1fWF6GiahY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 45779b68f3390f9d;
	Sun, 13 Dec 2026 05:17:09 +0000
X-Mizu-Trace-ID: 45779b68f3390f9d
X-Migadu-Flow: FLOW_OUT
Message-ID: <10f4fc7f-4a04-4ade-ad9d-d1d73fc2af48@linux.dev>
Date: Sun, 13 Dec 2026 13:17:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] mm/hugetlb_vmemmap: add hooks for live kernel page
 table replacements
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-6-hca@linux.ibm.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261210115613.2684136-6-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: b9dcjanyazkdii5az8hz1k14o95j1r73
X-Rspamd-Queue-Id: 2CC86100010
X-HE-Tag: 1797139032-6823
X-HE-Meta: U2FsdGVkX1/eUa8/TAojMLAxWGd8I/89zawhtySL5G7DmkeijP6FS3ylqFnQIEggwOYQbg15izDOGM/yVwN8hn9fTNJ56LjIXF62eNUcp2KGGgYFmnL3Gt+X1HFJrSR5GrNLzV13sNpMAbhM2SNloEMkxTN8vGvp48dfAJ+uG2RStfO8pEa6y/JvOHTJCokSot/RwJVd6d134Yh/ibCqhpNfzqQbjUp06QBgz8Lm1LnC0VREqBRAo4XbBML/jLo9uGe6oJemmQ0b1R08TzyBupFLZ/0Zm8aUlAB0yghlVByW6gwc3dMONy0h2hFy4zVWIj7PfuUlO+EwuSoddVbSX9T3HXdxxy+GdPsZcWEvJ75IJNKDb/gK2ZctQvdtWuAVsI6qAzcbGS5Om1YTcXhRjvszZcutkNeE8qO5f0SN7ACGoJaEsTgGjWreQb9GgY5w78mI7PGTE0lNiBxK4bUzKHCnDKwFqi+StjuZP7VeGUf/fQ2LV91Uju09g8A1+vuPZ82Hz0cXAj7RKQ1BeAQ1PExjr2ChwzhJxp6Qm+UQqhRHZ+rr6+dJPLvl/kfqih6G75eymg3ix5mBH6M1kdm2L9vDAq/wuOQFR+jFKXMyQZKq5FhLKaDrgNxpIYDsbuna8ZuzrukdSSmGi4axAWhUKhGLGpZt6E4JobDCO6MewyyhOR8ik/hYqj9FCZlCPwbxGFWqyh+VW4C/tVuCTMwkk4O+pX8mWRGGhBaEOz1cTP7cUwXWgwv64r1nPvHHPXDs8Fu+AuVFOV9LGQq50BO30E2mpzM74muW01DaaptL5m4cKCC/nZ58iP+hPu7MqPVlfrohCRnHHxbtJ8cc4QFAsj5fZwvgBt4Li96tPN2tTQDhqdrQEkZHcxI8xqehdzrk3NgZIv6TEVwrbG6he65Doa+7EIV46L6rhM070Ihv5gsajW6T5/Ih0a96WXqtxuddRsVSTOMPMYnOzRn8rjg
 hcfW8kXQ
 z3Dpvy22pmIf/qBYUJj7mneHf9fgE29ORVE0uKeQGmeIKyWfIO7l72GoJalODLST0x2s+qBlBU/m5UYul3HnxDO2um4OP0GQON15xH+OJJBOrjloDsCT353kEhtC5fdcaou0940UwY2J3Iyn4jcj+C46/qk0WXknzLIvn51+7VOi8WU1VsjSGO76dW/GyoCsiRBy1OpJ4+vZs1ZqGZMDsECgwqPdMVsbePolKTwlfuDHlUvoPhHgy8UJKq+3fHSPG0fTpc4iBBnPiMJcWZAajsRMxOAMuD2ogdc+cHGDzOEO167fInZ91InZNy9ytDggvztg/gb/X0q6Pzg2p8+RYHVHID7W60Gr+qWOVtC9MYn0WRVSoAewDom3AxVCw6Lq4oGJLP7s8aRT35AsrLYwEoyxOvAYHKU5mHIN39roUVcL1VmOs1QrgWlOvhMZquv7Ie8q+68lXIGi9NwqwCXc2Ty/KZLzaRV6BUyokoDdPM+AVxN3+5PVYoLpfR6HHCRMAiJIMuYgvqCg1jgEgVBGrFyOeplpbMEUd3ZHmaLcsDhvVXYP8nOhlQsoRNA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
Message-ID: <20261213051702.k9T5TlJ9Dqp80i5C9dSfbzqcEm1vXSRsa0HO46Pqz5k@z>



On 12/10/26 7:56 PM, Heiko Carstens wrote:
> The HVO code replaces live kernel (init_mm) page table entries when
> splitting huge PMDs or remapping/restoring vmemmap PTEs.
> 
> Currently this is done via pmd_populate_kernel() and set_pte_at().
> However, architectures that do not permit direct valid-to-valid page table
> entry transitions need to perform the replacements differently, e.g. by
> using special instructions.
> 
> Introduce overridable vmemmap_update_pmd() and vmemmap_update_pte()
> helpers for this purpose. The default implementations preserve existing
> behaviour.
> 
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   mm/hugetlb_vmemmap.c | 34 ++++++++++++++++++++++++++++++----
>   1 file changed, 30 insertions(+), 4 deletions(-)
> 

LGTM, and there is no functional change at this point, so:

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



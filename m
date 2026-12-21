Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C090606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 08:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BI5BnW2u
Received: by kanga.kvack.org (Postfix)
	id 1D38E6B05B0; Mon, 21 Dec 2026 03:59:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 183976B05B1; Mon, 21 Dec 2026 03:59:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0727C6B05B2; Mon, 21 Dec 2026 03:59:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DAA1D6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:59:17 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 43E08C14BD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:59:17 +0000 (UTC)
X-FDA: 85567391154.15.E6E2B59
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	by imf04.hostedemail.com (Postfix) with ESMTP id EB4184000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:59:14 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BI5BnW2u;
	spf=pass (imf04.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.63 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797843555;
	b=l7oN3xPOatzz+DmXYFcOAuwq56+D5ijqDc5H71+jy0BqmN6SQnbk00rYcJPw9kk+FKS4lc
	+7392ODCQOgcp246ogAXpp77Apas5qyiv5ILeQ2dG655XRE7cESJ1b5TeWG3yq17DCiFQ2
	AB829MS16LaA5hlZafFB1WsxUQWXJPg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797843555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wKwnodg7axBwOaPXfmA0e0kzJUIuhLpYk7+HtBTZhww=;
	b=vyQHfL6lPHdfpzIKjBn5Q9OrphC4MWVhIPr32OG++FshQCfYKAi9HQfokxOuCHlUyNFdED
	Ea8Mg2sZs6DQOaTuJ+fjQO/x2Vllk0XpkdbkPI9OL6z1sO7fcHV4dr6htRXyY9z64Rv9YI
	mLn+27kMvEVJENPlrDPvZp8u49+fQwc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BI5BnW2u;
	spf=pass (imf04.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.63 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=bi6kcvsoGsaAXnjnshHwgpbFPhH6Bo0MQz08pqlvTsY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797843552; v=1; x=1798448352;
 b=BI5BnW2u36Xr8Oz0dl6Cn8Xh4CoPVioSbAEbtGt/8oV4n9qV6giPQTKjWsZxiY7ywwFhmq8S
 kxYoDJmvSB9TAMJO31k54+3vRmFzvUJT+beKPUbHTIHqLyhAs08gJjlfFkEFFfM6pgBLT61KdI0
 NQuEMFdllkTZpr2YCAdUByPw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fa79085a073dea29;
	Mon, 21 Dec 2026 08:59:12 +0000
X-Mizu-Trace-ID: fa79085a073dea29
X-Migadu-Flow: FLOW_OUT
Message-ID: <62726a0d-0598-46b7-99f8-0a4c0296de8b@linux.dev>
Date: Mon, 21 Dec 2026 16:59:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/6] mm/mglru: allow cross-memcg aging and look-around
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org,
 linux-mm@kvack.org
Cc: kasong@tencent.com, hannes@cmpxchg.org, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev,
 baolin.wang@linux.alibaba.com, mhocko@kernel.org, wangzicheng@honor.com,
 hanchuanhua802@gmail.com
References: <20261220060245.11903-1-baohua@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261220060245.11903-1-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 4tyhcan4bwgmu8q4yhpa9bjrxkf3s3ha
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EB4184000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797843554-713640
X-HE-Meta: U2FsdGVkX19zhBVpaZCClw9J0z1msSVPaf5KXPnKMxd8n9z5vLoqj11y2wgjUGMKW8TUNz5iQubW4XpF3f7pKEm19eKZxDGKTbP1locUSIMxazzUONyLJ+KHPRF6K4HHCOE8UCaOkPas4ZEyTlBuOQs1TpKl9qYs1IF9Ro/5WCYOP0Nx5srkAk5hz1gB1elB5FEReMDMlK+0uf/ZwjRVohIFX4qqU+qYKsh/wFZ4w9FgSj5BghysyVClgtrsE/bzgCV4IMElRF1jIgA7EHxAiiO0ps6UUFvHO2DICKFK0tRqHtmnisKIVPkC7v7abbO5/TYpw2gQtNI7ZFiGOiIb95Si+QD0Vv/rV+Habxb3c1KEDZkbKFUUq2lTwxNWftafsuqZ2ouVpLfw1dMxBUkpkc/TEtxwS3690/smXawwi2rk8bRisWtgixrrFtRZYKSohdG9n+M4vEK3/8BJ6x/VHyJOlwAThHkyQtFJRNiib76pbEq+kEyxn6cOa/7HNB1YMuRjxc6OF99gQYJNnGmhzklLkYqkoXo/Jo4/6rNaBtNOf0XqSjqR334nrFS2S0VqupOSsGWJKlioyEiIVKxOshgKJl8BiEheI2v7St/z1DM4hfSYstG0ghnUBoPyE+NvUwl2elZiDXBAIqdgQYmOyK/Ja8SqsDqIpEO6d02L064qhimxuTSpXYSdbz4yQpV5sgKpOC4Ow9sA3V5ErprC5P82t/MRs1tofgAKNzB7L3KPdgJmlZKyQyUkcp70ch8DRjPKuuBD7fBk4PLHEHdmOXc5zDbW8u6yxCZfulDtK/x4gz9H1HAGApHRkr7D6qb6nq7VGmAlB56zR9I0VazwYIc/nnH5lcjs3m21ChD3hqL5aTwFq81pv7e+PcOfmnW//BOxEbDHF82085r2KjdHrWzkHcHMBIyL7q3GxXczYZ4zbkxUKiuk63KQZPrDYMuGxWsW96ywuiwIw7d4RCc
 2MqwsFKW
 Tx+/XM1Wm8Y++Tqpy4ua7kkq8OBEYFYZA3S+6y63ANRb+BHvXc7zfvlkcV71IOvGwJF7pwApBWAXc5REkv2wWk+846Fs2mD8yjsfGDJVYUn9dbaBwb2gQ7HqsmzPyb2r1AOmjrZNKnV5L/vCp+pvg6bxCJj3et7Gyi5xBNdzF4AnPRMopvSZrQm7skHM9BZHJfTl/ElAVPDZsvy7HVCKj6RkLjppdIlezen6aaHG8yKKcenjzxupwSN6XmmYL+ZsN1Il9BTVLD0o50/dV1CKluuX20klo2Ks5t825Hc0k6buu8UsvTi/k7fL2ILEa4X2A3WF0C0LEzFNFkPUguAvQdmvWGTaV705fROsZpMgUkq7AzAIWM/sV44wx0eU53zgXXBwD5TEoI/N0K1PNcuMusLMF+bXEHfUPum+5X+V8wau2xR6xRkrw4A4CY7j9v04FX/nIxFHt5JId34JhSKUVMki8OSsOVykh1+qAAWD8FfUAD18=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/20/2026 2:02 PM, Barry Song (Xiaomi) wrote:
> Shared file folios, such as those backing system libraries, can be
> mapped by hundreds of processes belonging to different memcgs.
> 
> Currently, both aging and rmap look-around skip folios that do not
> belong to the lruvec being scanned. As a result, even heavily accessed
> shared folios may remain in older generations and eventually become
> eviction candidates, requiring expensive rmap walks to discover their
> accesses.
> 
> Observations on Android show that such folios often reach the rmap
> path with mapcounts in the hundreds, incurring substantial rmap
> overhead. In approximately 98%+ of these cases, folio_referenced()
> finds that the folios have indeed been referenced.
> 
> This series enables cross-memcg access tracking in both aging and
> rmap look-around, allowing shared folios to be promoted in their
> owning lruvec regardless of which memcg is being scanned. This helps
> avoid expensive rmap walks for heavily mapped folios by discovering
> their accesses through more efficient page table scanning.
> 
> Barry Song (Xiaomi) (6):
>    mm/mglru: simplify folio updates in walk_pte_range()
>    mm/mglru: simplify folio updates in lru_gen_look_around()
>    mm/mglru: simplify folio updates in walk_pmd_range_locked()
>    mm/mglru: avoid per-folio RCU read-side locking
>    mm/mglru: remove redundant NULL folio check in walk_update_folio()
>    mm/mglru: track folio accesses across memcg boundaries
> 
>   mm/vmscan.c | 67 +++++++++++++----------------------------------------
>   1 file changed, 16 insertions(+), 51 deletions(-)
> 


The direction makes sense to me. folio_referenced() already counts
accesses from every memcg mapping a folio, so letting the page table
walker and look-around do the same makes aging consistent with what
rmap finds at eviction time, only much cheaper. And with
folio_inc_lru_refs() using the folio's own lruvec, there is no longer
the problem of applying one memcg's max_seq to another memcg's folio.

Two concerns though:

1. Cross-memcg folios go through folio_inc_lru_refs() one by one under
  the PTL, instead of being batched. With shared libraries mapped by
  most memcgs, walkers from many memcgs would keep updating the
  counters of the same few owner lruvecs, which may add noticeable
  cost to each walk.

2. Reclaim of one memcg, e.g. when it hits memory.max or for
  memory.reclaim, now also ages folios owned by memcgs outside the
  reclaim target. That work counts toward its reclaim latency but
  doesn't help it reclaim anything. Maybe only update foreign folios
  whose memcg is a descendant of the reclaim target, which still
  covers all memcgs for root reclaim.

-- 
Best regards
Ridong



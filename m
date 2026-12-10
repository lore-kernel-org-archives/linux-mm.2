Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 240DD606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 08:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLMztX6N
Received: by kanga.kvack.org (Postfix)
	id AD3046B05CE; Thu, 10 Dec 2026 03:52:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A84436B0744; Thu, 10 Dec 2026 03:52:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 999A26B0745; Thu, 10 Dec 2026 03:52:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 33D8D6B05CE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:52:51 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A02B416066D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:52:49 +0000 (UTC)
X-FDA: 85527458058.25.EF79135
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id D67C7160006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:52:47 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZLMztX6N;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796892768;
	b=Qihq0WgEqFxdDoRx+VtpcPnRcbmLOm2nApXTpQP7DEpLo5u+7xy3tDomQxulObz9rcyvSr
	DSaqdTNOufO7eG6mKJm24r0xEspmGRAlCzUqQFKtcX8qhw375T3iUGNtqBGIl2y44wP45e
	9t0/JJuvy44pLZavxICH2Z57m0r5RI8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796892768;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rtDnNzpvmw75m4iSoJr2ycgavzDPfK5vCaqwyPXjPYY=;
	b=e6iCRgRpQi3PbY1yvdt9IDEmD5J1wwpuoEmX02/KiLHtppsLKeGi2RWHDKVI062f+54qdY
	azHkskr+64/LomMOfxkjpeAcmFjZ9TvECTub+BC1S+VXAi7BHrfrf7UmWocp/4DhYyiCUy
	sE4Roltf2m/Djt5eAtVdLXRkaxZ/mZ0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZLMztX6N;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81AC361DB7;
	Thu, 10 Dec 2026 08:52:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60511F0092B;
	Thu, 10 Dec 2026 08:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892767;
	bh=rtDnNzpvmw75m4iSoJr2ycgavzDPfK5vCaqwyPXjPYY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZLMztX6NNA+sEEJvmzKgpOFfL6XY51MOQG00b1DPB+7nVW/HBb/DyOWs+rEv01Syj
	 4AfbGSiJ4hC1mjrYSKVY6hV90WeuDZxtxpnY+Fk5y4QLPXH1KqlaEosgl4YCE3liL/
	 fnrIfmYxRwaS9oNV3hw1wj26xJ/8fKGO/25w5bMpRjVtsKh+aNZhzQ50wKrKhxiXN4
	 b13yASPADk7uDlZ4s1qccpGwLm4ZkI+2TF9TItKu4MBlYCFLlJSgz7kJnQ39rMDt7X
	 kBnd1hC5FEO6xcJ2P+H1n95HdJJCaOTwzWMG1jG3o3ZpOH24Yo26LMNCaWYTuW6bmY
	 y+oZh0wbY/riQ==
Message-ID: <b9af2969-574a-4a8a-a6cf-ac3b5bfe07f5@kernel.org>
Date: Thu, 10 Dec 2026 09:52:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] mm/secretmem: avoid spurious SIGBUS on concurrent
 faults
To: Qi Wu <shijing.wuqi@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org
Cc: Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org
References: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ckaxk681c73t6uqafpin8874nigoc54b
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D67C7160006
X-Rspamd-Server: rspam07
X-HE-Tag: 1796892767-200413
X-HE-Meta: U2FsdGVkX1/0bHWNY0TKHmAMWZbWbM64XDnaaBO0OKoCezR/PyD8O52oVcsx9dPjKCXPsPqxDPb+J1a4nonpTr6MQlEyXthluez+hylberAH8mhGoFnJ/VQBfExncIzOHVVZLlraeo5iNimAVTMLBG26q/Y2KDsTP/bhE5W9v5aK8DfFvByETSL6Ugq8xW+Aq1PGuGRWQpKhxZcT+0CQ0WrJvA5KWXmgXoeq5DuTAEzshPV77gnsD1upGL1ncl/fx9CLo8u+6ICV/dKoUlTVwzkF2I2019lLUmjH6FpOiZHGi6y7GfBnX/6z4L95ALNemeQbj77nP/yUthSCSPktWeZ2WFT/75m7j+i6wmVP2Ae4qxYYKONXqNP3JIipypPlOIEbgppoqHMB/7KaR0LFYos3zum5/B3n2lPEo8+5JbZizsMk9nuAuEqlIBYmTVOIvePSUhVjyPNezUSJmPfpMcCkZ/c0Vsc25cQdHmCm3wdA8yKpFOxcfW99+f7v4CqxutSFAUHpfD8/CbTmw67Fu0q5fiEg+b3qOsPYNguFZxj+81gdiC2fQvRv2YK4/fmgWhsx3zQ3fMXRL/P8rx1ts5nKQZY/ION6F94v9T8xyrbgW6LHj2tlOtE62fVeuxNQ0F7AgS0PRHN7yCEWdCFqMFHTCyWwMHco/9GqHCjCRIaW5Mj2wGbNClSn+7fgXu6IVYUWvamKIX44ZXAMpnCwqOwic9a5ss32yuM3NWMtrPT9jLpLAY+uZe1rmTUla4MkvacB6kgimnsCoa0DHNwAHShhasucam0iSfV/NU2wgcmHG37L3mygL+GJZpdKHWyEAW7hK9Ta73ncMRhWmkgSmuRQrYCapiyq60LQvOG3LPGiRY7dVRJC3gy/CuATm8MwG/PaTAnpu2NlJBAlOeltXIbu//m4TKwv1safZ01TNlDW+WZyImujiSDb0pvuD6QQCw8EMgpJ2mxQT18X8q4
 3AHrFWDX
 A6v6iPp9KPDrzVHY4xg1mDins0mRQQxHcWSRLvBm3SaJkdwi3h9vMOytZXnwpqHB6VFc0ZFrylAn7Jt8UUuFnb/QATDf0d6cgKIwEP1aUBqnidsG18cSnIMu6++XCUpU9ASf+fzzBOjwNkmNj+WcG6g28lGqIJFrDON9RX+XZEUEPooJSSu8hIkXTpbq4BOzYmlXnCfJfH/xuIiDKssIfOw1b+Uh475YAnVpswMQneDQ566W4MVDPb5R0XZk6HI7YDZrtUyMZ14dgwd5Qaq9KlLTKV4EHNd+sQrNpTfeAVieVNLFksGYy1+9l/PaUag3SGB4Ph7/P5Z1gFgKXYqvC5cjDi7We2jPIlLLvoz5m0+H46hy4bOXHTUE7x4N16t9y+FEk3fsJXK1pbzDQr3KghMhdgfem/5AW38oP92hygi1m2veKJTK7OUXCQmhWqYDj79u40heg7rbAhwiJI2Yvb1JTf0WkZ0VRyPqH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 04:25, Qi Wu wrote:
> secretmem_fault() charges a folio against the user's RLIMIT_MEMLOCK
> allowance before adding it to the page cache.  The page cache only
> serialises the insertion itself, and filemap_invalidate_lock_shared() is
> a shared lock, so two faults on the same pgoff of the same inode can
> both find the offset empty and both try to charge.
> 
> When the remaining allowance covers one page but not two, the second
> fault fails at secretmem_account_folio() and returns VM_FAULT_SIGBUS
> while the first fault goes on to insert its folio.  Both faults only
> ever need a single page, so the second one is rejected spuriously; a
> retry afterwards succeeds, because the folio is in the cache by then
> and needs no further allowance.
> 
> Add a per-inode mutex covering allocation, charging and insertion, and
> re-check the page cache under it.  A fault that waited for the lock
> then finds the winner's folio and reuses it instead of charging again.
> Faults that find a folio already cached never take the lock, so
> re-faulting an existing offset stays parallel.
> 
> Accounting is unchanged: the allowance is still charged once per folio
> inserted and every error path still refunds.
> 
> A reproducer maps one memfd_secret fd MAP_SHARED into several
> processes, leaves room for a single page of RLIMIT_MEMLOCK allowance
> and faults on the same offset simultaneously.  A control run faults
> distinct offsets, where no folio can be shared and a SIGBUS is a
> genuine over-limit failure.  64 children over 50 rounds for the shared
> case, 8 children over 5 rounds for the control:
> 
>                               faults   SIGBUS  retry_ok  retry_fail
>   before, shared pgoff          3200      939       939           0
>   before, distinct pgoff          40       35         0          35
>   after,  shared pgoff          3200        0         0           0
>   after,  distinct pgoff          40       35         0          35
> 
> All 939 SIGBUS in the "before, shared pgoff" row succeeded on retry,
> which shows the folio was available and no extra allowance was needed.
> All 35 in the control rows failed on retry, which is what an over-limit
> fault looks like.
> 
> Disclosure: an AI coding assistant helped analyse the race, write the
> reproducer and draft this changelog.  The fix and all measurements were
> reviewed and run by the author.

Who cares about this races?

-- 
Cheers,

David


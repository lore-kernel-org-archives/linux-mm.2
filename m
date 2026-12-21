Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A520A606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLzX9/Gb
Received: by kanga.kvack.org (Postfix)
	id 6BD766B05B2; Mon, 21 Dec 2026 16:51:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66E016B05B3; Mon, 21 Dec 2026 16:51:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55BD06B05B6; Mon, 21 Dec 2026 16:51:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2485C6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:51:26 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 63A421A167F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:25 +0000 (UTC)
X-FDA: 85569336930.28.8F5B82F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 88689180004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="XLzX9/Gb";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797889883;
	b=SA6qcYP+q/IpDLslFyXN5J6VGeJ5X5xyA7v87+tJMIdRkt9NkauvkXUPADdRyVzqoEOFuj
	5nHyrO5dRcG3tVC1wfRXSLmGPKPIKdd6uhOl5+sg3ayV9O4fNGXeEU46TDyyXSgGJ90Cx5
	Ra90M0UMdB/Pm1/TJcHbxstg7F3XjZ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797889883;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IvHT5VxFV3oVGIfVf9x2SfPDsBHqMCV+MwLiz+t0HF4=;
	b=P3ma9BQ0Llr153LmCVx+dC1xL6M0HpcZxlrrh3/OzoCMy9sMAkxb/t4HobkpHz9KEtfD52
	lfqZO28F/WEXRmTlE/e+vd2dJGZXfkW5JZQQFAOqkG+pGiRH9x3Fu3A+t1QV8nhsGO1Z3c
	XrAKZEFI1A0P4CZ1IN3fWnL5BXVpGZ0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="XLzX9/Gb";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AAC5C45217;
	Mon, 21 Dec 2026 21:51:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC831F000DA;
	Mon, 21 Dec 2026 21:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889882;
	bh=IvHT5VxFV3oVGIfVf9x2SfPDsBHqMCV+MwLiz+t0HF4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=XLzX9/GbCoSdLu/e4WGkphboLI6cmcDCJkCea0npXT9SUewBTS6+ycaCmhcKVI+ZU
	 uJ73olyVf9m1k6moUqzhRqgkN/ptx3iyd98AwMPV//0sQM+oeALo1344pWlJFnpIkQ
	 ZfNZmw2oR9n5091dvwlNcMLpl4gLIGCs6DTyG0KF+hr7oXxkXjirwKRdWV7Eert33N
	 5aGK2wAThnY7GBUTVByzLvSQxINfGzbUy49FwVdJ0eZhoe+/kj+dMCBxIMKmOBjIvp
	 IoZ5E5CoEFUJzBPpzYlUUEWkUJ3OTrU8cJfGEFzVGJi8MWf/GK8XH5Uc9atGhUjvvx
	 CNrviCMPFGfkw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/2] mm/memfd: reject seal additions while the
 mapping is frozen
From: Pasha Tatashin <tatashin@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261219104039.40070-2-longwei27@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-2-longwei27@huawei.com>
Date: Mon, 21 Dec 2026 16:51:18 -0500
Message-Id: <179788987842.2593083.361421434837052867.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2350; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=pN7s6MoY4HGfKUefkqrZU/rqf/EAH+Tu1lLWYA9PXfY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZ9YT0Bq/GR5NGEZJwq0idwFCKffYpZTLblOm
 ccTPM7uyeWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymfWAAKCRC7dyhM23N6
 3kDoD/0al0ITPAXaBp/y1d+gWoCx2RCNPBUNa7V0soZAU9n9WfCrYWcCkAL6ZS/TfVr/N9YcvTC
 Ps8/HfDH83AeoTd0GSmfbp6KrztbkW011/G/Pwmd1sK1b7MxUisBbjmbVMxPGFvQGhOL9LvSUpr
 RUNf4ppzvc1RZE44yvhOFwnDsaS3o3Qz5EXk62qvycqyg0DrOKeytT6bvu9W8kDJn8t2dtNYmCc
 KOGO6I8qAcrBXfka+REAM8pVYWG3JRNGAkHrOw7Z6U8emhuYJRykmF1MH79iRdiVoaLuPrmgsqT
 pf8476bJBicVx0ucYeP8aXpiGXpj+Zin346ll+k8QghjBEoXdcyXBCzRjGT1a6wKZ597u3ic4tB
 NClC+DEa4mFJP69IGc9Yb2e4UzmrfEr6+Q22vYRNCS6tPbBt7aD0n2irj4ruii2wchEYYxE7wAG
 gf0XOk8MvRnPGVB6upWn92ExVO/0rCuYNlwlrP2r1nTXK5qZcJokyFLLVdkV6WtDAfgWWiy694m
 aGY/8SnTmcWTgdXsWGOtjETJSW+8TkjU8OfjPTfNihCQ6bHo9S3A0GsjBtAPoqvEqjl5txFi15b
 4w3u14mEjREKqUEHgNGalZ/jS/wXvvaEdYcwyTKiOwAKsg+ME5+ES0CK2BaD7Cq6d/oy8r3RqUP
 kPjjI8UsbgTTD0g==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 88689180004
X-Stat-Signature: u6p9hzngn8pzxw6de85f1je84n3gidb5
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797889883-236841
X-HE-Meta: U2FsdGVkX1+gJCFGCYw+SdNs1j5t6OoTI4K4F9fbA29L63mXYqFK8/EG703TmZHLeU1s3hEFHjBDdAfu1uTgI2Wx7YhSWol9Q0EgvbYLdm5C/RW7h6uyZ4JIghQ12CTdhQWCk9YkeO1Mz9SQSQbLDy+WPhqlNp86gkHH2KMHDvJnobvtfFVik6EaSKNX1VgJqvQmZUi4kVpjgno8KToj08H1AjBywGotkhIMoNadvE1o/PMw+Q5u6PvlYwn8CyPUq54Mq6iaLYTfSyh8Bz5oXKEWM9NU4eiVORhFOZ5vONv8NAYhtgnPqy5JXblbJiecoHLbpCwUHnOfpZWebuIKe8Q+Bnc/B9qLP87Mfe/P0oe8YajeCjQH1B3BJFBIEXLCcAgnU3dTu5+FyhAStRr9yKtI8A5d2pSsuGBFZogs+rAkJwOy3fCAip9n6KhIbwjt3RjpqrFzWnMUOTiw4HasdFBWwtaN33g11kBJ0WRw6rf3UM+S1SfYqmQy+R8LzVJF2fFsrhGL2e58UMHO0mWUX1pqC+6Ug38Jx9K6G5AAsZ0GKHKiDaV4zuUsxwmDSlGPMBOcdBGXKOw2XHhHf96rLvL88vkLWS3AXEt1BpWIi2dVJdMS5f++VBxxhnq+FyDRKxTjm7JpEwOvpQoXMo0qb5jltr4w3gJ0AnKUq2wZFDTuGYfX4uo9sAyp2vDOzYjuvlumeClCLSr39YGhs0phFbDnFmSmaAiGQtl12/ck06kowRWTEDLyHS9oKnPSz96OXl2uDFyA+uQbTtBrK7n+fz7IuFNm8PBScVwpt4kF9CBxzjmXpvVApclKMGRZXvl2nTrVNbDFvtW0ZWOfCuvt8Rs1aVAkvBDROHbJRoUqBc91ugH4Ff3MFqwa14aJQNfLW1pkUm/HeCWiuiePGv25rdtgIhMOS90M4JpJvewXS9Nqg2e5oZrYnkJxvgIpijSLCmV1sYXWx0XqFoN95WB
 5gV+TLGB
 bT9IhfDvv48trAVRWR9e/yaChPgwXc5mCrTuQQfiMMsc0Xq83XkVMr8G+U+EyLbHOLEgB0tUXtHI/yIYyq6wvAI/4LKcKOvZ5tqNOgq+CzN7W7K046/rW6v2/5YJ+UnNC2gL2g2i0mIsu8ErnuE5EAAvPSxW9inW0u9WMQ3zhHAh8VIsa05OEWUAGm/iaGLtxsAwLV/W+ehKl3w3H9eqcy3KTY1A9oQuNItF+GRGzbbGQZUHP95hFyIfJjBxq6slWcR2T/K6OwBpyNupIbMZujkDk10RhaoKIvvpRqKWHsAxcHzPGWHqFH5tsRI0IjpKoO4g2QNS0DIrWjbFyOmZDQlkV/PD9UBhJuzqJ6smBNvGCYQRy54SucioZQY+TQPH+wQT+ru96e4vHY3eC70aV0CbLAvnqsajKgZQr1Jn810ePCU1V3bqY5kuQxyluh0XgmVYtiagNv8fvybVxW2AY3dIjlA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> A seal added to a memfd after the memfd was preserved with a
> liveupdate session is accepted without any error, but the seal is
> silently gone once the kexec handover is over: the retrieved memfd
> no longer has it.
> 
> memfd_luo_preserve() snapshots the file seals into the serialized
> state, but userspace may keep operating on the memfd until the
> handover, so the preserve-time snapshot can diverge from the file:
> seals can be added at any point in the window between preserve()
> and kexec.  Operations that SHMEM_F_MAPPING_FROZEN already rejects
> (ftruncate, fallocate, writes past the end of the file) cannot
> diverge from the snapshot in the first place; the seal set is the
> one preserved property with a change path still open.
> 
> Reject the change at the source instead of resampling the seals at
> freeze time: memfd_add_seals() now fails with -EBUSY whenever the
> shmem mapping is frozen, i.e. from preserve() until unpreserve(),
> and after retrieve() until finish().  -EBUSY rather than -EPERM,
> because the condition is temporary: it goes away once the live
> update is cancelled or completes, or the session is finished.  The
> permanent F_SEAL_SEAL rejection comes first, so adding seals to a
> memfd that already has F_SEAL_SEAL keeps failing with -EPERM while
> it is preserved.  Seals that are already present stay addable as a
> no-op: the call only fails when it would add new seal bits,
> consistent with memfd_add_seals()'s existing idempotency and with
> shmem_setattr(), which also allows the same-size no-op truncate
> while the mapping is frozen.
> 
> In-range content writes are unaffected: the folios are preserved
> in place, so writes to them still carry over naturally.

The commit message is too verbose, I would reduce it down to:

memfd_luo_preserve() snapshots file seals at preserve time, so a seal 
added afterward is silently lost across kexec. Unlike ftruncate(), 
fallocate(), and writes past EOF (already blocked by 
SHMEM_F_MAPPING_FROZEN), adding seals is not yet rejected.

Add shmem_is_mapping_frozen() and return -EBUSY from memfd_add_seals() 
when adding new seal bits to a frozen shmem mapping (between preserve 
and unpreserve, and between retrieve and finish).

otherwise:
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEA4B606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 12:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QquedxDp
Received: by kanga.kvack.org (Postfix)
	id 6E4266B05B6; Sun, 27 Dec 2026 07:41:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 695286B05BA; Sun, 27 Dec 2026 07:41:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AA866B05BC; Sun, 27 Dec 2026 07:41:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3AF616B05B6
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 07:41:42 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A1BF9120432
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:41:41 +0000 (UTC)
X-FDA: 85589724402.14.E1F2BAB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 02C4480003
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:41:39 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QquedxDp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798375300;
	b=5E95JhvccDH4P4/V4xRhX5s/fhjOP/ETuy/Vwhf1o+KQ0UchfZeAYBLNs4rvbTvoyQNA/S
	4beq3Hj6qum+NgULfackNMj2nxBPwVhBQ6tYTfCnOEr6q7BaCOT2MQmz4GWs1YtjPsvc4U
	FlBUEvy8qaTiO/gACidG0bIWwmXadFA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798375300;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=326exi/0aCvLqFTjNRHRCnpUyn3lOaN4wTV1SWqEv2E=;
	b=Hh07q1NmvDIHWp+qPuNvHBFXVkkgHiF8UlX5unC0zD84EQRU3FjBe19i9t1L+bU3dF0AKh
	F1nJG4k3uxCPNx4iPfh5C5+IgiUWMnYGWT6EVXAEo6FqvbJV+Uy5WUHO87a5S2yZkmtbDB
	8x3gPdhKWfecjD08nLiSXgf9nsVcuFo=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QquedxDp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F350640649;
	Sun, 27 Dec 2026 12:41:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69D91F000D9;
	Sun, 27 Dec 2026 12:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798375298;
	bh=326exi/0aCvLqFTjNRHRCnpUyn3lOaN4wTV1SWqEv2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QquedxDplPsrXdwE5GqX2oSgW3kkSYhkXH5M6fAJwM0ScLqLcPc28F8LM2WNLBTOt
	 JvJ8OOYJA9F2AbffJTI6Fq2o4Vo1f8TL0YTHvIFH7AkV8p/KpknDgcvmutljaTh+tS
	 hc9uxQC4V0iBGJW3VMWKTVwyx3BvgJduXkwJZpXhTIspeqrgSoLK0QocgwKp+4WvpB
	 HBA9q2LcsPcn4VXkrIwywyjSmgQA0oQ/z5iLKj/qBG1VoOm1cK++2HbKlxDKitjlh5
	 g/GF+dP5O89J9O5wRuW9d7EBxA09VPAn7uE+0lQulpYlovFRpywF3kkVwbxQ3JPrkf
	 AYkSg7G2cLKRA==
Date: Sun, 27 Dec 2026 14:41:32 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
Message-ID: <azEHfFBX30W4sbxW@kernel.org>
References: <20261222045005.1049317-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
X-Stat-Signature: hnwp1tck69ckyfc6sk7hbhahbrbtq18q
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 02C4480003
X-HE-Tag: 1798375299-422624
X-HE-Meta: U2FsdGVkX18CSETX5fl52Tsxve3t+7xVUk6jhgdmcP8lv7S3NW7/mEBWzVdXKkYHVMLJOuhfINKOGm4b6Fibf0OKc9fx2G+ivY0CFaQ4BOWh/xvQ1juu6Auhm3PT3NoQZ4I9zq5Jw/f2Xp9xEdwvfm4oFQwquU8XTu8JbHRg8sa9smV1Ld1Ng8OyjTHhst6VXl7qJq5HZHXRm0gav5z5wqH7qt/zJ/rnx6Tjy0tNSiUljp04dcljVcQ4n6FDvqSbMVgt6M4C60tKxNbhf+4fZJhc/WfSF+QMu7T2YE88xnjQ7yG5R5A/QD8jHH2+4jTN9MspdWvgMHfDTXxraUExxAezVa0Md+sGUyQxXcGywFhOgg6dpovKXqRvcFVXbQKDg08/zKeghB5nEJlvWFDoR4FfcQLHVqks3N527UZOcyqrMTzzXPznew5S53CufR5dB3fEepNAEIi3aeWtxDYuePWTyr52IL7/nXI4u6UcxIY29DV0xLIz7EEVOUWv5OUhUomJTCTHMzNcxCuO8lHmaQ12wI+sN0MkbG8AEWB4i7ELSJT5EGLrTrnvlYqNj0hiEHEI3b0uciORlYPI9zFjH9YJ02PY6pVmVbl8Z/DRH16VZsklMPh3mJXeIjZb1fSu1Hv9sQHLhRd+GvTayeKerKUPZzWkbo41yfWhnFevYv6ufYyNg+l/ntRDwIcQH8xChGP1kYImWYt7jZ5o5krrRUTiFe+bWW9MJXagASICJJNiQsdrU+ErVD25XkfWw/ShT16U69j0F1vdvhScVcJibx1V9IhdyUHTyLBIsPZbUeu4s33bU+4dfmrIEG8+5Iy7tuzkyCPlKGnBbYxTcaPrtiyErtSfzTGeFzTulBnnzUksqNdp7/1FSH353aDyDb/3roHIjM0wIQtGvEerB44zfKyp2AJOv7v8HLYlX3fIxcjFnlfmeoFKMwZUOdj9LfRfh5FjWJzB0sSdJt8t8UY
 we9OMk4S
 k0rTv0y0gtv7U+ap3xwQNcbta1t6D8DdGxAUYWzNCg+38j8BRuimr31o4yfk59X7bBqEexi840bGQkXKIUuwmI9bHWqtHF8kuV/upPKcq/O7Sdad1qSPjY7io/t66ofPuiwYWC+Ak36K7zSI8DqkYYNnisyCWd2tyqVRhz3xNrVqA7FYuH0dRBpYKtXgQHC2ZEX9TB9T39pWcsnqXoxVYjnPLLYxofhrHPrreXfwL0SP24pPvNlXR94RPDKEAh034aUEzhvlBERTl4epuIafUnItl732N0xtPFSv80BHakgQXxI60L1O23DF7YlMSe7dOlNAboiY1koVOq6i8ISc0UWlNVQMkqaEjYCh32C98raTY45W8pJaIZcqNdhcafu6tMCCkUS8tzHWBPU44zVogL/sKR3y4++wFh+PjHDkv0N5iBbd9RIw6fn53hiARQFym+c8YxCjBk7vjNU0C2tQDGch6kwLnL2OwA/gDL2a7SFi4GmAJBmmgBNu86yEOou4ZvTfkjooUPA2DQqemduAANAOpXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:50:03PM +0800, Long Wei wrote:
> memfd_add_seals() now rejects seal additions with -EBUSY whenever the
> shmem mapping is frozen and the call would add new seal bits, the same
> mechanism that already rejects ftruncate, fallocate and past-EOF writes
> while a memfd is preserved.
> 
> The interval matches the existing restrictions: from preserve() until
> unpreserve(), and after retrieve() until finish().  Seals that are
> already present stay addable as a no-op; in-range content writes remain
> allowed too, as the folios are preserved in place, so writes to them
> carry over naturally up to the kexec.
> 
> Patch 2 adds a non-kexec case to liveupdate.c: while a memfd is
> preserved, adding a new seal must fail with -EBUSY, re-adding an
> existing seal must succeed, a memfd that already has F_SEAL_SEAL must
> fail with -EPERM, and sealing must work again once the session is closed
> and the memfd unpreserved.
> 
> Long Wei (2):
>   mm/memfd: reject seal additions while the mapping is frozen
>   selftests/liveupdate: verify seals cannot be added while preserved
> 
>  include/linux/shmem_fs.h                      |  6 ++
>  mm/memfd.c                                    | 13 ++++
>  mm/memfd_luo.c                                |  5 +-
>  .../testing/selftests/liveupdate/liveupdate.c | 62 +++++++++++++++++++
>  4 files changed, 82 insertions(+), 4 deletions(-)

I queued it for the next cycle.

> -- 
> 2.43.0
> 

-- 
Sincerely yours,
Mike.


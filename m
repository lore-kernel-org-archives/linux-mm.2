Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9818E606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 11:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU69CWSl
Received: by kanga.kvack.org (Postfix)
	id B72FC6B05B0; Thu, 24 Dec 2026 06:46:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4A026B05B2; Thu, 24 Dec 2026 06:46:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5FEB6B05B3; Thu, 24 Dec 2026 06:46:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7F5C16B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:46:17 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 01AA21C4638
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:46:16 +0000 (UTC)
X-FDA: 85578698394.03.ECBAC87
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 61CF6C0008
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:46:15 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nU69CWSl;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798112775;
	b=rPoudxQiTKqKWlsFoY60knqYuOJvysFNK6EVfQ/44rTag14wnDCSTylroAAayZXSnVHwYY
	zL4GqN1EfuaJoAAq9jqR6yazx+C00e4EK8/7OYTf9b0SD/OM5v2036Nw/i5rWsLLYoGvai
	Ag27mPn8uo62CYmvuqOksTMYIlOLvKg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798112775;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PCnMXDKjF1n7ZobIsRpnyOfKd3idOanNUK9xBFfKlpI=;
	b=UJON4Z+nKVwzDb4t3GcevIodI3f4+5iu3EYKrfvwTe7q5NTFxBrY9XPDJbNKF+5ndzoyx8
	QTHzu4iK46FrxG9Wc9jcEf3YaBndXYsoLwlXMZDv+nyRQyh3QHS9MfDYA0VIGxJMN3Yft0
	y+yzvzfFit1Q1OXIzc6v6zniZhYWAYA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nU69CWSl;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21D61601F1;
	Thu, 24 Dec 2026 11:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF51B1F000DA;
	Thu, 24 Dec 2026 11:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112773;
	bh=PCnMXDKjF1n7ZobIsRpnyOfKd3idOanNUK9xBFfKlpI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nU69CWSlTQEyS5Wfs4zUmuDtA1cu8f0ZrMSY5J+jPFfRUpghq2oT5GdNAcvUlOgDc
	 cB4lvlE+GrGyAvmgcv2Ul2nl8SyCObtPn5fPWfKZJ/cHNyruHevbFpES3kU6RK1LLQ
	 HL9YO480PjLO4sCh8Tx4LoLebTl5AAgFfi3inUby6a3uCCYYDDWceFNznAz6clN8K9
	 kEMOe41hXjh8Z7oxHWvXPBY+iS12hKPtODM1A5F1EA/NIECKyf+G1vFPMyeRNct9w5
	 CEOWo5oQHeSeURE5K+Sa+gCGY1lk8hCW+IrAspiGGkZJy76kmNupVijvPrHKOvjvHl
	 TS4NFG9qhLBVw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 03/18] selftests/liveupdate: Add tests for preserve
 and retrieve user argument
From: Mike Rapoport <rppt@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>
In-Reply-To: <20261123233924.3970932-4-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-4-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275979.3033804.6488676130386092791.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: ubp73qio1ywep8b5zo6z3xqdfftm3r8d
X-Rspam-User:
X-Rspamd-Queue-Id: 61CF6C0008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798112775-917589
X-HE-Meta: U2FsdGVkX19Z7SIIZY8HOvA0784INlANbXAXx7rgw2n0B5NoTzY6UOJI+OseftwS75oU/gPzzg03lnphV4iRNg3h6Zu238/poXAmf6WWWIQLa4OWRedm2e44g2y0f3ICpap8b4ZEWRQf+qHhj+BkQ3M7eWBzMWlUhmLmJMIbgHRl6lZXX9q7H6D9zLEj/OS4IkQX6e4mYXk+S7qQXqbTsaw0SssFbjfmhHu9wr6mNJ2Vl1lLDaawaYeUDWN8KLBEEzzVkMyrdjTyI78lIzrNXUs4rXyuV98r5Z9ZaI8RqnROV2f+KyDRhCMrJDt92s6qK9aEeWfG2Ul63GHwwt8VFhdr+LmqcSz6B/z57ZudelwwpTRM3t/3RTx/0eKp5ES2OmieNltnxQuyhnjwwV3HcRxwMz9OBeX9IovRWg908lZ8HCnDtJ5/lI5UasNXJEYzUSC3y6WH40V1TCh47ekD7fvEwSStnMM8RZEzrRKKqf0zwH88T+xAuHYXYq3R9LIddNpjhtUH4IX8l8sPgIW7cSPR/6Wp9ot9y6unYZsmLo+aVwotBYKgYju7oKSW4zGU0ZucR6WtFckpyBju5Df+LQZrURvVizT9uleVHfmTifWUtysw64dNhI3TH2j8ye4ThQ0YqqFuMoTZ11UP2OcTPUp7joTKwMQs6SPM85b7G42jUipt5uzRh6h2HDbUKcR5WeyK6od7Lr3FGCu0gDhc6kyqZEuvTLtWdjIwa1szEmcP2ju5KGnFVvPEOWjN64ekM7xZ6GWzMSdFcLWoUcwENH9wkcaKfTQFh84ZqbzHtRTF9xfxgQjRU9cfLgM9SZyktumHF4UrLgxlhJ9LFSvEYaR2e0IUK/AMNLLJ+IEPCAe+X34d0Nu3VcGHlqbyHlefrHspygHUec1hlg3KVAGxtl+x1yONsHRkiPHtjhMPmLh772uPE2mSl+WrrFiBzXQQCdy0D/5ncx4/B2W5nGs
 fdiPA8nz
 n80u8mq7+GenrR+EpMbMjjXH3eQpXNRWKDpk1JmIbplSrxtKf5BIOFYPAhbyA4yCw1Ij1HN7jfNAw1eaYjK2w6c5EbRkIZQtwDm5f4yJF1jRbKiaClKIsB3UGY3ktgWvvNPo1TE+YHgFGbEViWHyFRDUaxUm/TDb4pTHiaG4ozeTBP8eDO0SVrizbiyFETAJSnvoVZGscj54rw+g5nC1NNB/1qlDZsmgegomorHf51ATfOuv2ZgT9UmSZb5kedfvzw12U4//o83iygZauh9W4yVb8i1TVkD/Of7u+8IOfczJNO7G+/Tp16JLtxHQAhmdY4ut7IYjw4e75BWsIUYxBUa5gMb+UrEbI2Jy1qxOAU8ju6EGT+YdZTWhDSK7f91TMfwPctHBM3ORUXOdNt3nsK05y/dQ9lISOarPORvzEJFGeUH2ioq/wOa0S+x5oziq46Wr08uArarGLT295n/n0UAruwA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

> Verify the user argument support in LIVEUPDATE_SESSION_PRESERVE_FD and
> LIVEUPDATE_SESSION_RETRIEVE_FD. Add luo_session_preserve_fd_arg() and
> luo_session_retrieve_fd_arg() helpers to libliveupdate so tests can pass
> a handler-specific argument.
> 
> Add a preserve_memfd_with_arg test case to verify that memfd
> preservation rejects a non-zero argument with -EOPNOTSUPP, accepts an
> explicit zero argument, and remains compatible with callers passing the
> legacy struct size up to the token field.
 
Maybe add a test for E2BIG as well?

-- 
Sincerely yours,
Mike.



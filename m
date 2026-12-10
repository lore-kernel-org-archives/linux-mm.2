Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E261F606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 08:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfCzqBXk
Received: by kanga.kvack.org (Postfix)
	id 09CDA6B0746; Thu, 10 Dec 2026 03:54:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04E7F6B0747; Thu, 10 Dec 2026 03:54:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E57A56B0748; Thu, 10 Dec 2026 03:54:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C4B6A6B0746
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:54:04 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 569901A0596
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:54:04 +0000 (UTC)
X-FDA: 85527461208.05.C49E251
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8D402A000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:54:02 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XfCzqBXk;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796892842;
	b=kJusskPOnThEZpUyJ/tAA9pxNIBTFbRNHb7UwLNknN+FWo3aCf+OJ+rUP7afVtCJgE5z+w
	SGZegKnpn8Uixwr7cd+R5mbXOm//GAouCv7tQHRH5l8JJ9xZGZCIF0x62N6FITIRvqBhaK
	cE8I7sv1+HGafFDmhJuxdwmXoWkNokI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796892842;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZD8LwCqX7qBhqf/I2/qiGwy665+bGRticCk4cIaFiqA=;
	b=2QTysjhq3p05ct/YCZB8Oa4iDrw+AK2oYYA76xf2vA8k7ygMlDMFVyFUAE+VdCgM+p3uXt
	teIgyGVtk4XwslEWlprAMZDDyoX30DexIq6P7sh36V9JmJQHXh2dkaNU/9EuAiwhm06YSD
	mNgGAyFg+Fn0uF3RnH3Vs3rK890DfLU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XfCzqBXk;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 762F245383;
	Thu, 10 Dec 2026 08:54:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4D51F00936;
	Thu, 10 Dec 2026 08:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892841;
	bh=ZD8LwCqX7qBhqf/I2/qiGwy665+bGRticCk4cIaFiqA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XfCzqBXkcroyrsfTAamXEAJwHBTd7O7kb1HKpumDdayhpH7mUyNVN3XaIM/EoUkrw
	 0WNbXfGNfj0br7vZpaDCPi6fC8vM20M0GYoCoIH2dIR92oZ7BKzzaqBlhpgMAMYaVn
	 IsB0pTmFNGLu7oDKAkoxpthIqhTOpN2ARxVvwmGZuab7DkHqdMTEpVjrH+CxNpnFxw
	 eDPwRnKkJX3q0m+Xh23k6bBk9C9xZz7ga+1CbklM8j5wvM/zCe4nEXLVnNr5L/o+5o
	 VLE/DSUkngRFfzm2X0ZFWdJxhsHyrFC0K0Q9yMPFuWjshl23oew58Hjd+FrFXH5xzt
	 CVI00DT8VS6zQ==
Message-ID: <7b9129ff-cadd-4399-a3f3-031da4529599@kernel.org>
Date: Thu, 10 Dec 2026 09:53:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
To: Zi Yan <ziy@nvidia.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, stable@vger.kernel.org
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
 <B7B70271-A517-4096-BDCD-285D8FA79989@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <B7B70271-A517-4096-BDCD-285D8FA79989@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9yq75fgdh1mzg9scj3drah3qfurikj71
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8D402A000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796892842-311597
X-HE-Meta: U2FsdGVkX191a9aisKJbc4CpJsAiylq2bLj8bUc/nOU19PhtdUNgBrNUzLgLe+Vtzrjb51gJbHSRNeuIFU7R3A0cXvHyIlgvsLrv/sGe7cT1US0wR22hUPYUAZHG4fc+pO0xq9nsYYheFvtD6yhK6uM2iZTw0JTVgUGVhx8Oky1NDOAu4Y/2V+tpa4b2o6nXU+wRc6zWORvFhccQBjA7q9hN5Ow8FzHte7d8dMRUPpyiIs2WAqbc9u5Vwpj285K0LO8h+BUjE1yYkuA2BUHpLYVogf1uw/RT+Tnfih0kM6ZsMZPEeKSfXb3McqHs5W5zyWOK1WIWKoHTACuZRoTeMDF9kwKPCBSFE2nMaECbgX8o0E1mxFWr+vE+s+o2ct6LGi700rKTLz7NZl3o0V6pE6vue46BhJh+aU4jW7dARA6bCI1E1IoDn+8xgpaR3IElSUUwVMO+VBZRihjYoktHI3GxbOen+wDHldt9P8FLlxdBbhxZ+NRK/xgpXunl16hagME0gQFc5RbzFiywI0CmHlpfxNjdBOx+7YDhnGxgK1y0ZaNU7Yp5cCCQsGd55BZhNRZ54ktwqIcBsRy1ZzHn50eZ0yG/6gOWZa6v7I+brhjlLadxB7EorT0ybtU23a4rBs58cg/EPXbJ5dDnevwxm7U/6cSa0dCxoKr38MG+VEKd+P8X3FZdbg3XSxfOFKoJ/rsTkTo/x1kWUGH4sBviWwhEibqoN15edV3Z/0ZQNhcwqNTtLDdOzld9VPBruDlj5sAC1lSQzRl1f850dX0DIFayvQ3IjHH4FvNzHo+xGNCkpG8/O5gB78qQBKN6qub+fCgtUCvci50abPjKXleN969Dx4s6XaywvRBHB7AZPuUyWqB9X6V31loee9kM7WhfvrTgEifYUZYdaGwKdQN18M28kgILvQWolmQDRkVe4uqlmjT1BB9bsQsaEnv/XXTc9BE/ZK3fFKCvQIuW7XB
 hlDMpJWK
 fANaf/CMq2aYSfax2HOShoLJz/o+wAF3mSKb23Gv6COM5xN3PDpKX2p89zZVK0LkqlstFcdMJvDPCYwyJycoYi+IKcUPScvaX01iW0xMsTgpmteFq1Tq2fLTcvlW2asU+mOL1pdVOiQRpEUh1PqD72VWJip27PDoGjPmMviH+obS0sHY+gXcSQaITRbAHB41wk85umhdHvV9nE2DSgGS2w8otonDdzoQiY0MGaKVK+b6qFo0dr+D+VYY3fiWN1hJas6fYgz20rzrcd95KaPf4s4XS4PFe2bSVOrOZ8A8XfwtGKoeF7rToDwjtAFLmSvT/CnGriI6bw+ov4u22Qqo8YPsz2udtX4dJxCacUmwJRfabq9qCyWf3jGLDsaFNO/UlHLHuzV03B7iLgPsuM5ovPGT+D19C8x+EI+Vndh7MLQfZpXQns24RiopKJq37EmMqZniuGUjgOmuMTxRuNQnsapverUl5TYjP8UfJ3+25JFKYnQ2BBqvQr6Iak6yaegA1Jvk2+2ffXw+BKaNm45EqcEBvfjP1raQtr7UU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 22:16, Zi Yan wrote:
> On 9 Dec 2026, at 15:20, David Hildenbrand (Arm) wrote:
> 
>> When we hand out a refcounted page from the page allocator, we can get
>> speculative references as soon as we set the refcount to 1
>> ("unfrozen").
>>
>> Users like GUP-fast expect the page to be fully initialized at that
>> point. For example, they assume that a compound page is fully
>> set up (especially _pincount initialized and can be modified).
>>
>> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
>> on weakly-ordered architectures, we can get a speculative reference on
>> a page before initialization finished; for example, GUP-fast can then
>> corrupt the _pincount, or leak references on large folios.
> 
> Good to know this. After discussing with LLMs, I will add one more
> preparation patch to my PG_folio series to change folio allocation code
> to allocate a frozen page, page_rmappable_folio(), then unfreeze the
> folio to make the folio public. Otherwise, PG_folio, set in
> page_rmappable_folio(), will change a refcounted page to a refcounted folio.
> That is probably also good for moving folio field initialization from
> prep_compound_page() to page_rmappable_folio() in the future.

Yes, I think so.

-- 
Cheers,

David


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E82D606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cR+YYcq9
Received: by kanga.kvack.org (Postfix)
	id 804176B05CC; Tue,  1 Dec 2026 10:34:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78E206B05CE; Tue,  1 Dec 2026 10:34:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 655F96B05D5; Tue,  1 Dec 2026 10:34:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 33B816B05CC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:34:31 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C49ACA0C4F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:34:30 +0000 (UTC)
X-FDA: 85495811100.21.C6814BF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id E72C84000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:34:28 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cR+YYcq9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796139269;
	b=Yy30bSWmGPuhNGT0p2BGKgiZtmU4vV/gupE7pHHNGDAPiMLIHlcxUYvUCQB2Rts5UfFwNi
	DkFBFtY6VzFeO+1EFFuSr2bqlK9Bug4PE6ieEJuJtFzYcDNV1vj19Y3akjkb7z+nX9MCLl
	Zu975d13nfSIdUXH9ZRxMTmR9jTVpsc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796139269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BPkxWiqYQscFRdxyjhieJY0b2AeXiJgieCNUPhFLhmE=;
	b=aidWisVLx/fwWh8+9skjUy5BQ7RYEUr0U59eDlCaAGCW3sSCxyF9dEc61sQsu2fyEWtdmY
	VMjXP2WOE5/kSJ9NIu+jdLU49cHoI/52z+VCGukRcjURbOZDH4vNzjkCOZoMkIUBHzPfzo
	p6SVtpDbvwG17VtbY5Hc4PN7Aneeamw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cR+YYcq9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F653441E8;
	Tue,  1 Dec 2026 15:34:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 152201F00A2E;
	Tue,  1 Dec 2026 15:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139267;
	bh=BPkxWiqYQscFRdxyjhieJY0b2AeXiJgieCNUPhFLhmE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cR+YYcq9wYgTXj3va8E73eRUaMZxK+TjAdsvXbpFtVT1vXufv5eL2PndO+pQ0y93+
	 T7BtIHKvipeoDTILiTX9rW1uDzbXBMmVjxvbR8VtaX2sESXCJwmMQ5mnOnv5LGXiBa
	 V491Jq1ETsc/W/hSZPmt5oimCta6Nuw34aoMMaoDwiqIvH39ebC/fNJ3aXZHcAvWD8
	 Jms+6WPn4psZidZp87A2IMhgRI29MIpGcQOVvxQIusq43S4xhKrSgVZJR06DyHiqFN
	 JzI7b8tc7iwBNfJbAkftPc90/ABU2mlvVYKpmlhq8IOMtBb3X7MCPeXQXcLGY0OWcd
	 LRwWKzGFo5V9Q==
Message-ID: <b5ad4e22-a526-4013-a0f9-0e3c77725986@kernel.org>
Date: Tue, 1 Dec 2026 16:34:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] RFC: mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
To: Zhang Peng <zippermonkey@icloud.com>
Cc: Kairui Song <ryncsn@gmail.com>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>,
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>,
 Mel Gorman <mgorman@suse.de>, Sasha Levin <sasha.levin@oracle.com>,
 Rik van Riel <riel@redhat.com>, Ingo Molnar <mingo@kernel.org>,
 Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrea Arcangeli <aarcange@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org>
 <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
 <CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com>
 <a4e42a3c-de26-40f1-8899-ae3f551ee3de@kernel.org>
 <awwcTWEJ1-XHj4mP@lima-kernel-dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <awwcTWEJ1-XHj4mP@lima-kernel-dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 4px1i4hipbah4kyudozpp43n4gqdy4g6
X-Rspamd-Queue-Id: E72C84000B
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796139268-480725
X-HE-Meta: U2FsdGVkX19OVHbG2AOPHq7e1o4ZmKhofGwbFiEYu/P/g8tqFs5BqncSlFQQYC2rd9fA6CilZ6OzcAU0QXZgoymRM/LznLBfiJITnjHWn+DhhLu25xMGrltcCXsFGmeIdHDUV871jdhUeFQZXSxUBhWCF5E00wO2OfDl8+PqddJtk+Cl/GO7hAR/sxd2c2n7rtPxp7xgff0K52HDDoZOXHpoatPfaq7aUlw6h5/Y7srG+XGPdMbIIgp4HbtUaUEXaBZDQpGV91g1wK3KbQcsIXaof9m3Izzrb/h8OVd1FIR2RHgRT7/RNR5v/7aDnLeXuHEid3rr1shF0y0I0R6VJfRqLjfPj0c34DjosTHc9ymO988YrGUeMj0pbZZGJf2vXkFoD9jn8J8UDneK96//Ov2nICB6t22aS3HH9TCdmMRz7G73QF1AcAIWHVlXaJb1lbuNY7m2SdM9aZdy4o+Dv7XN1zjrKHgPPJBtv/6wteDWbaKJOhffat+eRTc/ok2KnodsJmGaGMpqRzwFqdEZ6LpHi9h3+dCCWde64U894myY4hZUBfRMEtwEF5dvt6scEwh6Wi8ou0N69SA2FP6GtzsOuXBMeziYsenLOm/+IwPHyr2nFi2Z8XFaTAcKT4/7npjll0MZ3IpqRdim2zFojKvLd6R8pecCQXGXtkhDohwsVv6ECi1WxBsIoP3Dso28yjaOyNKFFO37cGPIcPoqtA+G6juY8B3sqjdZGN1Yu3o4JWc/eDQuwRNfcaMgjQb/56I7jduJ7MExhSLtcMxoSvAUP0GyFpnF3E+IzqzWEyFS1bURb/5+pUQF498aYzfc93U+TUjFkZHee4G9ClWykEoHBc50gWDpS4UjksbQ9jfhoI5OsciKR5VAUViAUnp7nBUZuO1VY8sb9oAinTBkbcXa9J3VMqqqzLD/lZhe5rJTrlZCAsdgpbU2AYnZxssWdoRW/leRlCGJtr0xtd8
 OkevWSNh
 D6dBikKvbbASXJsaxK+aDaW0ZBummyZIu90DLmmziHZ94FVdbfnE7UZZZeX7UYXM9/mEs+zHag5kehvB81EQZEuZjLNk58w42YBD9lg59fMNKqnAvyDW8lhLHJlQ9yOEp2fjwa9YJ/gZLlHdzEArBlP92CneXz6HG5xSOcREk1QR27mUof1QMNB2Uk4617Zhfnda72satpRf014uwOfEgpIO8TgaZqVVVkmOBzAKfQFu8pniB1J+mZZ7n9XSSw8afdKy06KY7Nta7O90AfS5XpshO/Xw0uvCN1sXcI6V+fBKzgRFB4czGvfVfmP8f8EXM7pHA+kYZIfRYfh8ynK/ZZisbv/bnekrnwGr3Suzazp7ZyLy8qYGsMA7ZU2tTdHzlH4b1L7ck2mMih7dSGnXIxd4bpn0JwoTTDtAD4I9Xrm/ekXdGt+oluImqw8CDb6F3ssgJ/z+l3TuJ/SPegnfyha4Ok6dNqEXL1ys0hcKc9FIJyIZUhfNqOdHayr2QsF9dDavEViOa+WM8aWiYmCBGvoQx2Yadci+zF6Sgw+q+nXZgShqONy69/m8qrB55DRdd6Wd2QzTgmBRbOew=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 13:44, Zhang Peng wrote:
> On Sun, Nov 29, 2026 at 12:30:19PM +0100, David Hildenbrand (Arm) wrote:
>> Yes, please do cleanups on top once we have it fixed. This all needs to be
>> separately cleanly into stages.
> 
> Thanks for working on this, David! I agree with getting the correctness issues
> fixed first.
> 
> I'll rebase my previous cleanup patches on top of your series to separate the
> reclaim stages more cleanly and reuse the folio checks where possible.
> 
> I'll also look into avoiding unnecessary folio unlock/relock operations and
> evaluate the performance impact of keeping folios locked across the batch.
> 
> Hopefully, this will also make it easier to unify batching in the reclaim path
> later.

Appreciated! I'll send out a new version soon. Thanks for cleaning up my mess
afterwards :D

-- 
Cheers,

David


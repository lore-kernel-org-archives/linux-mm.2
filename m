Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2354606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZXFDc7t
Received: by kanga.kvack.org (Postfix)
	id 118936B05B5; Tue, 15 Dec 2026 16:15:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C9016B05B6; Tue, 15 Dec 2026 16:15:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED55A6B05B7; Tue, 15 Dec 2026 16:15:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7FEB16B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:15:40 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0A1201C4997
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:15:40 +0000 (UTC)
X-FDA: 85547474040.26.2C0D5B1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5177F140016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:15:38 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FZXFDc7t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797369338;
	b=UIdosq99EFT3KYK1u3ByaR/UetMr2+hLxj6Hi8JaKHlNw2/MjXkBl3N/ebG1S9kmVV2HzV
	dgDhPLqa1I6L7SL6p1LxORJ63794r+dlMFwgkkUZ/yGhUAl7sPy9KPtO3btgf3pEKUzHTY
	Cm7jdj7o6Ve35ogdYS9Y28QhncB5Rq0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797369338;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VseUlVlNy/U2bi2VT1BmI0middtAinYDTLHCTh7+zb0=;
	b=r5M0zeC2YOpAYKXZdkUjCyA5ZHgNFT0FsH30ler0OM8WSSmCMHvbbwrK03ZpB/M7S8ircF
	qr01M9rKVVDz9FoAb8QYzVF+ILmFtAzn3McEKKPmP1QqZKMzrO1lakQ3aLbYPyiU9sX+4t
	tOvMwSf2RHciYhfQlpNlSJ2hmVJwLr0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FZXFDc7t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C90696116A;
	Tue, 15 Dec 2026 21:15:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCEC1F00936;
	Tue, 15 Dec 2026 21:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369337;
	bh=VseUlVlNy/U2bi2VT1BmI0middtAinYDTLHCTh7+zb0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FZXFDc7tGxSRWBC5Af1Bw05AnHnxt8++wLGFXVJyj5dKbV7PY9OgA193yxZwyrV7N
	 M5xJvXtmDKGT1qS+kowjgsNMNwMbg/Cx11wPHRL/2a0oO7UKAThBleuRin8zSe75DM
	 6trn4Jt13hgx+ZetvsVBNkI+b10pecxLjuGcTg93KNvgSVVhHMSZ3APaarl7CRyzMC
	 D399SKQFvPuUDIeopEQXCSbIl4qi2TGDiyc9VfaMTc0Q8OQ2bV6C1BR4O2TelkjNq/
	 +C8OBQDtho5tfG6fD02tyR0BCTXDVR/8CrlHDn1ODZfnMBH43BnlCg+/wENqsgUl2d
	 c5Mfg8g12ePbg==
Message-ID: <6db35bca-ee4a-442a-8870-f25066391f93@kernel.org>
Date: Tue, 15 Dec 2026 22:15:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-kernel@vger.kernel.org
References: <20261215141331.35341-1-mason@kernel.org>
 <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
 <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
 <CAHk-=wh-x8mdmPvVapzN5ksDy8kNryv2pa_4FvBZ60LpwNBPow@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAHk-=wh-x8mdmPvVapzN5ksDy8kNryv2pa_4FvBZ60LpwNBPow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 69i4kkearf6qx3qonqg6ahfrswtdqbnw
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5177F140016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797369338-703934
X-HE-Meta: U2FsdGVkX19bBTua+YgGHkPQ6hYvOXbW2zJ1S+Cs1h0f7O4vtPkqPxciGlOnVMqKb1981VQ6BzyUAPdwcgkY/jIC3cE96TQqfAgl58/N6ZZwkvHTibB6TnZEMseWeiTSgL5RE2Ax6YHazLZ702YzwvGqSBh5dwUtnS33s0+V82aWeH5OTmSt4X1xvBl+yVGNnoppBxaXoGWvh+Rg75DynOvOiOm8ZbSQfkaU4AbOO+NOjatezqCj2rTP0dbQ8koiqidvbJaQVaB+UVRHJ39jb07QmnCSVuPupNOBJolOrQpJNluFQ40TIQdE+2KKlidLOwPwu4am9Hjq+2g5UmLN+FXCOdx+TGYk/xJs5MZ21wEtORkuXgvQIaYha/yq+DVWXrGUuAWU0JY5CtUrD6M48BKNOJuscWpzXu5Tj9pmpI6iW0k/SOKS/CTSP8I0FKdNEstgz4NRjUxnhTX5WPe6VtWs55zTGQ0Z6+k70LMJc/OLG4xhlGCOBRqqkrZSmWLTQFNcc6tDVzu9qPkQA0xO6ZkH9m/IPKcEQDVOYPLc1iKRwbfNXeg9ynFIycjqzlfVDXCNdN5SQyLu7hIJRc+HJ2XtkLnPLfSpxHt8SrhBEnPf/IBQtvRs3A6YVvipoUp2OHcTNcFgWAsMLN4DIjAv8kX/Whu/O5aBujxdU0AnE/kC7G2bMTk0bnqCtLWCFLnlPnK2SQIViLRhjZSeJNZpdk1sV+fQ3pP/gMi4cd2WFvLXLjxiDZ5tUly6LUtxnrqIixXjQcG0Pou458bG5l0PyCR+Xk8zz8+WIKaNSGRXkq+uvrb+Y0PVCH+0yMj1d4enIw7rnc2rmhg0zGk9UgG3PwxlewTtvEbi+5mYljMy4kerITv5VsES0nkSOTvtSKDI85H6QK32q/txVn+Q57H8hedE6wtNga5TdeLE3xgVsbeHMcSlSK9RRR2wHqsHxUPdm8jw4/eCc+lNzVhoCmr
 94BKlt5u
 CcXIMT4IbsSG+qpBtf/JPLQc7VO4v2jQay8GwBejSTWXiFPykD5ezABhcVA6mA5ql5ttxrUOFT2omcdA45fPNPUTAb0Eo1YgEpcThRP1B3+0+7R2LLIKKSjyDtS7jr8od21Qrz02ukvJ0Ca32Q7Q0ku7HazC1LrT2s1RweXcU1lGoqDaarZS/g2cmMklvOFMG1S6V/5/LDoBMOzAhc+80gq4Uu5umusSDFjH1Rs9LJK0pO/dpj77kaYsdMcBWb5uVDDZ4uqpf7LsrRW6iYQVgFRdpeHeKcbXwP/gsI9Ul33WZsxWddv/lwBXYOntrJhCgmmP1/WhsGctzjsagQ31/eVwuc+YJ8gzKHYApPTKIe18hFFLK93vGZwlIC65Sfya7+NHMBEuhcuzdMCFvEi1N/VELTGFaXBs6C4ilmWW55WVIkaM4mxSTCyM9jmZvvEfQd3d9wAHp/t1zN/A4BcflrCOuRVhpkkd2hFm81hcRrkEvdH7Q0emI75OQyFi8y6RbVjNpMOL18xpqNz4oTpXM5w32v+dEpTqTF6iKrz1EYOKEUiBViHgBGvrXogD3MXeN8f5wPBIsm3eqmGWI+nmWmzbvBomzr8xly+b9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 22:04, Linus Torvalds wrote:
> On Tue, 15 Dec 2026 at 12:34, David Hildenbrand (Arm) <david@kernel.org> wrote:
>>
>> I tend to prefer my simpler fix (don't split something that is getting freed
>> already, doesn't make any sense to split in that case):
>>
>> https://lore.kernel.org/r/77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org
> 
> Well, that certainly looks smaller and simpler.
> 
>> As an alternative, the reworked original fix by Zi:
>>
>> https://lore.kernel.org/r/DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com
> 
> Well, I like your simpler one, but have no huge preferences. Please do
> send it over...

Ack, I'll send it out later and hope that you can just pick it directly :)

(id you want a last minute PR, please shout)

-- 
Cheers,

David


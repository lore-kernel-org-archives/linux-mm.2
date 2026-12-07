Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42E49606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvhAtWeW
Received: by kanga.kvack.org (Postfix)
	id E79E66B05B0; Mon,  7 Dec 2026 04:23:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E51F86B05B2; Mon,  7 Dec 2026 04:23:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3FDE6B05B5; Mon,  7 Dec 2026 04:23:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA5A16B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:23:51 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 401B7A862A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:23:51 +0000 (UTC)
X-FDA: 85516649862.27.DAA8881
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6CE67A000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:23:49 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BvhAtWeW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796635429;
	b=fsg1ok4ScyKRC3yiWXZeHPqN98azpebem9jOMhlV5/QWJf8F/iyVY6wO/Ah0OIFo8owZIJ
	CunZLHTzssOwHHafockR2/Me2dwkfom7f7nW74Uz6/n/mshXje6NsnYY8Po6ZkwQ6uK5e6
	Mc83q8QyciG6uQV1+yCMT37yMgLs0DI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796635429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uDJJgN6aghmWLQkVfIdTKP4BFdhfvEo5ZZCCJYE2wJI=;
	b=kU8ceYE/hj/y7AjnXdADmz1CmqPNDxCOFtOa7AIuQFfFOPCsuJLp1/e1mITc1oaWA/8PoD
	Atk6XktRa3NBO3hQsCvlITuT9Z1ptZkQfZ+OtNmDgJ4SPrCdR6FZ0mxu9bRM5geNG5xQ4X
	BY6YTyrkJk4iv3+FoSOZiZn6HPCuHzk=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BvhAtWeW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A385040130;
	Mon,  7 Dec 2026 09:23:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67A621F00A07;
	Mon,  7 Dec 2026 09:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635428;
	bh=uDJJgN6aghmWLQkVfIdTKP4BFdhfvEo5ZZCCJYE2wJI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BvhAtWeWlEUF3alOm9K5t4fHW09ORWFnW83f6Y8bFEIvVCIeYT/Hcm+qxi4+HPW5c
	 sZQsCx/pVfv+/TB1Cyz7mnXIcKm9qSs/TR07rvx740dSFBNze7T55eVe305KpFqbyX
	 Qi//zTqpsdL96FeSeH0360KjFwYT5sBxTN4KumqIcgU1DRHdolmFy2V7qQb4uTtRXJ
	 Q7x9wV6Aho4CeQ6WbsUA0YgurWDn2xm1bsgVz08yT3GUENjO+quDNVG5q70SlpOlgy
	 VHcZRD+uZ39UhQDKU8BBrmnT1D+uAKEAanlVmSTyh7Dm1vvEFSWw926ovddYydrfBt
	 UCY6Jjd5dzy0w==
Message-ID: <2feb1e8b-792c-4696-9321-b4b1ec9ebf0a@kernel.org>
Date: Mon, 7 Dec 2026 10:23:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
To: "Nabil S. Alramli" <dev@nalramli.com>, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 kees@kernel.org, akpm@linux-foundation.org, acme@kernel.org,
 namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org, shuah@kernel.org,
 oleg@redhat.com, elver@google.com, brauner@kernel.org, tglx@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207025825.1253994-1-dev@nalramli.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261207025825.1253994-1-dev@nalramli.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ensconz1qo8eabhc3xrjcja7nzsakdjx
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6CE67A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796635429-159611
X-HE-Meta: U2FsdGVkX19TBu9o0E8/qM6LfPd6/4zbsOYo/5qGi7mYc3Rn+REsZwaPoiGlm5Z0ej0Xb1uSRTOMBNNw5Wn2UWtfPpQGJQyUset1OMWrm4bSvoEEkJWOIRDaQmd9NADgVA4/BR/ugooRcebRVYahOiKtiviZDw/qmPR/gc4RILK0/bmAxRI2mkaKVcAi8vMSsUeKaY2Xj095FDosimugP1EWnnnEijaWLnplZnR9a1uZiQRdLP/kEUyfEDj2I14OLc3st7edeQNeMd5VINFsh4NMCd5g0bnHlfHG1MGDFgkzm/UO1we9L3p8iwIRH4nYWiAU2aUIoIE/kHCEircTHJ8PJo8miOwsuZ12oofsSJoKvYrFg871jHgStRxQQO4EMc3E0TJGfeOxUuoDLfNbML/1aAAFGHuBGaCyg+UlpNVn75OCaxy6+gxtUesFjVUr+ZAPBgmXqWfFkt56YsC0Px5ztBeI6fQljHII9S63ZCP/yPFvOcRIkmLbg/FguGPRtsyxV0upmnMnjQOnQYUYzd5u3ZHuGS1NvwwKdaBH9F7V3szhCIsaxbVcPhE50ZoqyTNGM1R5CNWTJj+CiSZBQ6Hop6a/whiWFBu0XMGGqyr9b6hMpDL8rFbvBoKC3IRozX329pQWn75iSzi+R66RyoufG7XjRbA8znNFAuWeH+WgMF/l77Mybj1rJgLMNjpXXYkryYlsuTjZOCvIYAlu97KgdsYf/Ro9gjzfD/NINErLLFtKiYDcatTmuGQOBUon38v42qwYVuUgB+/F2Ddj1L9X9Bru1JQwSU8xWSwMIVNK/ula5IzvwJVGybKldTOOI/56n16AmfKJiOvvM68/AljY8l6i1DI9FKH5o+E2s3tFNvI08bN61feiHP5rKbZv7RSDl4lbW15s+PqX5JdpJ3fXlwPxEQqaM8bSTWe/F6cn7HkUtc1n0ftFe1g5WKZaEYiGpOj7hsuzKmaUoYT
 Z2EDn5kU
 bkoXWB4o8ZHgjKaCitXqvJ1D+2A5SDZQoLy4enCSzLmIEHc5lQaYXhyCf73D75Z1m0tf65GSpdb+wRvE8bKkc20AprbR75ARR7e/wB0Aj+ivyHeWBV/lulKx77XuABzgJfbqjtuHq/gMo7jSpkgIZ2bKVb4eX2qdalei3foqC7tOBZbPlV5Czf37tm2Fnnou2PvP+89QrJhuQ4esc9zLUvZ9tgQfmbgtv8yFZqcPFuCiN76qj7mfOjuXQJbYX3xhfGTxc7eCWvX9/TcX4Ltwg5bNlEeDoRy7ljUalNz47B85sfWxTMjs29CPH7ytBCwWJ2GL7Puduh0j4SmldMK9DfDlan1cqHvmHNdr8Sf2MLadqhlnNsLCF3UkvvythdgONdNslhYov8E4+ixR7ea47QI/c4CoSxbp7bRrgum7xYQbE0U+Mr9bXc97KfJTclSVrXh1SM+kn2l8uyb7vLkVoLr/03sJmpuN1r3rKItE49MFqynFkUPv15nQnKZSkMfv79UfcXb/Sk0Cg3y2yigU6vtE+H8VSA5l/A48Od8nkQ89giapZ2Xbam8GSSHXUVqrLbO2LuPC/lKQBWJVXx7WDiB4th3mkillUkjfijSja1MCocieNEY/XWJko292pEYvloVgd0TG5Q2wotlA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 03:58, Nabil S. Alramli wrote:
> Hello mm / fs / fadvise experts,
> 

Hi,

> This is a request for comment on a patch that adds two new advices for
> fadvise to allow a userspace application to pin certain pages in the cache.

Isn't this something that cache_ext would solve?

https://lpc.events/event/19/contributions/2165/

-- 
Cheers,

David


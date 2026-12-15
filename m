Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83CB0606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+mWjDi6
Received: by kanga.kvack.org (Postfix)
	id 9CDE96B05B7; Tue, 15 Dec 2026 16:17:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97EE26B05B8; Tue, 15 Dec 2026 16:17:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 846A66B05B9; Tue, 15 Dec 2026 16:17:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1EDBB6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:17:38 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B44ACA8494
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:17:37 +0000 (UTC)
X-FDA: 85547478954.28.B7E6953
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id B63304000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:17:35 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c+mWjDi6;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797369455;
	b=YIFmdpn2YDI0twBwQE3AWeB1r3gSLKanwggxEx8TlPoj5WnggO7LnGcwhp07x5QxpreEaP
	9IgYcCJjvgMNIUD07SlOlys5Q7hDtswwKB/AP/m0VCmDFMs8q1sl95xl6H3Ti4JsU2v8yB
	gWrwXXCNYdIZZs27TSWAe2PyGV1X0NI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797369455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eN3a9LGTjGS4z1zpvxj22o+dXqunicbBA1DKAwH8Tzc=;
	b=0GzAf9j8s9xLHrxBCLw9hBh807YUnm5ka8jldaAc4NckAr5qH5CwUw3l9aXRMQjZ++Qp2d
	pTWiw3EcnL+6vrhLZppDlX21Dt4dI3RgpdJQS9PWtGKGUIhGE6BXEd2HCkKIZvtQla1YiE
	9W1aFrHSLLzNlXz6XtQP56IC7MfPs+8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c+mWjDi6;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 41F1A6140F;
	Tue, 15 Dec 2026 21:17:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C40B1F00936;
	Tue, 15 Dec 2026 21:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369455;
	bh=eN3a9LGTjGS4z1zpvxj22o+dXqunicbBA1DKAwH8Tzc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=c+mWjDi6wkMve9PfpA9lxdRyfIjBAnuztEfbWgehRxYJtKx4rdgSbZzKROEG/BMN4
	 rOJGie5jgVDdnd5bfPLUnnrBsYcthSqZlGZVxmsXPkpJp4cUSLJuFbAN3H0CmCCF2B
	 PGjqaqnzMVp0WYDVaebvKZ7tESZDV0P/V+tEvZ9k229oAZwFPp9KKygxPITOlqI9Ga
	 PQAI/TLs1+ysEvcuxUURB9HzS+p8QVBZsmdDc0NwM4cEmN241oFGIRRokmmN7Jvet/
	 2vUHXj1RhvLL9bQDzMD7Dd6fW8xgaAze2A1OX9rirTubgDaw5+/0s+8Sb80VpJn7As
	 FaDRvHCiNT2pQ==
Message-ID: <cce145ab-a2e7-498a-90cf-a79d4dbb28e8@kernel.org>
Date: Tue, 15 Dec 2026 22:17:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: Zi Yan <ziy@nvidia.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Chris Mason <mason@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Kairui Song <kasong@tencent.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-kernel@vger.kernel.org
References: <20261215141331.35341-1-mason@kernel.org>
 <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
 <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
 <DA1A5DD9-00D8-4A7B-A6FF-928E77E12B0D@nvidia.com>
 <e0db93c3-9b96-49d0-bd82-f25af90c9066@kernel.org>
 <081E2BD1-81A2-4A66-86D9-6B6A4BAD683D@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <081E2BD1-81A2-4A66-86D9-6B6A4BAD683D@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B63304000B
X-Rspam-User:
X-Stat-Signature: t9aohi4gc7gi6qth4837jjp15m1fscc8
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797369455-357920
X-HE-Meta: U2FsdGVkX19QL/hZxdQxnn36lxcQTlEMrSmLpxBzf+PiksGm8pTvdodbis+0JHeih4DWe5iBoZyrfuShtoqQ4Axj7rOw6R6ktnJFJj86057p2s+suNE8WkkksIW8wJomSLRcvWtBliEDjzpmOT1WsoefmxmunXk4R7zrE+anV8sy5m+Q7kZKepiOBQqj6NDmm5XTrW1vd6dbM3X5piVXBZo5szyYCTwLcytlEGWUQKJU/+SuQHUscBqW+0Z890Z9IjQMP9cW4SWYH5qSJfER4if1PAehjLgIMtH+jr2DVGK1/VK7Wg+1A70jpfpzzMd/r84a7J9uughm3sHsjVAzWURJoVH4JTEWCSaAVzZ4A/q1avU7PNGvhfpSnTPGhFQh3bDGHIckPF7ySv/FiVjoDWCMpezbE9d0f6RID0Z+jl9I6+4PkEik7haj5Q5O1Tfzp+v/Szo79FkXbLNZ7T9WwEKOakrpk5TLWu7+n274s+F+HqY9r1nUuHe4YEo6yDgJELc8m6rTmGrsg7LW3HoQ3/QGt6UPhcs19gZEeYAglrgLq8smSbIwuzfBAQOo+WIeIozDEOCnSuA6aV2eWvVuSUUjOhszXJiraq3ZfanCXF1CYpkBMK2Ka1iflitEa8d5honOBF6jCze/9V5T3CSRzMdQkHZi3Zwn14BUvm7Oo7ybg3Yyh8L1viXybarGoSgdB2ZUPfLdXmA2NCo/6s8JZ31BNBM88uyvaWzyZXipE6fhyyO1lBV7clM1AFgh1GVx0EfhnWMtwjpdWarwXguNAh1xSo90XDTDqJQh5aAi377iYd6Fo9awP6x5oUTwwLKoWUrRBvw7eOUjatWVs6hDlAdUmkeoHngHYfnC5Ps6ctP/A4Jv7PyiFY1d9Nrh71P+GgKJ1oZCcN+b1nPmSNrh/PFCw0AOqMzYVXgV8xmNQUGGFYtMicJdGGQsw/7/xyVbpwlUZ5pUDz840/ShGQr
 SiJzQ1qK
 97xqokiutsDWu/q3HpAZlAvCf5hAaIU9CWJOZBlSUeB85+0CR1oWzaM0caYNAci3tW6Nhtbiz98hTGwDm08pFrE42yCu9fyvBwmuJG7OE5xWMOzu75sGqzJD4QEC2GouNEIzTWJ5zxpU2Jb+KHggAA46fE0LAU+17/QwuU7XzNlt1s3IyNRFEm04+FbmEBjskgCMDMPxNipU1TNmCFKtRPBeZa5KPuYmeIuGP5+kyTiAmWFokYebLFXclngEdjnKkpYJ9i4g53BQ1AqhwuwyIpmkCIVcHOvdL2E9CbyCjUuMbN/pczZ+KGQwtsdyWzNn0eMjCxs/m1lrYYNpvs0P/8DY1O/RplIomvX9lWcfalMpETcoZUvw9fFPteT4lfXvzNOHLw3DTekELzeHLE0tVkD4H7J9mmkvpBXEh1HDACgi8Uthy4ifU9i8TgHtycA/z/ixFD1LHJsAXKpw8xwTpjSueMqIxVPFXKCPqoO/yaLe+1sIMakKWl9NmsWu0xVau5lgGgmsWR0XnLAyn3Jb/qjZu9U1MlsTU+oJrAMD4xP/s1TZkQtv2185R0yBp69nBQ7s+F9IgUWhrj9I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 22:13, Zi Yan wrote:
> On 15 Dec 2026, at 16:12, David Hildenbrand (Arm) wrote:
> 
>> On 12/15/26 22:06, Zi Yan wrote:
>>>
>>>
>>>
>>> Right. The only caveat is that migration code can still leave a weird
>>> folio with refcount == 1 not on LRU without PG_active/PG_unevictable
>>> for speculative getters.
>>
>> That's a different, older issue, no? And the impact is very limited.
>>
>> I'd much rather fix the oops as simple as possible in 7.4 and then do what you
>> have below separately on top to handle the older issue.
>>
>> Or am I missing something?
> 
> You are right. Let’s use your simple fix. Thanks.

Thanks Zi (and thanks Chris for the quick test).

-- 
Cheers,

David


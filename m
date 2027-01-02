Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CDE2606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 12:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TC5Lq26l
Received: by kanga.kvack.org (Postfix)
	id 775AC6B05B3; Sat,  2 Jan 2027 07:40:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74B4B6B05B4; Sat,  2 Jan 2027 07:40:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 661F56B05B5; Sat,  2 Jan 2027 07:40:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 063656B05B3
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:40:59 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E33BAC0579
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:40:56 +0000 (UTC)
X-FDA: 85611495312.05.741B253
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 32692140008
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:40:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TC5Lq26l;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798893655;
	b=qD33hYOiATAgUZsbXbBD1chjPtODrrTiimsn0lgHWIBO2w7FeUm9ThXHZWWgOnB1suK3KX
	VutnXR6A4fTxZX2W2s73lPmhR5YnqMLjYdtm4TpemIyvatY1dhzcUyVJVWniY4nVC05FQT
	PEGAMeUX8YbxyzX25NMv6jMFs0KGJkk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798893655;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fGOjP7xEHMKbn6aCdKYGjbQozb/Mos5Q4CLZDObbQfw=;
	b=4ZvQ9rnJMlRWYrXROr3tpMxxWJJV7ZjhisXTpPB3WbvlFBhDlMS++SdnE4GOUaSvDrJpNJ
	S7GsMe6gzONnLTHwAeaN26MHvfs6US5SEdz9yHB+bqeLU7HJUe/Jf/fnZ3z3D4K350SV96
	17QU8/4Zw1esBqfJlrO8bv5lJDavEnM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TC5Lq26l;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 652AB60E4D;
	Sat,  2 Jan 2027 12:40:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9EDA1F000C4;
	Sat,  2 Jan 2027 12:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798893654;
	bh=fGOjP7xEHMKbn6aCdKYGjbQozb/Mos5Q4CLZDObbQfw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TC5Lq26l2KTyw0HTE5FX+oMLbuDo2j1aHVbTE8QFeog2Hg1W53NuETj3ZGHX/SBu0
	 q6c7hC8op3AgAKlnuahyn01MerYGnlOh6CzL5t+JatzpHeUYuDo6M8UqLw8PvHA7qv
	 z7TfgmhaQ2ZPjPbCEYkGLNBLWsws/iJbi4vrth5tKHur8paRYLCiML0xuq9X50hVEO
	 GwOpeBpJgEE1dxkgQtM7ZVieazxEV00efsldk3mxZl/k0kNld+VpoA4dP2I99fc2KO
	 mbKevx0f+eQloddO5sZQu30DDGGPZbNLO4N/LHhGQ5GfV0ts1g1iLUnwAPcqcXDwJO
	 Mp6DjK+N+eRBw==
Message-ID: <67fde8c2-2c68-43fd-9136-92d1857459ee@kernel.org>
Date: Sat, 2 Jan 2027 13:40:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] EDITME: cover title for cat5-gup-longterm-L1
To: still_@mailum.com, John Hubbard <jhubbard@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org
References: <20270102-cat5-gup-longterm-l1-v2-0-6ad494545f7c@mailum.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20270102-cat5-gup-longterm-l1-v2-0-6ad494545f7c@mailum.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 32692140008
X-Rspam-User:
X-Stat-Signature: gjkkerz38rzuzp8u9kodoiiim4es8woe
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798893655-837272
X-HE-Meta: U2FsdGVkX18K1+Nhx6Uvpd/wfr2MVZ/NdcFx5VxHEkPKlOWN8/mWfnm4M15xCl2b2OtiISuvc7QSc7mm3yTpWiHg/+xp6ye+R7ujJmdPDPnHEmkV+M/ZMYPWat5x/3HriasDtUnfyKH2FJjt/nc4JBe3bNv8dDPlXem2hUXY18ss6Gyb8z1yuPDroPYAo+c8fvhORmGs/yDqD13sVyqEhtnJZhZSPOFbeLPRoPyFJ57fPeYz9c6uKNAIKQ7MWF19WQpv6PSj4sm9DeyAZ49B5Tl42JY60HPTXs7npKhe4HoOuoDp6o3edrq/mEzl/Kz0z/ZoInrH53bAN/S2WSs8t7UAa4SbViyuv4pfSt0sZ4p16//HA6NOxhvyrlUTSYsikM3B7ZcRefz4sPJQbSwBsb7fK08bM0uiueWDKTgybVSF264fjASw6KKSoomXEUFcQniD6iLeNxpNJCVuxnIbWxq8De8H6VFKE2PVZ8B/t2d/oFGBZ5np28T57i8e6JCmicyU5wCDYpTyvINoVDlUomWvdI/rB9ldljKHBKZgn/O2vu/Ttu0+JxQNHITRzvxFx6l4ycTIr1JT21pzl8DxfIZMK0BXlPLw1uEMYly27slCFoBpEBW0IvnPAH42FmMoXTkkvmMwHKvawF3hiLLzqq09/JD+dim69bjbqSJPGt0x4ysBtTD0XcTC7wxeFtbNReOeNFHLd5iJkrSPUJpY9scCBE1+1zariG/xmJl5eAz9e/kzFVTn4hitmSp8VyE1Mqs/Nm1UTueWqqMF9g+QW/NxAhN7YNZVvQJRh051o512fIGS5J6fM9mHBuF3ZS3K5N4xIjuXOa8NyLDWoQYX0jycadzeKaBL8cG6SUSVIxv35WZD0zt9/2kUVaURbr2BXJCVj9l/nYeL889qbcbfEsJ/y6+Ub51uqn3IpQYpWF5rcT1UoHUyeBxsORhZBCtvIffpGbAzmjt1yDjUcLS
 7hSKY/y0
 Dy0ihsjjfv4bJ8dJsqiyeJZWuWF8s6j+RSKKmiimBFBXAvq0mjan6DZjP8e+P0cKwdxfS4QiDQjRpSTrzimuLRUi8SBdCDn1HD+GNhx/ezt3/FS0w+taP95fppf4R5h3MehulNzLI5wXQAQNFEfKp+X/mtokWjQhOdKVgexgILl6i8N6J9TbY7L+fVsykTNgk2a7pPYpjX1zE1uKvUonS3KTWgdw9ECo/2lKFNxazh9XeiaDL5e9drmJ//k/3hgoFiJDYCG+bNCTeXvbU4qYWMvZm2VT4HbKQwZo8/nbCYl4NCEamJc79Yu9aShAYo4/Y+sMxTOpmp4bMySjQHUaW2RpFP96c9NrCZrRcRLmvtgii6to+w4sYdOVGe1l3SkJ2DGqXrrUFLnnX9bfHDPLWdXsr3Ofcz3/H7I/GGEzEfyu4H0Emom2D1yY5Dva7BARnghj9Eq26SxszYBRBrWv1x2e9PpaFRSU5hyAYmv7Cay9aU+UODcH9fLlhAakUxSlrUXcaM/Y9mtMamFxi6n3b2M9VZ6VcQ4opHO+yIi3KzYR1EeyTLCdjStCcB6lR9kCBwiNLvCU0RP1YBL4enSWd0/dRaZJ5N1jqrHSDJX8s+xp5aeHGFjhDaOcuOA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/2/27 13:04, Joseph Morse via B4 Relay wrote:
> Signed-off-by: Joseph Morse <still_@mailum.com>
> ---
> Changes in v2:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.

Please stop spamming us with half-baked submissions like this during the holiday
season.

All ignored:
https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David


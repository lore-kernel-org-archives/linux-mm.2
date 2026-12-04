Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2123D606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6Yfz0G2
Received: by kanga.kvack.org (Postfix)
	id 46F306B05C4; Fri,  4 Dec 2026 05:56:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 406E26B05C5; Fri,  4 Dec 2026 05:56:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31C856B05C6; Fri,  4 Dec 2026 05:56:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C2B666B05C4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:56:36 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5E91140348
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:56:36 +0000 (UTC)
X-FDA: 85505997192.18.7DDD663
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7BEE940012
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:56:34 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l6Yfz0G2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381794;
	b=C5rSbqllRPkbPSLXFggylBvrN4aShBwaQqDiWWI6tDWsb7kNumwpsTLebKAsrfkS6LxnDE
	nG8otqa6d4nufNVJewdQVbNfkuP5GTdXE9QmhLiXnVBlTmtOZPFTxZqKtvu4H1XMIVmLqR
	4ozJFw2fRuGo0tmFvnH1ZWtXPnVwgA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381794;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VKSX7G3bfwZVglIOGxjvfcGb1WSdM33HAP5dy72mCpU=;
	b=cMqC+owAy/1PdM8wgAJvFT8ucse/+20UuoOWFPUpP+/nV1wLMYuhc+t6i+VCDJ8DMc7edR
	VsPcXaNIqZZpFeZFIHS4C/wocImq4RYkgDzgCbeWnSQoT/Pj1QqJxaYxwaf34tQ1pjMvnU
	TUXYgOysgUsfd7+5lwbtfr/i5xUbzww=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l6Yfz0G2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AEA3143437;
	Fri,  4 Dec 2026 10:56:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F5461F00931;
	Fri,  4 Dec 2026 10:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381793;
	bh=VKSX7G3bfwZVglIOGxjvfcGb1WSdM33HAP5dy72mCpU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=l6Yfz0G29epX1ADyQULDXu/g68xJ8B3X/J3y5bo+jbuCibTkyQRS4Lu5/t8uAs1RG
	 yuFXhvEQ+tEg9BeezwI0osX1XPGJbFvwWgui5ECMVfGFHt0bDyoPVgRAySXhO6wKcF
	 kttSbSWYQ/NfTIC3Y/vKJHy7kyJ9ndW7LF1p5/Ppo1XgMoACgI13NnUAoFEYaBSCVn
	 foMY8ewwmy8ALvNRn0C1lu4rQbbJ2DbtEW8qmld9t0WKsQyZe5SHPw68Rm4edNEN4M
	 sBFoZEHLAf+JIvF8fXO9vg4w1wDySTI0TcFaxpnIRiBT07Fgu2XoW8RwnhMXT9ohMJ
	 uj1nQlXjswcsA==
Message-ID: <a8358404-19c3-4794-ae20-5306c4d409d9@kernel.org>
Date: Fri, 4 Dec 2026 11:56:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/migrate_device: use locked folio in
 migrate_device_{range,pfns}()
To: Elkin Cruz <elkin@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com,
 stable@vger.kernel.org, Hui Su <sh_def@163.com>
References: <c2f060a9-d437-481e-b910-8f188a436359@kernel.org>
 <20261204013127.888382-1-elkin@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261204013127.888382-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7BEE940012
X-Stat-Signature: ryy9b36epe5ota3cntx1m83coofomozh
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796381794-81438
X-HE-Meta: U2FsdGVkX19RxWAtTdo3+5rvcRK4SoIH0NRtXC6AfKUflvPep7RCr1f4qHrAlmDDb7qCBr+XddTRKK0W9MK+lfFWROY4kKgeUwK77Fo64SC4xS6pIyeKcoEcXgoeQwm2WE0g+HVjkigqcPywulSEuL6ktbYbnNZfHlmIs1ShXhahw+kNmc2Op+c/ZZ2b0Q5CCG6nOKMFRPPSSsx4Yn4Cy1wqRp4XHtBbaESrbmPchCq0bJyiCs1frZdzbFHb1x+83CJzbqWOOd9ETDw+nUdE13TGFTHUXD46DpGv5igdAJZBPCOWD83rc3HVfXNQyEMtbuAVT7BE7hUM6mGV1O8mgf74edunDut7YNMbMk9K0akKh9dYre7nc8+TWZ3+8kJH4FBGNMMs8leX5X5yPCfATaEI5Y98q8lQfouvpAVT6exkHliUGmvNnpTyMSyUojHe4socxsyavvUsn82NvHjLRfsUOCwZTrrN/NL4/Ek0uQqz+5zz4gpuqcdZqSO5aMuOliOSg2CO8foIxM9vRnlt3/EJcJ03sZtZfUKNDMf8XZ4rROpYwkDdzdw8LfUHqAp+0mDa2cCxRx67+nhWePXx1mxJ9tDZStuKxYz6JkdNxy/n8SJLyijXuCv6mVygXO+iLdqFRiuA8MgsFCvfhEF5YyJKVmutCi2mQ7CuzmXvFWg4L89ZR2wnV0KP18f+kMrsMyDluoHslfGvqbSQATqnwORM4U0hluq3evk5v/rFOVIMNRgLeZwByewGmUPCZR0vEcSBDLTVpqCx4LdJ4HCl6WK4nMn8uDq72ehqTW0qgWWHG0KPHdNC5X93eBSX0vG1y2uQ1kUObF5s6DNCG9eSPtvZPpGgdh4UXGeZL+NYo+mAz0sN42UDCzskONPk6vsTOgDROvDl74/BJ9NEEPvP6scHLjFCK1BTMu2ifdsot5DclyMmd/RbmhyzB2plGP/WQUxR7ITyz8AYb8XTQZ7
 1hIiX2aZ
 F7nVkXIMqmaRjBjhodkIMF4G63LAaB7Xs4TERF69TByLFAUn7d5CpMVbK6fFxDFBIzLD4l+3Ulhe7q3j6qO/V2HUUNc/pUD0ifaW9UDrRmPZiq6o3SYyBENjcvxSHBXq7O/KcokrJLtW/ZUIjVmUECiXTXt+sVNzOTOkaHE/hfSFqFiNCy4UU4zZ3fNWex7Ngvz22U3+ImO/joBSJjecUBDWl3RMztAH9mcbMTDUSCS5SkA6IiuvR8AMBTwg6ZjztA53H4BcNAyP53NenNI9/r97GRnZ/10plKZBQR97QtMN/Knl2RgpYD2A9QjYsjWm/s4Dz8kZFuPxR91KlW0pcRDFPa6dipdJIK7C6pg7ZL5VRI43bWRJiR/YLM12SsVm9x2vOSMZI3adSIUUFl5u7e5qOB6HLAvSJ5S/4jR70NORngfYrgglX6AY7QFVj8sUC+KNeTNtMObMFTLKY8BjAoDsIKsjJH57osBZtZiSf1Zc82z54M/ceS3NIxmGRFyo5j2I+/7XjnXyEVcjebTVG9tC7K53AteKlpE5i1jGKoF8tt5QChjGuyzwJAF79gJ/ZpDRgh2fNP/vrzNR0avs1rpNIviek+FK0iyYBI/si0RQRGbiGj98DD6wUYYeGA8TcYgjps7Alopd+FGNQ5CXOlYGEIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 02:31, Elkin Cruz wrote:
> On 2026-11-26, David Hildenbrand (Arm) wrote:
>> My memory came back, I asked for this exact change and we ended up with:
>>
>> https://lore.kernel.org/linux-mm/20260924041210.13d04b8be24495fc593665283d2e4453d449502f@163.com/
>>
>> Can you review that one? it does more refactoring, but I think it covers this
>> change as well.
> 
> Hi David,
> 
> Yes, Hui Su's v4 looks cleaner to me and covers my change, so if you want
> it to land, Hui's is nicer :). The only problem is that the patch is now a
> bit outdated, it needs to be rebased.

Can you refresh it and resend it? Thanks!

-- 
Cheers,

David


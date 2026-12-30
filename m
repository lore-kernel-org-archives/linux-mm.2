Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AE64606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t+AOg1Dc
Received: by kanga.kvack.org (Postfix)
	id 3090B6B05B7; Wed, 30 Dec 2026 10:52:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E22B6B05B8; Wed, 30 Dec 2026 10:52:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F8826B05B9; Wed, 30 Dec 2026 10:52:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EFCFD6B05B7
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:52:55 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6E542140BC6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:52:55 +0000 (UTC)
X-FDA: 85601092710.26.45017AE
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf23.hostedemail.com (Postfix) with ESMTP id 70EA1140011
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:52:53 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=t+AOg1Dc;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf23.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798645973;
	b=36DakInqRkwL2VnBOokjNXxEih3i3Typm4ypQo0rlV/swWLCYf5/l1zSnSiLAs3r/2a6hy
	y4P9F/EtD4j8Ti5tT5njKy6lze0VsJQA+kI/SqGSrxFAWZKC5Iiicxs/u5SISyWfGMKZFA
	Fsjk7+ioe3yDyYZaRoJbI68ogx5/vZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798645973;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JT4igdmq+ARvgkVpJpRnsXFmMxabfKz7drxl78YOpZc=;
	b=qmu/F2cTutUanBNxuZ8Yi3H110wQWmN0sTHPU3gz2FIWg2oKUWw2iso438PSpW6BwU8mKJ
	A7HtNaXoiuDuxchDJs2SxjAyG52lIDtkYevBc0g8nPktMkrcXNl97Fjo890DRiCtgPkB1i
	XDf4qCc4PkYzuZkoMaZQsR61N6tFwAo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=t+AOg1Dc;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf23.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C8BF2497;
	Wed, 30 Dec 2026 07:52:49 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3B1033F673;
	Wed, 30 Dec 2026 07:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798645972; bh=+PM3BA/v1GVYC4d7fvpmT/eElTOcPVUyS4LVpl5ZFIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=t+AOg1Dcl3v3KHygiEVjq4yccpShMbSsHGqKh3pUpxOrbtgTfSZA9rJEtMV40IhJt
	 s/YTaHcOttTpjTh0w8+SKmPAsd5jHUuG7PViVXX6APmmvp9cPHzGfiv/zo59o9G26P
	 wLOyX4IQdqu5o4FE75YKWi9M/d+D2f+eswzFaBjk=
Date: Wed, 30 Dec 2026 15:52:43 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Linu Cherian <linu.cherian@arm.com>
Cc: Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>, Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: Remove level 3 TTL hint from flush_tlb_page
Message-ID: <azUoy2DATc56T5S9@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
 <20261222044404.275475-3-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222044404.275475-3-linu.cherian@arm.com>
X-Rspamd-Queue-Id: 70EA1140011
X-Stat-Signature: wwwxwuhyikpdk98uhx6649unsn6tscf7
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798645973-273879
X-HE-Meta: U2FsdGVkX18YgX9yvFpxo3fafl9FpXfKJv3NK3qUZDtzy5tJLBjgHBdW2G7QKjIDQZw4p/KWTMT2g6n50ajbMfnAg2R1HMlaEi4+R5dJwL/1LjofZZTLNW+Py7hiJsCPN+qo8WUwpieR9Oq2Lt54ZtF0XZWtK/jl271cgUOn+XPDkS8vvsm6ezwFrChvxg8C2dluV1iRol/11k3doDpCwgd85vGkQ0DxGCNo6c9xWBXIVs0VN2+2ItroyfpDO2wik3hcmA4PBRUDIa7MWQf30Ib5W4YV+LYnGIwRhAPldFfzyLg9qA22n1mw7SqLSKZeNDH+ZIpjFv6oWKp1qm0hytb8lfFqTxSnHFFfC7CD16bImojZ0jbOEFaHIDY/tjOLZx51oJovisy59xbqiE6viXwn9blsEh570gJ5hA8nrOTqbPRIgnn+iiPygKjGCitp3MtDdtMwawH/oh37ontSSiomp6+L8idNW9wweDbukAOqk3fL+TTxZ5c4AdHTRODKB7bv4+/8iv+Kg2aQDaX35qVw4/LTtSkh5JOWvg00Hq7nrrX6yYZNOi7Ev4zF9VmMaEpHevbZnfx27vcUzbG5WizpGl7x6SY8efb+adF9wHhC3TUiLochvsS5c2Cz4xSk5FlcvjE50JBKAtJrbPisrjqS9++lH8YvqAbfsiZTuiLKUgfLg+2NfcfkTpG1RRff+QLlOzhDCo5XlxWsfhnxKEezY0Uhpw7pnY16kUgqSIXx1quTVRoL8PuK4Hf4uuxLVhRJU359EnbB4C9mGV1fRXJjXTda07nwTqFhkU89wKoDvGJGb/6nOzp2DVo/Pg/ga2adixHmQUqY2Mp7lgc3vM0bMRzmv05hb69DMw4oooCDD9AlysX8Wl8SphmcOzm49HqfVxtcuGZxNDhU5Bc1Q4f57DOvUHs3KDA74IR2e6eW6T2Tru945gD/6D8ykjvqt8FvnFxcIJgQfMS9W5/
 Ee+fY0yX
 kfQ5ZskgHc6xpVehYoNenEZfj47JCdYj6RlcBwbgY3CnUeeNtrQjCgbwS7l5hoi4CwoKBMeoEmHqP6dMU5IK5ASiOtmhQZ36AcD8RjTVyEmrynNhoXrWpz467zuvJq6ke2m5Jbz2vl20vFLjcZobCPrlT8TwF5Uqynn4jLOot7WJZ8BYaX/ogC83ZxF03NnW+6B26HDPwmFsqJq0ps5L5ll943yv3RZaSmKbtl3sujP7K63W9FcbDjTGN6OosmxdymNsO5rRtm/US5c4Klw5iiSajPReUwA9df0zxs2kjjmmgTnpz9eZRX0eXZt3a8xVq9ANbmkymLjgYAO2UCxUYSaObvh2y69OlowVPOGQRMT1zhxCg7eyoXbJ5ajjd52sEPcjEpqigHA8enIaO+C0WK2n3AE7/mVN2fcll8AKKWTa9BcdlLa0zwOJ0oTZpQA2/D5XyffWob4w3tGSFOvjZVS1cYUOq6SKZVB6sGHK5dWeS+dQnDb1JYryuGXe4JO2M+e2t
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:14:04AM +0530, Linu Cherian wrote:
> flush_tlb_page API callers do not guarantee the cached translation
> to be always present in level 3 of the page table.
> 
> Fix this by partially reverting commit 752a0d1d483e
> ("arm64: mm: Provide level hint for flush_tlb_page()")
> to remove the level 3 TTL hint from __flush_tlb_page().
> 
> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>


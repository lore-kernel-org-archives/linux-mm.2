Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62ED3606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPrbCz4b
Received: by kanga.kvack.org (Postfix)
	id 5A1A76B05B4; Mon, 14 Dec 2026 16:44:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57A476B05B5; Mon, 14 Dec 2026 16:44:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48EFF6B05B6; Mon, 14 Dec 2026 16:44:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1C0F76B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:44:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 87D0D14051B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:44:31 +0000 (UTC)
X-FDA: 85543917942.05.28A4526
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id B2522A000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:44:29 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aPrbCz4b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797284669;
	b=ouE+hjnxRsHwCJX6fp9J1CLM4FYt2mrH+0zcfQOIMiQPk2LD2+1qEiVmD78rXVIjKRruZj
	a9UKXqE9H8Yh9q4Y4yQU/gOUSv468C1NiYh5rfknswgiDacXTdLpjmSPbXaY+0AEP0RZl3
	HpBYs3k+UjEfwQmWKHtPjrL1We41fvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797284669;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LozfbtAHxHYn9iEBJBAe5iU6UuKJ92iTgUpUx/FJg1g=;
	b=Mxr38YmzbENYi3s1HG5VqG/lpW+Ez49bMAlmvdSSYhTkSlMsAB0gaJ6+mhAKpDRgKuggCo
	fainvBFOCuxCw/hEMWZOglqzbYsJ9IOcW2tNem7Hn7n5ac+NqhQtTBNWqw6aJ5Kr56p8sw
	D4LV/M+ozgxkwU1nuwKweRvEVH6NRTg=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aPrbCz4b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 375D0611AC;
	Mon, 14 Dec 2026 21:44:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 021EA1F00936;
	Mon, 14 Dec 2026 21:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284668;
	bh=LozfbtAHxHYn9iEBJBAe5iU6UuKJ92iTgUpUx/FJg1g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aPrbCz4buylfbdsilD8dHtM5gkWje9BRdViDTsrK2UWuBtSF5DYOv4C8AEaMz/Cf6
	 tOIakq1lrxTWjYWEj6hfCX5Iau8ilkMDU5yvdeLLuYW5RmeU7NlffLrUyYDs6TJ4hc
	 fCga/KSbLs+yS/gp1EVGfVbzIWTWIYQBjnZz1uy3lfwoTw0w3eyvILTQiZnRGB33Nm
	 7lCYj69celTbJa/1qiENKxs3y4IMo+ZjEE67LqWE/EzVRbTB8f6EBymDny8svt6z9W
	 hqdETJFD/hYbxn0v/+an121K9r5UYFexTABcKGaCwPBDLuW+/iV4P4SCCuINvSYVza
	 Bnq8ftMJY2NEQ==
Message-ID: <935b0da3-6ae9-43e1-87e2-923434ddb439@kernel.org>
Date: Mon, 14 Dec 2026 22:44:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] userfaultfd: move write-protected holes like holes in
 UFFDIO_MOVE
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
 <20261213-fixes-uffd-move-v1-2-41bf8de56e45@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261213-fixes-uffd-move-v1-2-41bf8de56e45@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B2522A000B
X-Stat-Signature: qpe3ko11xsm6skbjtdwgnc7rxntyad6m
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797284669-37314
X-HE-Meta: U2FsdGVkX195AwwgfWKDYhq0WjgzeRYJZ/OuGODaA1RLM4jU5wg44gQo7ZC8EEfXel3DbiQN7Ho0y67h1ZJjSbuuk51NnLVGZtUtJCOrCnb9/phhnEKTfxFhznJa8/GqR4NhrfwMsYFQt5Nzbe3rsDziEWRI6+ul8bBGgHB28GeylaLYh/LwikVjtH33LC8ofmTJ5aWA5uVGPfveAP55lEyvpjp3n1ItWbD+oqRirS7lbflz2NRePJWCHCnEzpxHIxU2ikRRMsDwLEuXFEP+0fqqxPNg0edb+2n0v+ekyDMYFOiiH8oO7JqXBZeZ143A+k4bigKDiZsXIcWPWo7w51EUx2bbD9cOOOS8oSmCAmySnoo3es5Ky6GCaZYelrJm34d/LcZKeX/rOnBuPmoMymTW+t3e6lExUH4rvXldHXiEju2AmGoO8HoTRFc0RsmsM8lJH0165ExOn0N/tQ66n8RkCwby3Tv3NwSFOMl1Gz6AJCwro8byDzGKYor9vLkE+ohYJuBK+3l9mZdnOdbLrkZkMhTxbp+Mi9K0zM0WI74d6t3Ph1G6AgatK1KGBqqqebCAEkVq6RMEI8HhTuj2PgvSE51IjDg/8FXVF78hYfhT7pwqXNjgR/ZRhWcJt2RV3lU4qm5muvWvnADK4TI9Tgq2ALbusjj5W7Kamk+GIDZm0NE+xfTqPQIY3Jr4/C1fZYi97S8smB+mEMuVs63KIuP8tE/I0pC4ol00QG4LQGXiIQU1U4QEcjtLsoFOn47QBAfxceVcq9cQyZF1ppAPvYBTY7gl+nMYGe1zlHxt1WUsG+UsfhSkeu08PrHlc6PItN4cekJSR7icTq52i88lJXlIaXNYSvxdo/Wa0LhPkEAB156PW+jaQF2o7XcwgJav16V77nwzA8wlEE2vr8HAvYMq1UlHrMIULXRNQ9N5Lla9Poh3DV5vNizCf6RldGvY7pQW3fzwvvmuquwijfu
 Hz1bUsnE
 jiVd0oWTNC/nCP4pOaEEUEELDuJTOvfL6HxgPKd749+Kz8ZkwwJGbTlC+Y+dwNbousa7Z9rLjJAft8hd6eYu/StioqEt/Rd4faCJvTZBXYcifzUqlvnEDmdZdL4bhXI8Hz95cU/hp8rafnm85pus+yAXBBHKpO4Oa8oES4JtfKocXnC3UoMx8/HK9GkqOjukE6JYbhkkY5ZSLVEAA9aRSWnQoG0neYMnluHAFF8pphuYSzGyxV+2zNzRUqdXMFRohg8yxrKL9RdWhNqLkYdckM+Ht6JQY47ANGT3oV79qyxA0flxlBvV/rrg1JKW6/IwDTyVgzIsuM4Da7MLB0BhnsYBr2iRTUxJ2SGpjpGSyAtdzux6hWEJSDejqD1z66GHdGepsfFE8GP9CEF1XFqSkVpH4/cvSWnVoJKW7bvfnpKOFX4lrdYeJd87/I8bD3qHaGjnW/WnQE9PSLMHCS724ODn/j4ZweLhVhlUlvNIYuuXMZq+HkqENXf1/hPsuVkFeb+HYQHpI1gTKwgUpmQKihN90A5hJFxMGQ2xQoSueGCwCryg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 10:39, Mike Rapoport (Microsoft) wrote:
> With UFFD_FEATURE_WP_UNPOPULATED, UFFDIO_WRITEPROTECT puts uffd-wp markers
> into empty PTEs, and so does PAGEMAP_SCAN with WP_ASYNC.
> 
> move_pages_ptes() treats only pte_none() as a hole and fails on any other
> non-present entry that is not swap with -EFAULT.
> 
> For example, moving a range that was write-protected while partly
> unpopulated fails with -EFAULT at the first unpopulated page, even with
> UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES.
> 
> A uffd-wp marker in an empty PTE has no data to move. Treat it like an
> empty PTE: skip it with UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES and fail with
> -ENOENT without it.

Okay, and so far we don't have other markers that would be similarly valid here.
Makes sense.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 608D5606A69D
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR25V4XZ
Received: by kanga.kvack.org (Postfix)
	id 20FD86B05BB; Mon, 21 Dec 2026 13:27:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C0096B05BC; Mon, 21 Dec 2026 13:27:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AF126B05BD; Mon, 21 Dec 2026 13:27:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DBA646B05BB
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:27:40 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5F91E1C53B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:27:40 +0000 (UTC)
X-FDA: 85568823480.29.F97910D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id AAC534000C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:27:38 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZR25V4XZ;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797877658;
	b=60dnEbXOKeVxs2t/kALWu7AdbJ+bkv4JszD4OHwSyHNQZwqGJLSJgHivI/hwIeTDybcGRZ
	61FmLAULBCpCfwxSQoDXmASikM2Uj3pNAbVurZ5f79q4ieViA0eNhoMwToe6OeEarJxwpJ
	TcwedXL0AtuHUmy3FyBETbJjtyXHfok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797877658;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U4M60LBXmvC5wbeIiDjQNyjI9U2ID3RCK0sjuKdrxr8=;
	b=yTWQI39bg32U0lDtKuuvdvvaF5xU+o612yGvfgyUD9X+3ZkVSlDYenlwKKoXqURZFilEES
	rTe7eQoy03TDMn7tLwliJFVL2Xj4gFWOAV2Znfewa3UZ2GXTGl5B/gt39AXHytPDtxTZ7h
	VCSyNJunuP9vRDB42yPSZMCQOUlLgHA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZR25V4XZ;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1FB756119D;
	Mon, 21 Dec 2026 18:27:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480B91F000D9;
	Mon, 21 Dec 2026 18:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877657;
	bh=U4M60LBXmvC5wbeIiDjQNyjI9U2ID3RCK0sjuKdrxr8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZR25V4XZY1Xhdc8oDyy041PxVwx9PRB5nFdUpDj8Dl5jer23fo14J/OW7vlga/D2t
	 tFbnceuwGNfCWvbThyl5PGjgM++/qoDCZ+tSj2SHgixeRYIO/wOmVLtfV/HXpQHGHz
	 89QD4bmD9NPlhllnaLET3Zq+owx/Eyzkq5LylrQXXFrStKsJLPgdZHqJ7opyGIaEpS
	 hqQ3z/kTtLgctbCzhzqZ4vnlXFrDIn7TdcQyvEJrFy0AsgvshnZ372FuPb6etcc2vt
	 5rj9mXfNLUVdX7r8pek9cI5Z97pjrogyY58s4L0pdm3WM7O28tj5BMa//H6ZYPfZfw
	 VLFcsCHwSfvbA==
Message-ID: <e4539b3c-bd18-4b8b-ad3a-0df5783aee58@kernel.org>
Date: Mon, 21 Dec 2026 19:27:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: migrate: avoid blocking on folio_lock() for writeback
 in MIGRATE_SYNC_LIGHT
To: Julian Sun <sunjunchao@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Wilcox <willy@infradead.org>,
 Douglas Anderson <dianders@chromium.org>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Matthew Brost <matthew.brost@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261220131526.3409794-1-sunjunchao@bytedance.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261220131526.3409794-1-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: AAC534000C
X-Rspamd-Server: rspam03
X-Stat-Signature: gct4ts643n47cgms68zqcxeozyt5fyqh
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797877658-403473
X-HE-Meta: U2FsdGVkX18Fcv7ghF3poSakjbSXhb2LpeSxo7z5DQ68GfRmquTbK+YFB8BS0SjpxX8z/ju+7n52FufFeJAllvnsxdmoO+h0uvDmtSeXgp7Kk2mowP+LvAQQ8vtEuqyWGTnxFhzGLXj7nKw2KngPQmfrs8Ycwy2/CMdlRwsjwoAtYjzzAGy0PVSxvE/aJDLopxCsDb1qoOlLQy/8oJA3vsUb/IZkEJuL/TdiNJQ20d5oQLCKzQBpcWzeGyJrU+vaPt8YjGbFV8QfSWEn2xvlKMw1A6Yh/M9uiWCnIT9bZcXcEY3hF9HZbNZyOlzJljNy2bfBulRq0OqyxrJ9jZfj4Z7SkgWIoitxBnS0QaBDZ3MS2UmM5365Z2NaSea9NkZ3KMItnwkK3l0Bu9DuaF6em90uGleiEhW3glQ1XqN+O43TBaDMjCNXtkXLLKVejEjmVnkMxHk2wZwrnQ3A4WNuhN0+xPaNkx4orQlt6+TAz718LqLhg4YD3Mjl8NKleB/CL7s4hcBQtX2QaPD2vYAb2mvQkOqaJ4Iu6f+tqTAk0jKMYA2oo9SQtzrg8hZDYMQtFVb1djbpVFVrARbi4Y/pv9f5phCqkivE3m3IF2oPqiiu2eewYRUEO3WixwOs1CVc4VGSy0FilR36udv5BHidcs0IM/PdyE/46SX30g012ed2vcuRp4dZDipyi+Qvh0FnfpXsEHW9LsqdvBuokAhGsEuUgRCzodp8TZGQ0vCFxWUoAGROTWeOynifeWeIn/7KTORSGALq4B3ZZNmPkT1gsAiPUghZfEKtfqfBLSm35Brbq3Gl8IAIC0j8Fr7dMcmpz9VsPYvkT/f2F/r6+sQIpPJAK9IdkH8E3wC0hNj7E5xq0EX/bIs3k5J+3ZlPLfkZiKFLtikaXQX9lEiygDlvIeBi2AYdWS26zBX0tkMTb3vdC2Dd6R6lmsiIFQXgb+mcjrCWKNd41OXBeZGXJmL
 0k1EXnpn
 cylySTvmSY9ttRIYRqMUjNfFsb4xNVcspY+SBgxUQ6C0xQup9uVrsGifT8giP8pTP5VExVtalWcOHXct1RkRIuvLui3ZMYwMRpISSwCbFBVme9pdtK9ot9u/I1RF/8zQaO1+fP2Gg/GlKsF1X9mVW90C4ZE9HvZ5InS1ERCXtBUdfa0HBQJD6mBu6QZ1RHS0tlg00aDjgW1hN81pamsoZEvSOADXayR+HLteRrYQLm1ZBYKJgg4UUmZ9b7EjgndVYo7aV8c4hlcu1CC4FhDHx1o0pV+etCuyWcftKhWB0nfPrl0GsZZKZN8EVVTitiUx1AzQ6glC2TwgosFx9y3flLImA1jjIwda62a0BOjrbJRkHcgFxlrtYSjMDYNyp/iupehJR0+yEgTaT7Xx1ipWfJlnvuh1tsaJbrer7iA+METQmO0EUaMVFF7RVIB4ALKNhwsUXsuLKPsARhfsTq36XmvyA+ZYkeccQC2XYOQmcWTAWFHA3IBDRcC0dYnf7/HP3ygZto/6wtmOeY9bhO2uCveQYE9Q3vbO3ElMLemOaQ+ILlw4J3EAt0RbpA1jxSn0+72lZcKE5+VW+DO0/YGTW/RYfxtK30wr3oDDtUjsaLPGJax2UjzvxBoq0AIBufj51Ot7g5bIvGKXvM05/GnLlnDR3xw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 14:15, Julian Sun wrote:
> Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
> MIGRATE_SYNC_LIGHT") stopped MIGRATE_SYNC_LIGHT from blocking in
> folio_lock(src) on !uptodate folios during read I/O, but it does not
> check folio_test_writeback(src).
> 
> In migrate_folio_unmap(), when folio_trylock(src) fails in
> MIGRATE_SYNC_LIGHT mode, the caller can still block in folio_lock(src)
> on a folio undergoing writeback, only to immediately return -EBUSY a few
> lines later once the lock is acquired because MIGRATE_SYNC_LIGHT does
> not wait for writeback.
> 
> Check folio_test_writeback(src) before calling folio_lock(src) in
> MIGRATE_SYNC_LIGHT mode and return -EBUSY right away.

This is clearly something for after the holiday season [1].

[1] https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/

-- 
Cheers,

David


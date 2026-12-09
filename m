Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 235A2606A33B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0NFEh0M
Received: by kanga.kvack.org (Postfix)
	id E15AC6B05B1; Wed,  9 Dec 2026 09:47:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC6516B05B3; Wed,  9 Dec 2026 09:47:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDBD16B05B4; Wed,  9 Dec 2026 09:47:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B0DCC6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:47:01 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9ACF51603ED
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:47:00 +0000 (UTC)
X-FDA: 85524721800.17.2701AA8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 13EE340008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:46:58 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C0NFEh0M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827619;
	b=kCeRLANL/dl/VHsAFYlcJmB/+seWIbE4ZzLVJbn4ehCvTXPbFHNF5Qsl8zLHo+sAi6gzCb
	NjeUGusY4v/MMBi3ESW6ke4yNZ2t4g9OpQYUka9tew8ouky4kKJb+XwN49v5TwzbkLFgGX
	2QK7QrKGSCOqpAyekJ+JSW8vFZIemOg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L8TZny8hO4aZvPavX2myNmuGE75IEH/z8251DBn5EOc=;
	b=MMAnE6ms9KPw0NyzTyZlHE6vMQ9sOO4Hh1om7wyypUo08nAKAYvO5FWT8/pjeMsCbLiV9S
	hMCRjy/PbIXywBvKSy/ciAqeeQ0WLwTxGiJ/b+OCtCrPLbFFFx8q2jni5Gn5DwYybY1Lz6
	BshlcH4RiMRBrF5ahshjO1ilIz+B5As=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C0NFEh0M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B4B8601FF;
	Wed,  9 Dec 2026 14:46:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9CF1F00936;
	Wed,  9 Dec 2026 14:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827618;
	bh=L8TZny8hO4aZvPavX2myNmuGE75IEH/z8251DBn5EOc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C0NFEh0M8HJdlwWosVUia7uSZjaP3BlgKebpsnhDemdaZQcF3+jeuYpbfZJjgVavs
	 xe+UxoyhidfRevJNowvDFYeul6yCbaxjCzCgjCOwiHCIvAarLW5CPV0tFZD94S1GZ/
	 FBmHqG18zZJJ2CNa8glPSwv9HcGUg4PrBOQ+Mq7Ekk7E2LWwjQYDqMpStOQP56namJ
	 dpfxPFbDM6RjeMouqTV9rtP3l1ZFdLLo6KU0TXMYYB+daxHgkynEEVbWs9pAfhjSHy
	 tdd5j0VVmo2ZUP+1bkkNDW85dFj8lFXJ0Fmsk1pB9LrPRoiwbwDWvK222/DEI647QJ
	 +8A5mq1cFj56Q==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: fix typo and grammar in damos_apply_target() comment
Date: Wed,  9 Dec 2026 06:46:35 -0800
Message-ID: <20261209144636.88096-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: e9prjrx6g4bho7h7dq136dc4ffdskx85
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 13EE340008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796827618-663938
X-HE-Meta: U2FsdGVkX1+f9rXMG0X6nOVRrdzf7at572wHYMYwJwh7/D1wLTzOjC0ANb9cgyxSqpclUmj67eX38gomtS9eQGVAu27J+hfhG2pqzwpJPYVKOxmtHJUkax81eE6q8GtDEr7O12iy7O2sCj0gyXoBK93OCFoRH1jgAtN0pHWQmIUr+Wu6I+dYA1T6ChsA/s5IF20jdtzaTN8B1yUWPZ96ODYS1kpI7Y+E67LZRbTvTekJZOZ8f8nf3SdbVEF5qEjquUCPfcoNhzUwUbXKPnRqCcAUBJAwwFysLColgNlDJewWloZg/TuMBFC/VLzHFViXudxfIh9rRGouhMHzw+qNIKiP1dBdJRqCRQBSZNJb8S7RyEzw1FOhYoYx1Jbcin2OqOvxbEJixPEiy2LgONqUmnTKxmluCTXDQSZzcIeUKwfusIH0vz7eaj7UgjfSCGgpUmp4jOWTGTtV7olVR7B32UzeIAZikC9DXCCKgZL8ZjZUhCikRt6ZqFMjNyjqB2nOuAg4rlPQ5P4mErF+4IeQ0aiX3pPyGtJslUkjBrQ6CSA4aj0r8z5+KZx74ufHbbTl7oozKynTy0+ZPxXDgLZDyHzXQbDMs00WM75+pwy7HcaiBgCVTBP9IrFb+0ZAdB9drzmTtjR6so+1x2BO7DaRiWEu3uA1dtCREiS+AkC+Nc5lEU5aepRxVFRJNZIHAoBWO13u5DFQ4qUDyUUaag7HQBKlYrTrmnU2LGNqj3Hq/L2PHKQGSIO3qFSwE7KHSXM5NuGA5fGgxQ4j9pyZEVEve11u4o12WMIAcska+PNOpdVoZfClOB0ArtbqhF2eF3Y0MM3h/UoyB2TgXqv6dEEbj9D+Tdzr/KRNbEA6Wvp4Nw7yXl0214+T9DehlTO5MEEtiDfhW2rEBs0LDTJebOrfT2NbSoM2LUZhjDY9IXConLsnOpRbzwVEcuBfNUOE/2O2kMwprVnGKgzZ3hJap6f
 TPRGZ7y6
 5yrbU/bU70SbeBlKqN82b2RjrkFknKreeq40phPtTGZgMts9419Vyp/QK86SjcRs5GzdyE5HHId24WcdeCh5wGg3Atluaiga4jM01pfMIhqzyzfv8q45KBMbyC3q0PiPHonBF6IOlaheo0GK2EZ4k5BfUZ73m4YdcmKluwVUTlD9/zjANhy5rHdBcTE6tfClZDfBisZA0VhDYhf0/wKdbOVdfVp0RZdaZdea9nwZJtf+It33LA0AdZiUMFe0OK3lrdHusvsrwqF7djcncsbnNj2RfDxLsQszN3AbeDRfvf2VGSjnom15D/xvYQdSST9NtJIobfVRY75SG6sLk5XSFpYEKJJx8+f33dZbO0pjqj+vDYrdswaEArZu+uMJJjRi8ZZw9rH8b6Xb2MEor+5t4dawXRolCwhZaY3tFL+H7InmMiWG1q3U4MdlANFeFUrHK180ZiMNbJtygWdRoiiKxZjacM/8anNPZF72cosYl3/mkhDlXBDb3GQFSUdhQ/p6u32AskA3UF6SZBtJix2vAE8885IqxGpbIcfvmc32L720RjNQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Guilherme,

On Wed, 09 Dec 2026 14:37:44 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> The comment in damos_apply_target() that follows the
> damon_do_apply_schemes() call misspells the function name as
> "damon_do_apply_scheems()". Fix the spelling.
> 
> The same comment also reads "and not violating", which does not match
> the preceding "doesn't lose". Reword it to "and doesn't violate".
> 
> No functional change.

Thank you for finding and fixing these.

> 
> Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.
So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]


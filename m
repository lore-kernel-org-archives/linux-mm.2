Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A9A9606A32C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPj1n4xn
Received: by kanga.kvack.org (Postfix)
	id 6EE866B00EF; Tue, 15 Dec 2026 09:58:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69EF16B05B1; Tue, 15 Dec 2026 09:58:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B50E6B05B3; Tue, 15 Dec 2026 09:58:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3F7696B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:58:31 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CD87F40716
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:58:30 +0000 (UTC)
X-FDA: 85546523580.08.BFA828F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3FB36180008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:58:29 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oPj1n4xn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797346709;
	b=wZlwLcjN2PvunK+3Gw+S8w11s8G7DtWvKzV8no735IboNSXDLCSBMJloDXWBAzeuoh7Fji
	JfEGTNbUM4/A7xKeICWmjlDBdFvkblaLtgC4dWbKRapnyyOUtihyPt3nrtcVjkICVbkUub
	eAH7FeefNomUb+Z7zqpVrdlaAFQWGd4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797346709;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aIpFqqYkoYs6BIX5i98WHCvdv/N1kiVeP0BIb8lVMZc=;
	b=NP6uFJVaFBFwDiYXvT4nBpKiy9699dNgPU4aU9hTRH+ic7emTAWTnU5BxuP+6z8hZY2gY6
	1rHCbtZ0zyL7VBMyQkIbeO06U2DITgWsK7EuZgFOCiSvWZCsSc659wFUta3h/yjFItL47P
	bIs+VxJKZZbiwd5XzriYNDB8RUZHHAU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oPj1n4xn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B518D6237E;
	Tue, 15 Dec 2026 14:58:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DCD11F01566;
	Tue, 15 Dec 2026 14:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346708;
	bh=aIpFqqYkoYs6BIX5i98WHCvdv/N1kiVeP0BIb8lVMZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oPj1n4xnV/8rXzTiL3/dxdMMlT0TKBIfbkHKGOtq277aqjxQBXmoV6Tta3xLuU/pc
	 fld6sZueDLSOKqxBk+SwkrT/qh0U+Be81RI8YMVjyvAzkdQz1SHLJMeFTII0K+PBBw
	 eSP/9N0EBO9DyI90YztGXBuz/JSkk+QcSfTI++IOxjl4r9Z1mjPMuRbqFEst8naByV
	 SHI/+Vo+vGPIs36MJ9xjGEKoc7PnELMxMTDGdUhhdKoBAww8qSd7ZRt21ptmTD8NmK
	 0t2Fb6DXnbFH2E9v25nAYghuRhGk+tzW5YUsnwO2ayWPRNUTDuBKV5PFjik7ZGl1xK
	 y+NneQ7GPCyOg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is missing
Date: Tue, 15 Dec 2026 06:58:20 -0800
Message-ID: <20261215145821.84722-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215090246.686895-1-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jppd5j77brptxgfo31iao54cwtcjf53n
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3FB36180008
X-HE-Tag: 1797346709-19035
X-HE-Meta: U2FsdGVkX1+Whpg7zWBGrH42EFRmzGKkIr0qewH6/eaIfiQA+be5hiK/aJkL7aTFmYdNCyEvMF4yk8ViQSoQaRmHwjePQSL2NWTeTb2FmeJYfze7ON9rOzVQc90iIzBEUgqGc8VGsKQsv8jjRZMMVec30jxIPiJfDhPxJpPA699BOBplmJEMJjXZtaoPMXPPHAeYzh8jDJeebwjpxRzB2cmb2VkV2kVJ4XxQQTR08lyTfgkyz7+BUYye+ZdAJ1ZXyLrdtE2jxGCIDHvkbfaU7j3XphYu8Guh/iTqwfxkUUK27CSiI7yaT4nwhKBUp0MvZWtZpPzGSWtLqo8QyhcbRwBtQgpIVYurhZTet88tfVjEB/feSdDmggvNNW3HLY3N2chOL4mcrkYgp3+yhKaiQ8fQ+vJRM27TU70HXP4QK4VR6E9EnWbomACzKG9T8Vvr2ynlRciU4/7yxBWTW+1dolnk0cMwKIXN83dmzcDCzz3kpU0NxGxlBQaSFWSTgO6bVruyOgPf4hsi6s+M9mc086qoJ3BFWd7yOag/YIFjMZlGFXtBRZLmOZaSXpIn0aEmostYkjFFSHHY0xwhK3WVN/+Ry7Ca29wMdNBRGNEuuPtSAUsf/Das8e61WFI5bmEHPLwJilKtYRqJ9aUnBsh4GF1s8c94xNsCePFEbR8mKUXBPrO+mno5fAN7MjS+D7JRSwAHOIHdazS7TEnHfKnVY2Tco7uIU7BG6bhpal+FGFak/4NqwGAetjW8ErQWMWrkUtb52SMHMunx5glchyZFNNDqyX1r9ncFFz4Kse+iVSxSLGuVzWvLrcz0dj0CKEFI88bSDQfNd83kMUs6d4qTGJbd8vI/Nj1lMUaX0souBpX0diBJUDamzl1Qm5XTcpSsKaGa5DbRL+Ppmcj5qVU9Mk20khUEOKD8/7OpJvu88jmpLtkDmpB29A1nJPO3R7P4rAc1Pk05dzTDF9B/HMU
 aBGMMDzK
 kJpe+YbDuxf5Sdl7zDsU7o9iw/aYvNqYQ0QtQk9O9a82uNR9oRMZB8ghki9tCkmDMGjMasLwKHBYFPgOaTRxFOOfdHOi3d2akv6cWLHbUTUDhJ7de3kuKqT0go6O9HmTSFH2/PCZmqcRr3Dpv2CyElLrZLrhRcW9FQQE3FEidqtvBTPjx6tkRZXGutLYYbmBB4C21H9tCZWZ0UEoNVfVk3oCMmFjGONv8XY8mMesvU9nUbTTojkofhAcc/OSdaEkOibVYG5wNFaWs6blzsHIm9NhDyNuXDyFN8eXxPDwdoulf032swElTndqiX5jLSKsx/p/H4ZhFYqpyDkjkp9NlDIyKkNOZG3YJuKA9i3IMTbcEw3noOb9c7DVO2Zn9mVm3Gb1SjZiXHcLV5ZBvfsfLz1Bc/+4yrCgOehc2Pk7D7YD2pR/MYEmqWFF+cw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 17:02:46 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Both sysfs.py and sysfs_no_op_commit_break.py call drgn to dump DAMON
> status.  When drgn is not installed, they exit with 1, making the
> selftest suite report a failure for a missing dependency.
> 
> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.

I agree it is better to skip.

> 
> Move the 'which drgn' check open-coded in both dump_damon_status_dict()
> helpers into drgn_available() in _damon_sysfs.py, and call it from both
> tests before the dump.

Why move the code?  It seems an unnecessary big change to me.  Can't we just
skip instead of failing for any drgn execution failures?


Thanks,
SJ

[...]


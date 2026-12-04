Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7C51606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onTxWQt3
Received: by kanga.kvack.org (Postfix)
	id D45FD6B05B5; Fri,  4 Dec 2026 12:14:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1E4C6B05B6; Fri,  4 Dec 2026 12:14:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C32D76B05B7; Fri,  4 Dec 2026 12:14:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9D9426B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:14:06 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3AF63160455
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:14:06 +0000 (UTC)
X-FDA: 85506948492.01.2C5591E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6789BC0011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:14:04 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=onTxWQt3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796404444;
	b=dAY5IdRy+lVmaiQ+cGNeqD+3TzXd7XAmt1rjia8glptPd2cOXxXE68gZJhi6LuIEd9gzNG
	sDcw2//7yV10cLbd5T8zpYbDvo+2OtlEDQjvk/PtSM13cweRgKdRAWzFnKtLY0RTitQtrA
	T5qQ+kvdiHGtYOC3aTXMnY+2vw9OdOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796404444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=hlVn2GK+d6TezIDPAbshO2wfzAvWoLlSXNMq+FuQVDQ=;
	b=RoFLF2JvYuVMg9L8zZpju2E5FXLBkl191QfCDJunnZkpTd1svK6KahPJu9qL4/F69oFNEU
	fHAJhHcJ0s/a1p+UZ5CqKzpWXhNtxRjOGu0dEaj9cZX0dvDoGuLBTNwJyDo6ACMcd1VVDK
	pi0y2vcyrrbfsTIurQQrV1LyKrV9EHs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=onTxWQt3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCA8B43F56;
	Fri,  4 Dec 2026 17:14:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0AB01F0093B;
	Fri,  4 Dec 2026 17:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404443;
	bh=hlVn2GK+d6TezIDPAbshO2wfzAvWoLlSXNMq+FuQVDQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=onTxWQt30MGLgJY8IMNfUiTgo5R+qjFWl31o/k+GyrTuB16PWj614UZCmp+j7C6DD
	 mtfJ69tHs48o5UtkrdlDmalZQxYJXwNnFjsh6lRElXCrEuOqNulPGHB5vAvgTxgo4X
	 YZYCVE6Jjjlj96E6mnjtRDgvebG/IJ/+JI9JmNx2RuBTWodX0LeQQ+CDJPO97/MIa6
	 z1CS5AFWiFZ6qspVX5wqBfHAaMhn0iAq8o6g1ts4PiOqjYRt2Kr9T/5Mo9EITmaB8R
	 HFZKmO8Cd4TPYO3LBMSbtnhV2UyVP3gv/PuVcBz6o3mg3nJ2PESSawXPUouR/NNKQ5
	 YBa+lfrHka7Dw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96CC03808236;
	Fri,  4 Dec 2026 17:14:03 +0000 (UTC)
Subject: Re: [GIT PULL] MM  hotfixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261203140116.163f7c5d1373ef130e16eeed@linux-foundation.org>
References: <20261203140116.163f7c5d1373ef130e16eeed@linux-foundation.org>
X-PR-Tracked-List-Id: <mm-commits.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261203140116.163f7c5d1373ef130e16eeed@linux-foundation.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-hotfixes-stable-2026-12-03-13-49
X-PR-Tracked-Commit-Id: 858187069c7923cadd022db0fdbc563a57720287
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 92d2746e2e6169138918209a813a4dbc14eaa473
Message-Id: <179640444205.1284963.17729143606065245678.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 17:14:02 +0000
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-mm@kvack.org, mm-commits@vger.kernel.org, linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: w6eiytdsgs4xnfdsikkkuk3xsi35k91n
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6789BC0011
X-HE-Tag: 1796404444-743236
X-HE-Meta: U2FsdGVkX18N0j5qUk77GYA8U4KZ0lTOpb23VBmv5bIXJgy1kCdJOw4iSZjVaskauO/8ZNUpz52lnb0Gj9wwWVETHQpygbBLcuAKSb7A8gNbESD5oUcK6tFOLyNCXYEw6+Y5b1hulwSsktmmNxwUseaZ0IwUFT97/WkfQ0vGgldl87SXzuLm0oEd1afIlB0oxcn7hcfxjBPd5OFURnZhZT1iA0KFLKkCxz8FtksoV5jAv5fE259i0D+8o7ODD/yMM5adfhdH753s+QEtnRdDf2qjFbORVdJKcilklBQrzFuPEBi7KaGzytQZMBDG94CPLiTEI21LYnLvVcdleJU4iRqD/5cWmTaQqXaKtDjvzqWZ8PGyO0bVi1/SlNEUMLpu1iUALVkWWnZ5Lotc1wFkwx9E+nddBKncBE3s/PqZD+76d7uXnGXCu9Kdoj98g5WciMn0LtvXCPzU12R/3aHl0jsbfXFaZaBdpcAZeMVMxLhTJhEQBXL4UorNWgdYImef5GFn/2okhtKIb0zY77/YTGdRTg8N4hT3UFg4IWcVo7Ji+M7tlGMvmvJt+2Wh4zJoHGyYutXGn1b3IyNavNTmo9XB6cLZZG8aYMNiOOF4jk/T+FC6CNaunouezX5P3P8kwndHm7OzA1wBXGqOV26UaYKqabpgMKhtBU9VhUY86IFqF3NKjrOXvyaCeeaLgJUiC4jlU6/MjR9iYWqSbT1s2UIxzmWv8FR/D9WaaXXrPYwxd/Tyu0Ej7qrigYkJ8g7mL/l3+BmvXFYzlPxjGTOXYOr9PoWciFofMSVjo+oM3mToTcFcvoahgSKKQqvL9D9lJNPwcMC5ZqKVg5XC29IezFEKSwoACirgL3KMmfNvxLYIkY/X/Dv2Ysm5g5/gdeISt/kI3fs85ub5Ch2kzInQitPys0ijUiBJa/AL6dJRHdw0ugDWfIvPPP5R3R0AlNkM2hc6qj3A3JF0/pM2LjN
 xnv7lId4
 WDuBmp1VcbISLfuxVlUdpO8tp5+ZFopwmBzw+44H+V4jNwXzkZxcrlGzZ04AWnPz+rHruQx0CVABCCQwVCZekHrbUxsmycEkRTAUhxnzisPOWsegYvW38KhmpIgp1a9XadDD/8c+zCGtdcMHcKL/oOy0xm90ncETOy/FjkDC/6tx8UyTKClFZPLzbDJ4GXl3/pREHfUAfW1vYXtFkglyD6sWNB791s/WDNgwhDsu04A7tW9YodX+pSR139ZKWqTE9RIAcFXZZLFk1/42O5HXcZOrx94yDaKYoQCbl4PhbD8qJfK/WFpGDtZy1QF7rNBxHgAcl2/SDQv4Oy10pklHyzvdX1ocRY5O5JwBo9XNbFI2AhpQR3cdOmsNrTiueq6K4VoErbBNSD6N1Ge8nMlfze4I3K9FSdkyglvEL1+io9u6R2KwI+kjMDh7XXIcD08CnpGGZOIGtKR701QuIUxoMwENYQO14WkUB5jRXbldot4hUhmrnmTNUxARwrSv6dF/zLv5QOdOHFWUWn3zkhRWRKB3ZX7dtE1rwy1q6UA8vJKtxA53xf+IcdCPxu2uhWmx7PZrkV8/jfPJtUMCvcA0Sa6lhfqy3NJnEZlIfFmA7smnf33Lw+2QS50hkadBnIusMd81N+tSQBOuiyS7x9cwygNEgLYGMQlcsXbw7w1iwP9IegRYdAy/ij1b2qFvHyzjYFF4/gch0Zf5y+a0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Thu, 3 Dec 2026 14:01:16 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-hotfixes-stable-2026-12-03-13-49

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/92d2746e2e6169138918209a813a4dbc14eaa473

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html


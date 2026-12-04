Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEE80606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+eaMTYi
Received: by kanga.kvack.org (Postfix)
	id 3E2596B05B6; Fri,  4 Dec 2026 10:35:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 392556B05B9; Fri,  4 Dec 2026 10:35:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CEEA6B05BD; Fri,  4 Dec 2026 10:35:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0AACC6B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:35:16 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8A12980417
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:35:15 +0000 (UTC)
X-FDA: 85506699390.06.C2C5E6B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id EFF9F100011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:35:13 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I+eaMTYi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796398514;
	b=Wsoi49eHKW1a43T4Bw2GvHEr8SLr+jb6JaslCoqVe+MymggInVtNuIFs2IzHWlozsuHg0b
	a15esfpcSwGHmMvbFo71ALCyRfTGSrs8NDgzWOwYIkMqSNEceaBwHYmH0q9+8/tbbbJEnu
	jQAGpj7NcvwzFMB5fnHQrIvoiHcD6Kc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796398514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N8YJnP5mSODhEdtKJJLCqGxHrKBP8J0NuPWePBlH+qw=;
	b=4yBvjcJ3xd+LLIPFPmPD4kDyO9QcLMo04nnqydBnoRezn/pjn8GJSHDc87yRZe5g+TXHq3
	DqVoe62Og0K1PJBGzodm3mj6RKklKUal0+i3n5UWQEpiVNZIIrXXidVx+GNI4fdmxyJl9E
	D61RIKqeo1CeprDo6TkqyTfQzlFKcaY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I+eaMTYi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69D7E61FAD;
	Fri,  4 Dec 2026 15:35:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA361F00934;
	Fri,  4 Dec 2026 15:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398513;
	bh=N8YJnP5mSODhEdtKJJLCqGxHrKBP8J0NuPWePBlH+qw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I+eaMTYilSMqP/x8ClPwS+r0+lF5bbBvnLkCvpfIN7Jm4vFXvzw4/t/V2DQYRvnOe
	 tpyCfLx1xq5CsXLZ2LHylpREzDN2jCdFP/oInfdyvIGr6cXusZhZAiffy9BuurVOzc
	 5EH+sXxs4uB1Bw5pNj4lxD2hhfLgOfG7LOhS65cSr5/gSot3aFwEWQx/ZmTFcHa68J
	 IdfXj6s6ezk5D/kLSo8R6oqWStFooFDroQgMsTjanpGHJCuyvhHHwBqI6BcEocs7n1
	 7bfzVKzIQCqdunZd2NNIwrW1V2FZZyqq9wbv5X7hxGVpG/zaAwHZxXl+ROjVKbr6QT
	 7SJVz+xahrNIA==
From: SJ Park <sj@kernel.org>
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] selftests/damon/sysfs.sh: fix typos in test messages
Date: Fri,  4 Dec 2026 07:35:04 -0800
Message-ID: <20261204153505.583808-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: m39o8o738z8s1e5om65ea5ayorcx3a73
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EFF9F100011
X-HE-Tag: 1796398513-377297
X-HE-Meta: U2FsdGVkX19p0S34Hnf16OziYQGopBueJdLIgQeFKdKv4/oE/aDhislbDGU453s1jEOzCBVGvdmAN4E83q1z2FCzmYcoDp3/mfsAJ3fLxDWsWOPyZi7BapJ+deaRbqfex8QvsBgjNa/SoO/qRCxPPDpeu4yur7jyjPevlWMMCg3hpzhAZ8Vfi6XNvn0MWMvEGzTwXHM3w7wiPCG0RE4tTk3swlX11lMKUvoEbTd2zaiuiTEKJH9dwF8QJ4YvbpkBmOOmfxi6+ytNZmXVBHBbKj6jqxoBqhD089i+kdrXaDi0pFXw67t0sorCGjJCCRJan3AybWoKID+1KkeDFDKoxzAzV4paYz9B9MluPBokyldU/1HFjWD9+ec6ssuVjIQN5Ad5rPW99aeNJZuyUF5Uivkecrn2FUdEvZyP9THYcSlG/+ChCSe8++lUjd9s1gldQHXFA0lToIwf2yJ/gH1ijW3nnt/p6APBfgE5KjsHNclpYE9RFzB+Nme89wrvtMg2I1725uFbh8O/7bLHVwjwcGjlPCzZ9HwA351nTn/hjjERN4rUJxx4jFlt1zA8+NcimppkbX9kvzzmOxQXG38L6chqO+Aa4eDOziST00wTENluYyQPU6L84AfuoSN1S3iy0+zjxI3O8fM985mUi8t2jXhXjnQqrSeo7M3EyayxWFgd8NU2nefQXwMx5HXePDFD/G1D3hWk98zg41oZnRtVjMT8k8G4Bp9rY79KGOnm6Paawe6O5HovyFJA2ehbkuR66yimKsyXE+QXmNi7hjMAxrPpuOvXMizJz1401YS7J2644pHpiaZIg3KhUBsL/rimGoya3rA8S+3X2Nav1cPHv4DX/2/kxnGiNygmw0JvaM3iH01PtuZxfPbQqB22uUXsDhgx1ohw6X4CSui4G15kN00x6tS5VdDBWUuk7GdYt6EL0jKpECpoU3lexSF4PZLtrojABT653nolTLeTfM4
 PkocWNXL
 sr286KS3wmbx54cPRs2zQTauwhvMekA1UUlvh06X7bynfGJNk2hRXdhgWN9delyYU+8jG/sDKN0GpSxszvxAB/ga3KLe4sndXOtTGBf0s6A48uKEDy0mOqLM3TXHFI3IVGz/HuY8Q4B0Whxpv8mo5/cWbKXmPKGjnrhMb3NGPPYcCrsQkozmyMJUpC9gk/94YzUBkr8JfJ29xCYVhgpTaG7t3yxFdl3MXbsCEUvYOqIJS+9ozYmwJfb0mEDfWk4YDps1iByjaAKKR7+Kp1CSfSjF79v7XwoGL56YAvlYbpczpxrdDFh0HT0d9m8N/2+U2H49e8cU1SgDJRQGHfB54yew1TbIpc3ehuGpjaOJ4sMdfGaeqQSgaFdYlQ2Nkt2WNwxlg9LQ2BCryugArVcW3qB6HCIhSKayzU1G9OkZT7CMESpTCuSAenreatrEs8gtNI6P0ZX5hXO1tfe27IJ2fgqBq4p6mr7WBIaZliO7yUPXE6bE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello zhaozhengzhuo,

On Fri,  4 Dec 2026 16:11:28 +0800 zhaozhengzhuo <zhaozhengzhuo@uniontech.com> wrote:

> Fix typos in the DAMON sysfs selftest failure messages:
> 
>   "invlid"   -> "invalid"
>   "uinvalid" -> "invalid"
> 
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
> 
> No functional change.
> 
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
> ---
> v2:
> - Quote the full subject of the fixed commit in the Fixes tag, including
>   the trailing slash of "admin/reports/".

Please don't post a new version before ensuring the discussions on previous
version is completed, from the next time.  I already applied your v1 to
damon/next with the Fixes: line fix.  I will hence ignore this version.


Thanks,
SJ

[...]


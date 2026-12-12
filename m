Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55CDD606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 17:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7406CGx
Received: by kanga.kvack.org (Postfix)
	id 2CD1F6B05B2; Sat, 12 Dec 2026 12:06:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27C366B05B3; Sat, 12 Dec 2026 12:06:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BA546B05B5; Sat, 12 Dec 2026 12:06:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DE5376B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:06:30 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5036340CE2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:06:30 +0000 (UTC)
X-FDA: 85535959740.02.5839D90
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id A53DE1C0003
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:06:28 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7406CGx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797095188;
	b=zjvBD4bJmIbPJsAWpQtsaTO9txsuN8UkkhEJxhK3r8yUW00RHEdJfiYcWYA3ERlytMT/i1
	fF4KygvmVTNLe4pSkW8b6qUvDgJxgqwQ9TE+UM3i+h0Xag6r8BQjrykIFSiB0V49CH+AvJ
	g5YpsWdudPiPZx3hbzhEBK1IVzeNkig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797095188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bXMjnw4OEdBnfh3YZ9I2MESHXFM8/ki1xF0X0XRaTiY=;
	b=PTgh4yEBrNBEjT1mb/Apzx+tHfpHL+5sUPPlmtCaOcwfIaxF/paY2JE3s5mekAxLR7Aw0d
	ozjodG5UpMzzRro21MP0/o5IkI/syQZzN2oMEOYGwUdFmgSlOGUVl7hOOcVCtGw8h6Pn18
	5r33CnHQqiDHxTwZ14foYzvDtZfSNFc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7406CGx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D928741B36;
	Sat, 12 Dec 2026 17:06:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CAC71F01562;
	Sat, 12 Dec 2026 17:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797095187;
	bh=bXMjnw4OEdBnfh3YZ9I2MESHXFM8/ki1xF0X0XRaTiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W7406CGxRH4XjuZ5ZmtlUweX7vjPwiqIDzHO5Ow0qPrhVVm1QNsHadKyb6tYG62vX
	 oxdJI4WIbAczDkTLFD9vI1syNm9AYU0F3ijNO9/ux7OGh9B5vDzaHIHzUfYoIWUdF+
	 6bJj8sxtZBR1/Y8H5v0U2gcHcc2Fd/SuhULYFHiYKRZm/OFc6gvs9iIYx2fCPqT5hd
	 1NjJ0pBL6C8Ops8GzjTBJjGYA5gpaMWp47GBoCJXz3goR7PPlSbKRkSMs0iThliOUY
	 2Mkyl24eJreQBf0W400CzUD+3A0zhMWdT25xIfSv3bFbMV8FxIba2Wm3Jv+x3yOr7p
	 e4vDsotenAIkA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] selftests/damon: add support for 32-bit systems
Date: Sat, 12 Dec 2026 09:06:20 -0800
Message-ID: <20261212170620.159667-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212083126.596414-1-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1yk3uoa6up5fg76x4w1xtkykmyusdbss
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A53DE1C0003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797095188-66660
X-HE-Meta: U2FsdGVkX1/AMEoOcu0E8Ps4WuwoMPb4otijbJ8wruLAhEkZFg6fj277v6+JNoDtNq9VPa3Tuq9pWjgDmKL+ShcQmCtLOHv+4Gf6OoS9eJ40fwxT2Hhe6PYy76uUDcgBqJsbmyQe7hPSoNURm3YDKhWa2kqS6jxhmJmXbhswKkWoT6AjBtJudLj/SvzECV3eiPbUjMP1v8IHLs2ww2KqEzFCVWP6HDP0qYjRO35j952QgMz8QwFJNKI2rji3wUiZfyAnVQftnfhuq4DatSwD+HTLBcc2HLnB0Q7BRwT+LW674Nb5MJjLCRgzbSCgwp0/vCJyx1GfMsal9d+XHPPOdGqOud6Pqys/X6sOB0VrnUadCZS5d72ZZL+KyX5jYb+ZU27eyWtu6Jm2NkYP4XsbWEDctYNSXHGQt8Ht650TPkWEWQpnk1a1ASbUG7sNSnF67dCT+xRfHCyH06WrLf6AOboziFBOQ9rZNOviaQKu/ZvBI+X4sgjEAHhEQEbQVMN33qyppM/+Hjda1NLBRBijW0lyjS53uF4KDeQRFMKTfN2wC1yc29kZtztkvcd6NG33iHEM9h0JsiUn64GI7u2+gKOobxulJGgbIo4pLDemYsHlA2ZPAWQsc+EUd9Oq0z8PTz3IE8c191jSGhwiBapmGotkFT3zEEJ5Nha6z/V1zvUrB+4ajzTjAbf5F69oVjM8t0AKtZpVtmdQbRZkI8rrYpyZV3Iz1Dkwt4QSdJX5m0ow/G9Rxq2RugUk3W17EcDdEUE78+1NP7Gsnctnw09ob4491KLFE/rkuzcdNqkL+rUPkQUvvd+LzTfEtCocUU5sBnBZYV7WlamiqMuxH25CrubO5X9vA9eHJwyd/fvt+IPYduYqog4NX6QVns8Ag3HiK4xp1C/KyCIMySIyoIK6vMqsPA3A3K+83rXCtG9cn07jjX+kSdJCRT7ADQGykG+0+jaAYdtMPk75cfyF3Jw
 krIaHkO1
 67YhK5hTfcC2o1uEVIhcP8OPUu0N7d/7/7MF7zQwdu3h54tHyww3x/EckvzCDaSMnB/cYtb66XCG3ZbdNBTketRQCE5boHvrrorIEgHexqo1jRlZ8pMjNXYZZ8fdl8oK0LhVXG6kplVtt3ul3U3DR2TKMNCI7k6YOW+sspIN4h7ZYP51TJlqfmDfeYOyFMR1FSYm4D0uQzjnUskbnf749CuLmcCCFTt9b1Awxg6e4DSDLxdDl/6rpqxnn2sAnYozefXSUqOhRPATdnb/bF8j1Jp7rBzKCMwt0Uk8uTvFrVLrNxl0LunnL4K6U4Gq8/E1v1yIoC7KJZOkqiWewQNuP9/jXT/x+QwwTFLnNcxHMYJUR8KB2TjRKRT32rqb2erjSJIkRuFh8ZMcLzK+oGaN+cWdRrR+XzaAc/cdUosWaCcYWeFZ+CKM3uS2yfv7cBjkikYzxZVU+aD+OtcJq+ZMYAAWd5inFFo5Ay2BB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Enze,

On Sat, 12 Dec 2026 16:31:24 +0800 Enze Li <lienze@kylinos.cn> wrote:

> The 32-bit overflow fix series [1] needs to be validated on a 32-bit
> system.  While reviewing that series and preparing the DAMON selftests
> for that run, I found the tests fail to start at all on 32-bit systems:
> the size and age maximums are written to sysfs as 2**64 - 1, which
> kstrtoul() rejects with -ERANGE.  kdamonds fails to start and the tests
> exit.

Thank you for finding and fixing the issues.

> 
> Make the selftests work on 32-bit systems.  Patch 1 derives the default
> size maximum from the native pointer width in _damon_sysfs.py; patch 2
> uses the same helper for the age maximum in three callers.
> 
> [1] https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
> 
> Enze Li (2):
>   selftests/damon/_damon_sysfs: support 32-bit systems for size range
>   selftests/damon: support 32-bit systems for access pattern age

Looks good overall but I left a few comments for minor things.  Please address
those.


Thanks,
SJ

[...]


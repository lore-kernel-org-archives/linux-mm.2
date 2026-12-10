Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DB20606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/u9L/yu
Received: by kanga.kvack.org (Postfix)
	id 3022B6B0685; Wed,  9 Dec 2026 22:24:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B2BA6B0687; Wed,  9 Dec 2026 22:24:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C9406B0688; Wed,  9 Dec 2026 22:24:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F23806B0685
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:12 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 76097A05DE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:12 +0000 (UTC)
X-FDA: 85526629944.14.E0EB022
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id CD91B1C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:10 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="C/u9L/yu";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873051;
	b=CeUsZmsPlRGKtRxZgX6phsTNwwK7ExwBEB/Cgi256zc1ho3l48kv5CvKWSfqVZ396NT93e
	Xbb4bFmIDTAUmqvcicGRABsrFiQbxjWoi7m41d6w2vAzrM8JMaA2n/95tlGpLtc/Sg0kFG
	8XQE7Zkhl+BWmVfHSD+DBGBiPHuGYp0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DvQpU+mZQjED/bqnW1PivH4Qg6YCKRNPWROBy2UecXw=;
	b=qrLL38pyIKAr5Dp6rPTuyy8IakOSt0E1u9UuXwdfYDtFvD8NJNMmUTTkl1elnFZ4LE3Cq0
	8MN10HooZWij7lu7+/HufO9zyXj7+JRVckKvwRqfEsIxKOHzLWCS0ULlv3hWvNMBJoR34Z
	AHB7cldaSidznqLPBP7rW4J0jaC7Pkw=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="C/u9L/yu";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4EBA8602C3;
	Thu, 10 Dec 2026 03:24:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB05A1F0092B;
	Thu, 10 Dec 2026 03:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873050;
	bh=DvQpU+mZQjED/bqnW1PivH4Qg6YCKRNPWROBy2UecXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C/u9L/yu6G1znTAeknsx7RofUi4sz9mTWdez1XhDJC60vMKBl/nm+Sht1CkV8rsvL
	 583/XapuaGM7EQnSLtNLODcv0uaotl7120DYNs65+FGwY8unM/k8dmW7jGiGkP7kyo
	 gSxQaTm+Re0YUawp0hKnhQPcyhGc+6LYJhxCXNAKd7bMe7WhsOJyjIqbnhjzGzLoti
	 ihjFG/nJqbk8uy9B/VAJQQf0wzhwGwvBQYt80ne8693fP8ddzmKq6HEsO52vKbN8PY
	 IBhq+af64ZOl2sW/3DevpMBiRZbKwc191ES6zIYScxSb93G0SrLsqmBpAWU9gN8171
	 7XKi79OjUt50Q==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Wed,  9 Dec 2026 19:24:02 -0800
Message-ID: <20261210032402.96586-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210024934.1501204-1-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ygwjukr4fiurxgwdtiutba5s1h46bzub
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CD91B1C0004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796873050-82243
X-HE-Meta: U2FsdGVkX19bMaFSTYNEkwueJdulKhy3G57yCNAsVlR1l5JN4mmw+HW5N1HjP5ZX++TOlS0QTLy0Il6xBAt4qkW4T81gLJha0t/tP3r/DfBEndYouq5qCZs5fyxmFmZMPRy/dibKWWPm07coBak6pOO9cOQD+T23MdrwWYZD+Tf1/reE/Z0jQ/m5qYBVv4kG0qDdwpnd8ugsT664dyG6b3t0cPBZ7+Cihtg5pz01VBbOskjtu9vx/5Pu88MSmxPZxcielsIx6rNTHq04wNtUxlY5R9mf3wFr39S28dkA4Wy7DeLs3mAc8wRgwPIC5X1rMlGe4H1zdrvVuyLo8bx55XM8hRmDecWGGoFDocN+M3dYNq3cu4YfBLdBumpeExTgdImBHMl2lSU8oXxMthYblhQFxMHGpKdPqvG2+qgHMxIonI9HW4i4eEKqm9H1D+b3S+fwKlhFtS/c6nohNqsXHRXmTe47sTQmbyykO31HamRmmzZyNoXZ/jZoDbnEGgIqmVOZvCpAlP4GSLwE6NsJY5zohiimUzb7U75vqxmCUN+ystMg9KeAdwrL//oqNmPEn7vV5Kb/xNx24NEPsx6v/gan6pEGZ0Be/tEg90I8q64HSTG0hPYO0wUyPG42ny05vdl3R+0KXSDQjc9Bjg8XLinE5/OTopsXC48L4Qa275jnyO2bHd7+v2e+RwMY4DtwBudEQdZSQ6apTsk2tQQ8BXhvAkpi9mKZpxbSOGKdAJABfD5YSzB+nODT6sIYQiWXLE6d0rseLNgwFqKPKXq45xNdAqkhsGkzt/8kKx453T4z/iPvD2XyarykyfOV5vMhJ6JB/GGw6ImuTqjBW19wdxeGyd95gdTWq0/zy/gL6jh6l+sURf5cgzEGv3Z9XeisSsgnd4Ia1GjjPpuWI7ty3XCsF99a9vTqHkzt+4NfmeyD0sUiE1RqcGWwsqCKtXB4AdcDSm/qh1amEJrBEpZ
 YlVvy81M
 7KVjAlmBDp6nefSLgVg0HGMMGG2txArENFEWaog8KgkTKbRAxnb3OzPhGyGw5iUdUd4l3N6s6oJpt2tfCs84sMjVaqBqzFSJfMlWBp9MUrVD42/RaDrVTVFJAowYbMukTS1IwTcnz4zBqlI10Go2ZpRomXCMJk9kug3rNCfEn2XTXhWqnMHZXiJqMBwdDbN4dP+JNxEAcW5OdcrOa3sFNOEmlQHvnTJ7wNj3KTZQZfpMFk5fptK2sMm3sFVYUrZoGo1xvfg09gp7NzBWJSbam2dvHrBwky6FXMnTsPpPSo1UngvxhxASQuuEjXjX4D2C43jTgqAAUBFNK45q+oP65SncRv6sLgVZ26wjJ4hap9UefPaYqeBNVgtcbNsi/ATdRClV/q+x2OdI+RnGJl8gtNxm5koGTPUZj62WXyRBA5ZFnf3w3Hgv7hJ2HVrKxclReDx95+3vmj3fn7Yo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello liujinlong,

On Thu, 10 Dec 2026 10:49:32 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> Several monitoring calculations in mm/damon/core.c multiply values
> in unsigned long, which is 32 bits on 32-bit architectures.  The
> products overflow under normal operating conditions with default
> parameters, producing incorrect results for region age tracking,
> interval auto-tuning, and region merge weighted averages.
> 
> Patch 1 fixes damon_age_for_new_attrs() and damon_get_intervals_score().
> Patch 2 fixes damon_merge_two_regions().
> 
> These are independent fixes but address the same class of 32-bit
> overflow.  The fixes follow the same div64_u64 pattern used in earlier
> DAMON 32-bit overflow fixes.
> 
> Changes in v2:
> - Use div_u64 and mul_u64_u64_div_u64 in damon_get_intervals_score()
>   instead of raw division and mult_frac to avoid 32-bit linking errors.
> - Add missing Fixes tag for the age calculation in patch 2.

Unless there is another reason, give time for others to review and comment
(say, one day) before sending a new version.

I will review this tomorrow.


Thanks,
SJ

[...]

